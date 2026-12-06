import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

p = str(ROOT / "faultline.mpl")
s = io.open(p, encoding="utf-8").read()

old = '  clip Lead2  "D3 Double"  at 8 bars { play ThemeLift; }'
new = ('  clip Lead2  "D3 Double 0" { play Theme; }\n'
       '  clip Lead2  "D3 Double 1" at 4 bars { play ThemeVar; }\n'
       '  clip Lead2  "D3 Double L" at 8 bars { play ThemeLift; }')
assert s.count(old) == 1
s = s.replace(old, new)

old2 = '  clip LeadOct "D3 Oct"    at 8 bars { play transpose(ThemeLift, 12 st); }'
new2 = ('  clip LeadOct "D3 Oct 0"  { play transpose(Theme, 12 st); }\n'
        '  clip LeadOct "D3 Oct 1"  at 4 bars { play transpose(ThemeVar, 12 st); }\n'
        '  clip LeadOct "D3 Oct L"  at 8 bars { play transpose(ThemeLift, 12 st); }')
assert s.count(old2) == 1
s = s.replace(old2, new2)

io.open(p, "w", encoding="utf-8", newline="\n").write(s)
print("ok")
