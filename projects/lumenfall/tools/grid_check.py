import json
from fractions import Fraction as F
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

d = json.load(open(str(ROOT / "build" / "lumenfall.production.ir")))

NAT = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}


def midi(name):
    pc = NAT[name[0]]
    i = 1
    while i < len(name) and name[i] in "#b":
        pc += 1 if name[i] == "#" else -1
        i += 1
    octave = int(name[i:])
    return 12 * (octave + 1) + pc


def fr(t):
    if "/" in t:
        a, b = t.split("/")
        return F(int(a), int(b))
    return F(int(t), 1)


tot = on16 = on8 = 0
hi = []
for tr in d["tracks"]:
    for c in tr["clips"]:
        start = fr(c["startWholeNotes"])
        for n in c["notes"]:
            t = start + fr(n["offsetWholeNotes"])
            tot += 1
            if (t * 16) % 1 == 0:
                on16 += 1
            if (t * 8) % 1 == 0:
                on8 += 1
            hi.append((midi(n["pitch"]), n["pitch"], tr["name"], c["name"],
                       float(t), n["velocity"]))
hi.sort(key=lambda x: (-x[0], x[4]))
print("notes", tot)
print("on 1/16 grid %.2f%%  on 1/8 grid %.2f%%" % (100 * on16 / tot, 100 * on8 / tot))
print("top 10 notes:")
for h in hi[:10]:
    print("  %-4s %3d  %-8s %-22s t=%7.3f  vel %d" % (h[1], h[0], h[2], h[3], h[4], h[5]))
print("\nFinal section, pitch >= 88:")
for h in hi:
    if 114 <= h[4] < 130 and h[0] >= 88:
        print("  %-4s %3d  %-8s %-22s pct %5.1f  vel %d" % (
            h[1], h[0], h[2], h[3], 100 * (h[4] - 114) / 16, h[5]))
