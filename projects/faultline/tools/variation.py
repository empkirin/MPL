import io, sys
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

path = str(ROOT / "faultline.mpl")
src = io.open(path, encoding="utf-8").read()

themeA2 = '''let ThemeA2 = notes span 2 bars {
  C6  @ 0    for 3/16 vel 110,
  Ab5 @ 3/16 for 3/16 vel 104,
  Eb5 @ 6/16 for 2/16 vel 98,
  F5  @ 8/16 for 3/16 vel 100,
  Ab5 @ 11/16 for 4/16 vel 96,
  Bb5 @ 1    for 3/16 vel 108,
  G5  @ 19/16 for 3/16 vel 102,
  Eb5 @ 22/16 for 2/16 vel 96,
  F5  @ 24/16 for 3/16 vel 100,
  G5  @ 27/16 for 2/16 vel 104,
  Bb5 @ 29/16 for 3/16 vel 110
};
let ThemeVar = sequence(ThemeQ, ThemeA2);

let ThemeLift  = transpose(Theme, 2 st);'''

repl = [
    ("let ThemeLift  = transpose(Theme, 2 st);", themeA2),
    ('clip Lead   "D1 Theme 2" at 4 bars { play Theme; }',
     'clip Lead   "D1 Theme 2" at 4 bars { play ThemeVar; }'),
    ('clip Lead   "D2 Theme 2" at 4 bars { play Theme; }',
     'clip Lead   "D2 Theme 2" at 4 bars { play ThemeVar; }'),
    ('clip Lead2  "D2 Double 2" at 4 bars { play Theme; }',
     'clip Lead2  "D2 Double 2" at 4 bars { play ThemeVar; }'),
    ('clip LeadOct "D2 Oct"    at 4 bars { play transpose(Theme, 12 st); }',
     'clip LeadOct "D2 Oct"    at 4 bars { play transpose(ThemeVar, 12 st); }'),
    ('clip Lead   "D3 Theme 2" at 4 bars { play Theme; }',
     'clip Lead   "D3 Theme 2" at 4 bars { play ThemeVar; }'),
]

errors = []
for old, new in repl:
    n = src.count(old)
    if n != 1:
        errors.append((n, old[:60]))
        continue
    src = src.replace(old, new)
if errors:
    for n, o in errors:
        print("count=%d %s" % (n, o))
    sys.exit(1)

io.open(path, "w", encoding="utf-8", newline="\n").write(src)
print("ok")
