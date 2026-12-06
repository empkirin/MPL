"""Signal-side verification for Vesperline.

No listening is possible in this environment, so this script produces the
evidence the fery-an-artcore acceptance gate asks for: per-section level and
crest, band energy, a silence/dropout map, clipping and non-finite checks, plus
a spectrogram image.

Usage: python analyze.py <wav> <outdir>
"""
import json
import os
import sys
import wave

import numpy as np
from PIL import Image

BPM = 184
WHOLE = 240.0 / BPM  # seconds per whole note (4 quarter notes)

# Section boundaries in whole notes. The 7/8 break counts 14 whole notes
# (16 bars x 7/8), and a whole note stays 4 quarters at constant tempo.
SECTIONS = [
    ("Intro", 0, 12),
    ("VerseA", 12, 28),
    ("Lift", 28, 36),
    ("Drop1", 36, 68),
    ("Break7/8", 68, 82),
    ("Bridge", 82, 94),
    ("Build", 94, 102),
    ("Drop2", 102, 134),
    ("Final", 134, 150),
    ("Outro", 150, 162),
]
TOTAL_WHOLE = 162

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
    return 20.0 * np.log10(max(x, 1e-12))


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
    idx = np.searchsorted(freqs, target)
    idx = np.clip(idx, 0, rows - 1)
    img = img[idx, :]
    if cols > 1600:
        step = int(np.ceil(cols / 1600.0))
        img = img[:, ::step]
    stops = np.array([
        [8, 8, 24],
        [40, 20, 90],
        [130, 40, 110],
        [220, 90, 60],
        [250, 190, 110],
        [255, 250, 230],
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
    clipped = int(np.sum(np.abs(data) >= 0.999))
    finite = bool(np.all(np.isfinite(data)))

    result = {
        "file": wav,
        "sampleRate": sr,
        "channels": data.shape[1],
        "durationSeconds": round(dur, 3),
        "expectedSeconds": TOTAL_WHOLE * WHOLE,
        "tempoBpm": BPM,
        "samplePeakDbfs": round(db(peak), 3),
        "clippedSamples": clipped,
        "nonFinite": not finite,
        "dcOffset": round(float(np.mean(mono)), 8),
        "sections": [],
    }

    for name, b0, b1 in SECTIONS:
        t0 = b0 * WHOLE
        t1 = b1 * WHOLE
        seg = data[int(t0 * sr):int(t1 * sr)]
        if len(seg) == 0:
            continue
        mono_seg = seg.mean(axis=1)
        rms = float(np.sqrt(np.mean(mono_seg ** 2)))
        pk = float(np.max(np.abs(seg)))
        entry = {
            "name": name,
            "startSeconds": round(t0, 3),
            "endSeconds": round(t1, 3),
            "rmsDbfs": round(db(rms), 2),
            "peakDbfs": round(db(pk), 2),
            "crestDb": round(db(pk) - db(rms), 2),
            "bands": {k: round(v, 4) for k, v in band_table(mono_seg, sr).items()},
        }
        result["sections"].append(entry)

    # silence / dropout map on 20 ms windows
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
                if prev - start >= 5:  # >=100 ms
                    runs.append([round(start * 0.02, 2), round((prev + 1) * 0.02, 2)])
                start = prev = q
        if prev - start >= 5:
            runs.append([round(start * 0.02, 2), round((prev + 1) * 0.02, 2)])
    result["quietRunsOver100ms"] = runs[:40]

    spectrogram(mono, sr, os.path.join(outdir, "spectrogram.png"))
    with open(os.path.join(outdir, "analysis.json"), "w", encoding="utf-8") as f:
        json.dump(result, f, indent=2)
    print(json.dumps(result["sections"], indent=1))
    print("peak", result["samplePeakDbfs"], "clipped", clipped,
          "finite", finite, "quiet runs", len(runs))


if __name__ == "__main__":
    main()
