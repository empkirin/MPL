import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

p = str(ROOT / "faultline.mpl")
s = io.open(p, encoding="utf-8").read()

repl = [
    # The build already has a riser; a second impact one bar before the drop
    # collides with the drop impact. Keep only the drop impacts.
    ('  clip Impact "B1 Impact" at 7 bars { play Impact1; }\n', ''),
    ('  clip Impact "B2 Impact" at 7 bars { play Impact1; }\n', ''),
    # Master arc: pull the builds down and jump into the drops.
    ('''  0: 0.62 linear,
  8: 0.74 linear,
  16: 1.0 linear,
  32: 0.82 linear,
  40: 0.88 linear,
  48: 0.95 smoothstep,
  64: 0.90 linear,
  71: 1.0 smoothstep,''',
     '''  0: 0.62 linear,
  8: 0.66 linear,
  15: 0.78 linear,
  16: 1.0 smoothstep,
  32: 0.82 linear,
  40: 0.70 linear,
  47: 0.80 linear,
  48: 0.98 smoothstep,
  64: 0.90 linear,
  71: 1.0 smoothstep,'''),
]

errors = []
for old, new in repl:
    n = s.count(old)
    if n != 1:
        errors.append((n, old[:70]))
        continue
    s = s.replace(old, new)
if errors:
    for n, o in errors:
        print("count=%d  %s" % (n, o))
    raise SystemExit(1)

io.open(p, "w", encoding="utf-8", newline="\n").write(s)
print("ok")
