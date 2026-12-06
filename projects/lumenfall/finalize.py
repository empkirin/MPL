"""Trim the render tail and write the 16-bit delivery WAV.

Usage: python finalize.py <src.wav> <dst.wav> <seconds> [fadeSeconds]
"""
import pathlib
import sys
import wave

import numpy as np

ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
from analyze import read_wav  # noqa: E402

src, dst = sys.argv[1], sys.argv[2]
seconds = float(sys.argv[3]) if len(sys.argv) > 3 else 186.0
fade_s = float(sys.argv[4]) if len(sys.argv) > 4 else 1.2

data, sr = read_wav(src)
n = min(len(data), int(seconds * sr))
data = data[:n].copy()

fade = int(fade_s * sr)
if fade > 0 and len(data) > fade:
    ramp = np.linspace(1.0, 0.0, fade)[:, None]
    data[-fade:] *= ramp

peak = float(np.max(np.abs(data)))
rms = float(np.sqrt(np.mean(data ** 2)))
print("trimmed %.2f s  sample peak %.2f dBFS  rms %.2f dBFS"
      % (len(data) / sr, 20 * np.log10(max(peak, 1e-9)),
         20 * np.log10(max(rms, 1e-9))))

pcm = np.clip(np.round(data * 32767.0), -32768, 32767).astype("<i2")
with wave.open(dst, "wb") as w:
    w.setnchannels(data.shape[1])
    w.setsampwidth(2)
    w.setframerate(sr)
    w.writeframes(pcm.tobytes())
print("wrote", dst)
