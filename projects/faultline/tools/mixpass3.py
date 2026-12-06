import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

p = str(ROOT / "faultline.mpl")
s = io.open(p, encoding="utf-8").read()

repl = [
    # Builds: no sub in the final build bar -> the drop's F1 has somewhere to land.
    ('clip Sub    "B1 Sub"    { play transpose(Sub8, 12 st); }',
     'clip Sub    "B1 Sub"    { play transpose(sequence(SubF, SubDb, SubAb, SubEb, SubBbm, SubGb, SubDb), 12 st); }'),
    ('clip Sub    "B2 Sub"    { play transpose(Sub8, 12 st); }',
     'clip Sub    "B2 Sub"    { play transpose(sequence(SubF, SubDb, SubAb, SubEb, SubBbm, SubGb, SubDb), 12 st); }'),
    # Drop3 first half: choir enters so the final drop is denser than Drop2.
    ('  clip Choir  "D3 Choir"   at 8 bars { play LiftChoir8; }',
     '  clip Choir  "D3 Choir 0" { play Choir8; }\n  clip Choir  "D3 Choir L" at 8 bars { play LiftChoir8; }'),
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
