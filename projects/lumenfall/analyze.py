"""Signal-side verification for Lumenfall.

Per-section level, crest, band energy, stereo width, silence map, spectrogram.
Loudness is measured with the same K-weighted integrated method as mplc.

Usage: python analyze.py <wav> <outdir>
"""
import json
import os
import sys
import wave

import numpy as np
from PIL import Image

BPM = 188
WHOLE = 4.0 * 60.0 / BPM

SECTIONS = [
    ("Intro", 0, 12),
    ("VerseA", 12, 28),
    ("VerseA2", 28, 44),
    ("Lift", 44, 52),
    ("Drop1", 52, 68),
    ("Break", 68, 89),
    ("Bridge", 89, 97),
    ("Build", 97, 105),
    ("Drop2", 105, 121),
    ("Final", 121, 137),
    ("Outro", 137, 149),
]

BANDS = [
    ("sub", 20, 60),
    ("low", 60, 120),
    ("lowmid", 120, 400),
    ("mid", 400, 2000),
    ("himid", 2000, 6000),
    ("high", 6000, 16000),
]


def read_wav(path):
    with open(path, "rb") as f:
        buf = f.read()
    if buf[0:4] != b"RIFF" or buf[8:12] != b"WAVE":
        raise SystemExit("not a RIFF/WAVE file")
    pos = 12
    fmt = data = None
    while pos + 8 <= len(buf):
        cid = buf[pos:pos + 4]
        size = int.from_bytes(buf[pos + 4:pos + 8], "little")
        pos += 8
        chunk = buf[pos:pos + size]
        pos += size + (size & 1)
        if cid == b"fmt ":
            fmt = chunk
        elif cid == b"data":
            data = chunk
    if fmt is None or data is None:
        raise SystemExit("missing fmt/data chunk")
    tag = int.from_bytes(fmt[0:2], "little")
    nch = int.from_bytes(fmt[2:4], "little")
    sr = int.from_bytes(fmt[4:8], "little")
    bits = int.from_bytes(fmt[14:16], "little")
    if tag == 3 and bits == 32:
        arr = np.frombuffer(data, dtype="<f4").astype(np.float64)
    elif tag == 1 and bits == 16:
        arr = np.frombuffer(data, dtype="<i2").astype(np.float64) / 32768.0
    elif tag == 1 and bits == 24:
        b = np.frombuffer(data, dtype=np.uint8).reshape(-1, 3)
        v = (b[:, 0].astype(np.int32) | (b[:, 1].astype(np.int32) << 8) |
             (b[:, 2].astype(np.int32) << 16))
        v = np.where(v >= 1 << 23, v - (1 << 24), v)
        arr = v.astype(np.float64) / float(1 << 23)
    elif tag == 1 and bits == 32:
        arr = np.frombuffer(data, dtype="<i4").astype(np.float64) / 2147483648.0
    else:
        raise SystemExit("unsupported wav format tag=%d bits=%d" % (tag, bits))
    return arr.reshape(-1, nch), sr


def db(x):
    return 20.0 * np.log10(max(float(x), 1e-12))


def biquad_fft(x, b, a, sr):
    """Steady-state frequency response of a biquad applied by FFT."""
    n = len(x)
    f = np.fft.rfftfreq(n, 1.0 / sr)
    w = 2.0 * np.pi * f / sr
    z1 = np.exp(-1j * w)
    z2 = z1 * z1
    h = (b[0] + b[1] * z1 + b[2] * z2) / (1.0 + a[1] * z1 + a[2] * z2)
    return np.fft.irfft(np.fft.rfft(x) * h, n=n)


# BS.1770 K-weighting, 48 kHz coefficients.
K_SHELF_B = [1.53512485958697, -2.69169618940638, 1.19839281085285]
K_SHELF_A = [1.0, -1.69065929318241, 0.73248077421585]
K_HP_B = [1.0, -2.0, 1.0]
K_HP_A = [1.0, -1.99004745483398, 0.99007225036621]


def k_weight(x, sr):
    y = biquad_fft(x, K_SHELF_B, K_SHELF_A, sr)
    return biquad_fft(y, K_HP_B, K_HP_A, sr)


def integrated_lufs(data, sr):
    """BS.1770-4 integrated loudness: K-weight, 400 ms blocks, absolute and
    relative gating, channel powers summed (not averaged)."""
    if data.ndim == 1:
        data = data[:, None]
    block = int(0.4 * sr)
    step = int(0.1 * sr)
    if len(data) < block:
        return -70.0
    per_channel = []
    for ch in range(data.shape[1]):
        y = k_weight(data[:, ch], sr)
        zs = [np.mean(y[s:s + block] ** 2)
              for s in range(0, len(y) - block, step)]
        per_channel.append(np.array(zs))
    z = np.sum(per_channel, axis=0)
    loud = -0.691 + 10.0 * np.log10(np.maximum(z, 1e-12))
    gated = z[loud > -70.0]
    if len(gated) == 0:
        return -70.0
    rel = -0.691 + 10.0 * np.log10(np.mean(gated)) - 10.0
    gated2 = gated[(-0.691 + 10.0 * np.log10(np.maximum(gated, 1e-12))) > rel]
    if len(gated2) == 0:
        return -70.0
    return float(-0.691 + 10.0 * np.log10(np.mean(gated2)))


def true_peak(data, sr):
    # 4x oversample by zero-stuffing + lowpass, then take the max
    from numpy.fft import rfft, irfft
    up = 4
    n = data.shape[0]
    spec = rfft(data, axis=0)
    padded = np.zeros((n * up // 2 + 1, data.shape[1]), dtype=spec.dtype)
    padded[:spec.shape[0]] = spec
    over = irfft(padded, n=n * up, axis=0) * up
    return float(np.max(np.abs(over)))


def band_table(mono, sr):
    frame = 4096
    hop = 2048
    win = np.hanning(frame)
    n = len(mono)
    acc = None
    count = 0
    for start in range(0, max(1, n - frame), hop):
        seg = mono[start:start + frame]
        if len(seg) < frame:
            break
        spec = np.abs(np.fft.rfft(seg * win)) ** 2
        acc = spec if acc is None else acc + spec
        count += 1
    if acc is None:
        return {}
    psd = acc / max(count, 1)
    freqs = np.fft.rfftfreq(frame, 1.0 / sr)
    total = psd.sum()
    out = {}
    for name, lo, hi in BANDS:
        mask = (freqs >= lo) & (freqs < hi)
        out[name] = float(psd[mask].sum() / total) if total > 0 else 0.0
    return out


def spectrogram(mono, sr, path):
    frame = 2048
    hop = 512
    win = np.hanning(frame)
    n = len(mono)
    frames = list(range(0, max(1, n - frame), hop))
    cols = len(frames)
    rows = frame // 2
    img = np.zeros((rows, cols), dtype=np.float32)
    for i, start in enumerate(frames):
        seg = mono[start:start + frame]
        if len(seg) < frame:
            seg = np.pad(seg, (0, frame - len(seg)))
        img[:, i] = np.abs(np.fft.rfft(seg * win))[:rows]
    img = 20.0 * np.log10(img + 1e-9)
    img -= float(np.max(img))
    img = np.clip((img + 80.0) / 80.0, 0.0, 1.0)
    freqs = np.fft.rfftfreq(frame, 1.0 / sr)[:rows]
    target = np.geomspace(30.0, 18000.0, 512)
    idx = np.clip(np.searchsorted(freqs, target), 0, rows - 1)
    img = img[idx, :]
    if cols > 1600:
        step = int(np.ceil(cols / 1600.0))
        img = img[:, ::step]
    stops = np.array([
        [8, 8, 24], [40, 20, 90], [130, 40, 110],
        [220, 90, 60], [250, 190, 110], [255, 250, 230],
    ], dtype=np.float32) / 255.0
    pos = np.linspace(0, 1, len(stops))
    flat = img.reshape(-1)
    rgb = np.empty((flat.size, 3), dtype=np.float32)
    for c in range(3):
        rgb[:, c] = np.interp(flat, pos, stops[:, c])
    rgb = (rgb.reshape(img.shape[0], img.shape[1], 3)[::-1] * 255).astype(np.uint8)
    Image.fromarray(rgb).save(path)


def main():
    wav = sys.argv[1]
    outdir = sys.argv[2] if len(sys.argv) > 2 else "."
    os.makedirs(outdir, exist_ok=True)
    data, sr = read_wav(wav)
    mono = data.mean(axis=1)
    dur = len(mono) / float(sr)

    peak = float(np.max(np.abs(data)))
    tp = true_peak(data, sr)
    rms = float(np.sqrt(np.mean(mono ** 2)))
    result = {
        "file": wav,
        "sampleRate": sr,
        "channels": int(data.shape[1]),
        "durationSeconds": round(dur, 3),
        "expectedSeconds": round(149 * WHOLE, 3),
        "samplePeakDbfs": round(db(peak), 2),
        "truePeakDbtp": round(db(tp), 2),
        "rmsDbfs": round(db(rms), 2),
        "crestDb": round(db(peak) - db(rms), 2),
        "integratedLufs": round(integrated_lufs(data, sr), 2),
        "clippedSamples": int(np.sum(np.abs(data) >= 0.999)),
        "nonFinite": bool(not np.all(np.isfinite(data))),
        "dcOffset": round(float(np.mean(mono)), 6),
        "sections": [],
    }

    for name, b0, b1 in SECTIONS:
        t0, t1 = b0 * WHOLE, b1 * WHOLE
        seg = data[int(t0 * sr):int(t1 * sr)]
        if len(seg) == 0:
            continue
        m = seg.mean(axis=1)
        pk = float(np.max(np.abs(seg)))
        r = float(np.sqrt(np.mean(m ** 2)))
        # side/mid width estimate
        mid = seg.mean(axis=1)
        side = (seg[:, 0] - seg[:, 1]) * 0.5
        width = float(np.sqrt(np.mean(side ** 2)) /
                      max(np.sqrt(np.mean(mid ** 2)), 1e-9))
        result["sections"].append({
            "name": name,
            "startSeconds": round(t0, 2),
            "endSeconds": round(t1, 2),
            "rmsDbfs": round(db(r), 2),
            "peakDbfs": round(db(pk), 2),
            "crestDb": round(db(pk) - db(r), 2),
            "lufs": round(integrated_lufs(seg, sr), 2),
            "sideToMid": round(width, 3),
            "bands": {k: round(v, 3) for k, v in band_table(m, sr).items()},
        })

    # silence map
    win = int(0.02 * sr)
    nwin = len(mono) // win
    env = np.array([np.sqrt(np.mean(mono[i * win:(i + 1) * win] ** 2))
                    for i in range(nwin)])
    quiet = np.where(env < 0.002)[0]
    runs = []
    if len(quiet):
        start = prev = quiet[0]
        for q in quiet[1:]:
            if q == prev + 1:
                prev = q
            else:
                if prev - start >= 5:
                    runs.append([round(start * 0.02, 2), round((prev + 1) * 0.02, 2)])
                start = prev = q
        if prev - start >= 5:
            runs.append([round(start * 0.02, 2), round((prev + 1) * 0.02, 2)])
    result["quietRunsOver100ms"] = runs[:40]

    spectrogram(mono, sr, os.path.join(outdir, "spectrogram.png"))
    with open(os.path.join(outdir, "analysis.json"), "w", encoding="utf-8") as f:
        json.dump(result, f, indent=2)

    print(f"{'section':10} {'LUFS':>7} {'RMS':>7} {'peak':>7} {'crest':>6} "
          f"{'S/M':>5} {'sub':>5} {'low':>5} {'mid':>5} {'hi':>5}")
    for s in result["sections"]:
        b = s["bands"]
        print(f"{s['name']:10} {s['lufs']:7.2f} {s['rmsDbfs']:7.2f} "
              f"{s['peakDbfs']:7.2f} {s['crestDb']:6.2f} {s['sideToMid']:5.2f} "
              f"{b.get('sub',0):5.2f} {b.get('low',0):5.2f} "
              f"{b.get('mid',0):5.2f} {b.get('himid',0):5.2f}")
    print(f"integrated {result['integratedLufs']} LUFS  true peak "
          f"{result['truePeakDbtp']} dBTP  duration {dur:.2f}s  "
          f"clipped {result['clippedSamples']}")
    print("quiet runs:", runs[:12])


if __name__ == "__main__":
    main()
