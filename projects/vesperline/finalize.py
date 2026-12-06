"""Trim the render tail and write a 16-bit delivery WAV."""
import pathlib
import sys
import wave

import numpy as np

ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
from analyze import read_wav  # noqa: E402

src = sys.argv[1]
dst = sys.argv[2]
seconds = float(sys.argv[3]) if len(sys.argv) > 3 else 213.0

data, sr = read_wav(src)
n = int(seconds * sr)
data = data[:n]

# short safety fade on the last 30 ms (the master arc already fades to 0)
fade = int(0.03 * sr)
if fade > 0 and len(data) > fade:
    ramp = np.linspace(1.0, 0.0, fade)[:, None]
    data[-fade:] *= ramp

peak = float(np.max(np.abs(data)))
print("trimmed seconds %.2f  peak %.2f dBFS  samples %d"
      % (len(data) / sr, 20 * np.log10(peak), len(data)))

pcm = np.clip(np.round(data * 32767.0), -32768, 32767).astype("<i2")
with wave.open(dst, "wb") as w:
    w.setnchannels(data.shape[1])
    w.setsampwidth(2)
    w.setframerate(sr)
    w.writeframes(pcm.tobytes())
print("wrote", dst)
