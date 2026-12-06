import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

p = str(ROOT / "faultline.mpl")
s = io.open(p, encoding="utf-8").read()

repl = [
    # Builds: lift the sub an octave so the drop's F1 lands harder.
    ('clip Sub    "B1 Sub"    { play Sub8; }',
     'clip Sub    "B1 Sub"    { play transpose(Sub8, 12 st); }'),
    ('clip Sub    "B2 Sub"    { play Sub8; }',
     'clip Sub    "B2 Sub"    { play transpose(Sub8, 12 st); }'),
    # Outro: sub leaves after 4 bars so the piece dissolves.
    ('clip Sub    "O Sub"    { play repeat(SubF, 8); }',
     'clip Sub    "O Sub"    { play repeat(SubF, 4); }'),
    # Master limiter/gain matched to the mastering solver's solution
    # (ceiling -9.736 dB pre-fader, +6.913 dB post-fader).
    ('processor MasterLimit= limiter { ceiling = -1.5 dB; attack = 4 ms; release = 90 ms; };',
     'processor MasterLimit= limiter { ceiling = -9.7 dB; attack = 4 ms; release = 90 ms; };'),
    ('  gain = 0.0 dB;', '  gain = 6.9 dB;'),
    # Relative section levels: Drop3 must be the biggest.
    ('  48: 1.0 smoothstep,\n  64: 0.94 linear,',
     '  48: 0.95 smoothstep,\n  64: 0.90 linear,'),
]

errors = []
for old, new in repl:
    n = s.count(old)
    if n != 1:
        errors.append((n, old[:60]))
        continue
    s = s.replace(old, new)
if errors:
    for n, o in errors:
        print("count=%d  %s" % (n, o))
    raise SystemExit(1)

io.open(p, "w", encoding="utf-8", newline="\n").write(s)
print("ok")
