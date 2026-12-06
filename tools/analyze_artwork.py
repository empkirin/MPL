#!/usr/bin/env python3
"""Analyse an MPL float WAV and draw a waveform / spectrogram.

Usage:
    python tools/analyze_artwork.py build/aetherglass-final/aetherglass.wav \
        --out build/aetherglass-final --wav16 --trim 300

The script only needs numpy and Pillow, both bundled with the DSH Python
runtime. It is intentionally independent of the C++ build.
"""

from __future__ import annotations

import argparse
import struct
import wave
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

TITLES = {
    "aetherglass": "Aetherglass - 184 BPM artcore in F# minor",
    "prismatica": "Prismatica - 191 BPM artcore in D minor",
    "asterism": "Asterism - 191 BPM artcore in C# minor",
    "drop-ab": "Drop A/B - 191 BPM C# minor",
    "sunder": "Sunder - 191 BPM artcore in F minor",
    "aftershock": "Aftershock - 191 BPM artcore in G# minor",
    "refract": "Refract - 191 BPM artcore in E minor",
    "intro-outro-study": "Intro/Outro Study - 191 BPM E minor",
    "shatterlight": "Shatterlight - 191 BPM experimental artcore in F# minor",
}

SECTION_MAPS = {
    "aetherglass": [
        ("Intro", 0.0, 20.87),
        ("Verse A", 20.87, 41.74),
        ("Verse B", 41.74, 67.83),
        ("Lift", 67.83, 88.70),
        ("Drop 1", 88.70, 130.43),
        ("Break 7/8", 130.43, 148.70),
        ("Bridge", 148.70, 169.56),
        ("Build", 169.56, 190.43),
        ("Drop 2", 190.43, 232.17),
        ("Final", 232.17, 268.70),
        ("Outro", 268.70, 300.0),
    ],
    "prismatica": [
        ("Intro", 0.0, 15.08),
        ("Verse A", 15.08, 30.16),
        ("Verse B", 30.16, 45.24),
        ("Lift", 45.24, 60.31),
        ("Drop 1", 60.31, 90.47),
        ("Break 7/8", 90.47, 99.27),
        ("Bridge", 99.27, 114.35),
        ("Build", 114.35, 129.43),
        ("Drop 2", 129.43, 154.56),
        ("Final", 154.56, 169.64),
        ("Outro", 169.64, 179.69),
    ],
    "asterism": [
        ("Intro", 0.0, 10.05),
        ("Verse A", 10.05, 30.16),
        ("Verse B", 30.16, 50.26),
        ("Pre-Lift", 50.26, 60.31),
        ("Drop 1", 60.31, 90.47),
        ("Break 7/8", 90.47, 99.27),
        ("Bridge", 99.27, 109.32),
        ("Build", 109.32, 119.37),
        ("Drop 2", 119.37, 149.53),
        ("Final", 149.53, 169.64),
        ("Outro", 169.64, 179.69),
    ],
    "drop-ab": [
        ("A - dense", 0.0, 30.157),
        ("B - subtractive", 30.157, 60.314),
    ],
    "sunder": [
        ("Intro", 0.0, 10.052),
        ("Verse A", 10.052, 30.157),
        ("Verse B", 30.157, 45.236),
        ("Pre-Lift", 45.236, 55.288),
        ("Drop 1", 55.288, 85.445),
        ("Break 7/8", 85.445, 103.037),
        ("Bridge", 103.037, 113.089),
        ("Build", 113.089, 123.141),
        ("Drop 2", 123.141, 153.298),
        ("Final", 153.298, 173.403),
        ("Outro", 173.403, 183.455),
    ],
    "aftershock": [
        ("Intro", 0.0, 10.052),
        ("Verse A", 10.052, 30.157),
        ("Verse B", 30.157, 45.236),
        ("Pre-Lift", 45.236, 55.288),
        ("Drop 1", 55.288, 85.445),
        ("Break 7/8", 85.445, 103.037),
        ("Bridge", 103.037, 113.089),
        ("Build", 113.089, 123.141),
        ("Drop 2", 123.141, 153.298),
        ("Final", 153.298, 173.403),
        ("Outro", 173.403, 183.455),
    ],
    "refract": [
        ("Intro", 0.0, 10.052),
        ("Verse A", 10.052, 30.157),
        ("Verse B", 30.157, 45.236),
        ("Pre-Lift", 45.236, 55.288),
        ("Drop 1", 55.288, 85.445),
        ("Break 7/8", 85.445, 103.037),
        ("Bridge", 103.037, 113.089),
        ("Build", 113.089, 123.141),
        ("Drop 2", 123.141, 153.298),
        ("Final", 153.298, 173.403),
        ("Outro", 173.403, 183.455),
    ],
    "intro-outro-study": [
        ("1 Solo", 0.0, 10.052),
        ("2 Pulse", 10.052, 20.105),
        ("3 Fragmented", 20.105, 30.157),
        ("4 Drone", 30.157, 40.210),
        ("5 Dissolve", 40.210, 50.262),
        ("6 Cut", 50.262, 60.314),
        ("7 Unresolved", 60.314, 70.367),
        ("8 Return", 70.367, 80.419),
    ],
    "shatterlight": [
        ("Intro", 0.0, 10.052),
        ("A1", 10.052, 20.105),
        ("A2", 20.105, 30.157),
        ("B1 inversion", 30.157, 40.210),
        ("B2 sequence", 40.210, 50.262),
        ("C1 fragment", 50.262, 60.314),
        ("C2 fragment+beat", 60.314, 70.367),
        ("Break", 70.367, 80.419),
        ("D1 expansion", 80.419, 90.471),
        ("D2 climax", 90.471, 100.524),
        ("A3 return", 100.524, 110.576),
        ("Outro", 110.576, 120.629),
    ],
}

COLORS = np.array(
    [
        [8, 8, 24],
        [35, 20, 70],
        [80, 24, 100],
        [140, 40, 90],
        [210, 75, 65],
        [245, 150, 60],
        [255, 225, 145],
        [255, 245, 190],
    ],
    dtype=np.float32,
)


def read_wav(path: Path) -> tuple[np.ndarray, int]:
    raw = path.read_bytes()
    if raw[:4] != b"RIFF" or raw[8:12] != b"WAVE":
        raise ValueError(f"{path} is not a RIFF/WAVE file")
    position = 12
    fmt = None
    payload = None
    while position + 8 <= len(raw):
        chunk_id = raw[position : position + 4]
        size = struct.unpack("<I", raw[position + 4 : position + 8])[0]
        body = raw[position + 8 : position + 8 + size]
        if chunk_id == b"fmt ":
            fmt = struct.unpack("<HHIIHH", body[:16])
        elif chunk_id == b"data":
            payload = body
        position += 8 + size + (size & 1)
    if fmt is None or payload is None:
        raise ValueError("missing fmt or data chunk")
    channels, sample_rate, bits = fmt[1], fmt[2], fmt[5]
    if fmt[0] == 3:
        samples = np.frombuffer(payload, dtype="<f4").astype(np.float32)
    elif fmt[0] == 1 and bits == 16:
        samples = np.frombuffer(payload, dtype="<i2").astype(np.float32) / 32768.0
    else:
        raise ValueError(f"unsupported WAV encoding: format={fmt[0]} bits={bits}")
    return samples.reshape(-1, channels), sample_rate


def write_wav16(source: np.ndarray, sample_rate: int, destination: Path) -> None:
    clipped = np.clip(source, -1.0, 1.0)
    pcm = np.round(clipped * 32767.0).astype("<i2")
    with wave.open(str(destination), "wb") as handle:
        handle.setnchannels(source.shape[1])
        handle.setsampwidth(2)
        handle.setframerate(sample_rate)
        handle.writeframes(pcm.tobytes())


def colored_spectrum(magnitude: np.ndarray) -> np.ndarray:
    normalized = np.clip(magnitude, 0.0, 1.0)
    scaled = normalized * (len(COLORS) - 1)
    low = np.floor(scaled).astype(np.int32)
    high = np.minimum(low + 1, len(COLORS) - 1)
    fraction = (scaled - low)[..., None]
    rgb = COLORS[low] * (1.0 - fraction) + COLORS[high] * fraction
    return rgb.astype(np.uint8)


def make_waveform(mono: np.ndarray, sample_rate: int, width: int, height: int,
                  destination: Path, sections, title: str) -> None:
    image = Image.new("RGB", (width, height), (10, 10, 18))
    draw = ImageDraw.Draw(image)
    try:
        font = ImageFont.truetype("C:/Windows/Fonts/segoeui.ttf", 17)
        small = ImageFont.truetype("C:/Windows/Fonts/segoeui.ttf", 13)
    except OSError:
        font = ImageFont.load_default()
        small = font

    left, right, top, bottom = 40, width - 30, 56, height - 54
    columns = right - left
    block = max(1, len(mono) // columns)
    for column in range(columns):
        start = column * block
        end = min(len(mono), start + block)
        if start >= end:
            break
        segment = mono[start:end]
        low = float(np.min(segment))
        high = float(np.max(segment))
        y0 = int(bottom - (high * 0.5 + 0.5) * (bottom - top))
        y1 = int(bottom - (low * 0.5 + 0.5) * (bottom - top))
        draw.line((left + column, y0, left + column, y1), fill=(245, 150, 60))

    duration = len(mono) / sample_rate
    draw.text((left, 14), title, fill=(255, 240, 210), font=font)
    peak = float(np.max(np.abs(mono)))
    draw.text((left, 34), f"{sections[-1][2]:.2f} s musical   peak "
                          f"{20*np.log10(peak+1e-12):.2f} dBFS   "
                          f"{duration:.2f} s total",
              fill=(190, 180, 200), font=small)

    for name, start, end in sections:
        x0 = left + int(start / duration * columns)
        x1 = left + int(min(end, duration) / duration * columns)
        draw.rectangle((x0, top, x1, bottom), outline=(70, 60, 90))
        draw.line((x0, top, x0, bottom), fill=(110, 100, 140))
        draw.text((x0 + 3, top + 4), name, fill=(220, 210, 235), font=small)
    draw.line((left, (top + bottom) // 2, right, (top + bottom) // 2),
              fill=(60, 55, 75))
    draw.text((left, bottom + 12), "0:00", fill=(160, 155, 175), font=small)
    end_seconds = sections[-1][2]
    total_seconds = int(round(end_seconds))
    end_label = f"{total_seconds // 60}:{total_seconds % 60:02d}"
    draw.text((right - 40, bottom + 12), end_label, fill=(160, 155, 175), font=small)
    image.save(destination)


def make_spectrogram(mono: np.ndarray, sample_rate: int, width: int, height: int,
                     destination: Path, sections) -> None:
    frame_size = 2048
    hop = 1024
    window = np.hanning(frame_size).astype(np.float32)
    frames = 1 + max(0, (len(mono) - frame_size) // hop)
    columns = min(1600, frames)
    rows = 520
    magnitude_data = np.zeros((rows, columns), dtype=np.float32)

    freq_bins = frame_size // 2 + 1
    frequencies = np.fft.rfftfreq(frame_size, 1.0 / sample_rate)
    log_edges = np.geomspace(30.0, sample_rate * 0.48, rows + 1)
    band_indices = np.searchsorted(frequencies, log_edges)
    band_indices = np.clip(band_indices, 0, freq_bins - 1)

    frame_indices = np.linspace(0, max(0, frames - 1), columns).astype(np.int64)
    for column, frame_index in enumerate(frame_indices):
        start = frame_index * hop
        segment = mono[start : start + frame_size]
        if len(segment) < frame_size:
            break
        magnitude = np.abs(np.fft.rfft(segment * window))
        for row in range(rows):
            a = band_indices[row]
            b = max(a + 1, band_indices[row + 1])
            value = float(np.mean(magnitude[a:b]))
            magnitude_data[row, column] = value
    db = 20.0 * np.log10(magnitude_data + 1e-9)
    db -= float(np.max(db))
    db = np.clip((db + 85.0) / 85.0, 0.0, 1.0)
    db = np.power(db, 1.6)
    rgb = colored_spectrum(db)
    rgb = np.flipud(rgb)
    image = Image.fromarray(rgb, "RGB").resize((width, height), Image.Resampling.BILINEAR)
    draw = ImageDraw.Draw(image)
    try:
        font = ImageFont.truetype("C:/Windows/Fonts/segoeui.ttf", 13)
        tiny = ImageFont.truetype("C:/Windows/Fonts/segoeui.ttf", 11)
    except OSError:
        font = ImageFont.load_default()
        tiny = font
    duration = len(mono) / sample_rate
    for index, (name, start, end) in enumerate(sections):
        x = int(start / duration * width)
        draw.line((x, 0, x, height), fill=(175, 165, 200))
        y = 6 if index % 2 == 0 else 24
        label_width = draw.textlength(name, font=tiny)
        draw.rectangle((x + 2, y - 2, x + 6 + label_width, y + 14),
                       fill=(12, 10, 22))
        draw.text((x + 4, y), name, fill=(255, 244, 220), font=tiny)
    draw.rectangle((6, height - 24, 62, height - 6), fill=(12, 10, 22))
    draw.text((8, height - 22), "30 Hz", fill=(225, 220, 235), font=font)
    draw.rectangle((6, 6, 66, 24), fill=(12, 10, 22))
    draw.text((8, 8), "20 kHz", fill=(225, 220, 235), font=font)
    image.save(destination)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("wav", type=Path)
    parser.add_argument("--out", type=Path, default=None)
    parser.add_argument("--wav16", action="store_true")
    parser.add_argument("--trim", type=float, default=0.0,
                        help="trim the 16-bit copy to this many seconds")
    parser.add_argument("--map", choices=sorted(SECTION_MAPS), default="aetherglass")
    parser.add_argument("--name", default=None,
                        help="output stem (defaults to the WAV stem)")
    args = parser.parse_args()

    samples, sample_rate = read_wav(args.wav)
    mono = samples.mean(axis=1)
    duration = len(mono) / sample_rate
    print(f"file       {args.wav}")
    print(f"format     {sample_rate} Hz, {samples.shape[1]} channels, "
          f"{duration:.3f} s")
    print(f"peak       {20*np.log10(np.max(np.abs(samples))+1e-12):.2f} dBFS")
    print(f"rms        {20*np.log10(np.sqrt(np.mean(mono**2))+1e-12):.2f} dBFS")
    print(f"finite     {np.isfinite(samples).all()}")
    print(f"clipped    {int(np.sum(np.abs(samples) >= 0.9999))}")

    output = args.out or args.wav.parent
    output.mkdir(parents=True, exist_ok=True)
    stem = args.name or args.wav.stem
    sections = SECTION_MAPS[args.map]
    make_waveform(mono, sample_rate, 1800, 520, output / f"{stem}-waveform.png",
                  sections, TITLES[args.map])
    make_spectrogram(mono, sample_rate, 1800, 520,
                     output / f"{stem}-spectrogram.png", sections)
    if args.wav16:
        wav16 = output / f"{stem}-16bit.wav"
        export = samples
        if args.trim > 0.0:
            export = samples[: int(args.trim * sample_rate)]
        write_wav16(export, sample_rate, wav16)
        print(f"wrote      {wav16} ({wav16.stat().st_size / 1e6:.1f} MB, "
              f"{len(export) / sample_rate:.2f} s)")
    print(f"wrote      {output / f'{stem}-waveform.png'}")
    print(f"wrote      {output / f'{stem}-spectrogram.png'}")


if __name__ == "__main__":
    main()
