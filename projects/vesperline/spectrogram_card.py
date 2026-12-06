"""Draw an annotated spectrogram card for Vesperline."""
import math
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from analyze import read_wav, SECTIONS, WHOLE  # noqa: E402

W, H = 1800, 650
BG = (14, 18, 32)
PLOT_BG = (8, 10, 20)
GRID = (54, 60, 82)
TEXT = (232, 236, 244)
MUTED = (150, 158, 178)

LEFT, RIGHT, TOP, BOTTOM = 74, 26, 104, 46
ROWS, COLS = 512, 1600


def font(size, bold=False):
    for path in [r"C:\Windows\Fonts\segoeuib.ttf" if bold else r"C:\Windows\Fonts\segoeui.ttf",
                 r"C:\Windows\Fonts\arialbd.ttf" if bold else r"C:\Windows\Fonts\arial.ttf"]:
        if os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()


def main():
    wav, out = sys.argv[1], sys.argv[2]
    data, sr = read_wav(wav)
    mono = data.mean(axis=1)
    dur = len(mono) / float(sr)

    frame, hop = 2048, 512
    win = np.hanning(frame)
    starts = list(range(0, max(1, len(mono) - frame), hop))
    frames = len(starts)
    spec = np.zeros((frame // 2, frames), dtype=np.float32)
    for i, s in enumerate(starts):
        seg = mono[s:s + frame]
        if len(seg) < frame:
            seg = np.pad(seg, (0, frame - len(seg)))
        spec[:, i] = np.abs(np.fft.rfft(seg * win))[:frame // 2]
    db = 20.0 * np.log10(spec + 1e-9)
    db -= float(np.max(db))
    db = np.clip((db + 78.0) / 78.0, 0.0, 1.0)

    # log-frequency resample
    freqs = np.fft.rfftfreq(frame, 1.0 / sr)[:frame // 2]
    target = np.geomspace(30.0, 18000.0, ROWS)
    idx = np.clip(np.searchsorted(freqs, target), 0, frame // 2 - 1)
    img = db[idx, :]

    # average blocks in time so the card is not aliased
    if frames > COLS:
        step = int(np.ceil(frames / float(COLS)))
        n = frames // step
        img = img[:, :n * step].reshape(ROWS, n, step).mean(axis=2)
    img = img[:, :COLS]

    stops = np.array([
        [8, 8, 24], [36, 18, 84], [120, 38, 104], [208, 84, 58],
        [246, 176, 96], [255, 248, 224],
    ], dtype=np.float32) / 255.0
    pos = np.linspace(0, 1, len(stops))
    flat = img.reshape(-1)
    rgb = np.empty((flat.size, 3), dtype=np.float32)
    for c in range(3):
        rgb[:, c] = np.interp(flat, pos, stops[:, c])
    rgb = (rgb.reshape(img.shape[0], img.shape[1], 3)[::-1] * 255).astype(np.uint8)

    canvas = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(canvas)
    d.rectangle([LEFT, TOP, LEFT + COLS, TOP + ROWS], fill=PLOT_BG)
    canvas.paste(Image.fromarray(rgb), (LEFT, TOP))
    d.rectangle([LEFT, TOP, LEFT + COLS, TOP + ROWS], outline=GRID)

    def y_of(freq):
        y = ((math.log(freq) - math.log(30.0)) /
             (math.log(18000.0) - math.log(30.0)))
        return TOP + ROWS - int(y * (ROWS - 1))

    f_small = font(14)
    for f in [50, 100, 200, 500, 1000, 2000, 4000, 8000, 16000]:
        y = y_of(f)
        d.line([(LEFT, y), (LEFT + COLS, y)], fill=(40, 46, 64))
        label = ("%dk" % (f // 1000)) if f >= 1000 else str(f)
        d.text((LEFT - 44, y - 7), label, font=f_small, fill=MUTED)

    # section separators + labels
    f_label = font(15)
    for name, b0, b1 in SECTIONS:
        x = LEFT + int(COLS * (b0 * WHOLE) / dur)
        d.line([(x, TOP), (x, TOP + ROWS)], fill=(96, 104, 128))
        label = name.replace("7/8", " 7/8")
        if int(COLS * (b1 - b0) * WHOLE / dur) > 76:
            bb = d.textbbox((0, 0), label, font=f_label)
            d.rectangle([x + 5, TOP - 20, x + 11 + bb[2], TOP - 6], fill=BG)
            d.text((x + 8, TOP - 20), label, font=f_label, fill=TEXT)
        # time tick
        d.line([(x, TOP + ROWS), (x, TOP + ROWS + 6)], fill=GRID)
        mm, ss = int(b0 * WHOLE // 60), int(b0 * WHOLE % 60)
        d.text((x + 4, TOP + ROWS + 8), "%d:%02d" % (mm, ss), font=font(12), fill=MUTED)

    d.text((LEFT, 16), "Vesperline - spectrogram (log frequency, 30 Hz-18 kHz)",
           font=font(22, bold=True), fill=TEXT)
    d.text((LEFT, 44), "level range 78 dB; harmonic walls = sustained chord beds, gaps = section holes",
           font=font(14), fill=MUTED)

    parent = os.path.dirname(out)
    if parent:
        os.makedirs(parent, exist_ok=True)
    canvas.save(out)
    print("wrote", out)


if __name__ == "__main__":
    main()



