"""Draw the Vesperline waveform card (matches docs/images style)."""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from analyze import read_wav, SECTIONS, WHOLE  # noqa: E402

W, H = 1800, 520
BG = (14, 18, 32)
PLOT_BG = (8, 10, 20)
GRID = (44, 50, 70)
WAVE = (240, 158, 74)
WAVE_DIM = (196, 126, 58)
TEXT = (232, 236, 244)
MUTED = (150, 158, 178)

LEFT, RIGHT, TOP, BOTTOM = 40, 20, 78, 36


def font(size, bold=False):
    candidates = [
        r"C:\Windows\Fonts\segoeuib.ttf" if bold else r"C:\Windows\Fonts\segoeui.ttf",
        r"C:\Windows\Fonts\arialbd.ttf" if bold else r"C:\Windows\Fonts\arial.ttf",
    ]
    for path in candidates:
        if os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()


def main():
    wav = sys.argv[1]
    out = sys.argv[2]
    data, sr = read_wav(wav)
    mono = data.mean(axis=1)
    dur = len(mono) / float(sr)
    peak = float(np.max(np.abs(data)))

    img = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(img)
    d.rectangle([LEFT, TOP, W - RIGHT, H - BOTTOM], fill=PLOT_BG)

    cols = W - LEFT - RIGHT
    step = max(1, len(mono) // cols)
    env = np.array([
        (float(np.min(mono[i:i + step])), float(np.max(mono[i:i + step])))
        for i in range(0, len(mono) - step + 1, step)
    ])
    env = env[:cols]
    mid = (TOP + H - BOTTOM) // 2
    half = (H - BOTTOM - TOP) // 2 - 8
    scale = half / max(1e-9, max(abs(env).max(), 0.05))
    for i, (lo, hi) in enumerate(env):
        x = LEFT + i
        d.line([(x, mid - hi * scale), (x, mid - lo * scale)],
               fill=WAVE if abs(hi - lo) > 0.02 else WAVE_DIM)

    # section separators and labels
    f_label = font(15)
    for name, b0, b1 in SECTIONS:
        x0 = LEFT + int(cols * (b0 * WHOLE) / dur)
        x1 = LEFT + int(cols * (b1 * WHOLE) / dur)
        d.line([(x0, TOP), (x0, H - BOTTOM)], fill=GRID)
        label = name.replace("7/8", " 7/8")
        if x1 - x0 > 76:
            bx = d.textbbox((0, 0), label, font=f_label)
            tw, th = bx[2] - bx[0], bx[3] - bx[1]
            d.rectangle([x0 + 6, TOP + 4, x0 + 12 + tw, TOP + 12 + th], fill=PLOT_BG)
            d.text((x0 + 9, TOP + 6), label, font=f_label, fill=TEXT)
    d.line([(LEFT, mid), (W - RIGHT, mid)], fill=GRID)

    total = "%d:%05.2f" % (int(dur // 60), dur % 60)
    d.text((LEFT, 14), "Vesperline - 184 BPM artcore in F# minor",
           font=font(24, bold=True), fill=TEXT)
    d.text((LEFT, 46),
           "%.2f s  peak %.2f dBFS  %s total" % (dur, 20 * np.log10(peak), total),
           font=font(15), fill=MUTED)
    d.text((LEFT, H - 26), "0:00", font=font(14), fill=MUTED)
    d.text((W - RIGHT - 70, H - 26), "3:33", font=font(14), fill=MUTED)

    os.makedirs(os.path.dirname(out), exist_ok=True)
    img.save(out)
    print("wrote", out, "dur %.2f peak %.2f dBFS" % (dur, 20 * np.log10(peak)))


if __name__ == "__main__":
    main()
