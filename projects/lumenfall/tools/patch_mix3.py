"""Third pass: cluster register, Theme A rhythm variety, final master trim."""
import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

P = str(ROOT / "lumenfall.mpl")
s = io.open(P, encoding="utf-8").read()

def rep(old, new):
    global s
    if old not in s:
        raise SystemExit("pattern not found:\n" + old[:160])
    s = s.replace(old, new, 1)

# ---- cluster: mid-register knock, no low build-up ------------------------
rep("processor ClusterHp = biquad { mode = highpass; frequency = 55 Hz; q = 0.7; };",
    "processor ClusterHp = biquad { mode = highpass; frequency = 100 Hz; q = 0.7; };")
rep("  repeat(cycle(R8A, [F#2], 74), 2),\n  repeat(cycle(R8A, [F#2], 82), 2),\n  repeat(cycle(R16A, [F#2], 90), 2)",
    "  repeat(cycle(R8A, [F#3], 74), 2),\n  repeat(cycle(R8A, [F#3], 82), 2),\n  repeat(cycle(R16A, [F#3], 90), 2)")
rep("  repeat(cycle(R8A, [A2], 66), 2),\n  repeat(cycle(R8A, [A2], 74), 2),\n  repeat(cycle(R16A, [A2], 82), 2)",
    "  repeat(cycle(R8A, [G#3], 66), 2),\n  repeat(cycle(R8A, [G#3], 74), 2),\n  repeat(cycle(R16A, [G#3], 82), 2)")
rep("  repeat(cycle(R8A, [F#2], 78), 2),\n  repeat(cycle(R16A, [F#2], 88), 2),\n  repeat(cycle(R16A, [F#2], 100), 2),\n  cycle(R8A, [F#2], 112)",
    "  repeat(cycle(R8A, [F#3], 78), 2),\n  repeat(cycle(R16A, [F#3], 88), 2),\n  repeat(cycle(R16A, [F#3], 100), 2),\n  cycle(R8A, [F#3], 112)")
rep("  repeat(cycle(R8A, [A2], 70), 2),\n  repeat(cycle(R16A, [A2], 80), 2),\n  repeat(cycle(R16A, [A2], 94), 2),\n  cycle(R8A, [G#2], 104)",
    "  repeat(cycle(R8A, [G#3], 70), 2),\n  repeat(cycle(R16A, [G#3], 80), 2),\n  repeat(cycle(R16A, [G#3], 94), 2),\n  cycle(R8A, [G#3], 104)")

# ---- Theme A: one short-short-long bar and a weighted climax ------------
rep("""  F#4 @ 1 for 1/4 vel 84,   A4 @ 5/4 for 1/4 vel 82,
  B4 @ 3/2 for 1/4 vel 80,  C#5 @ 7/4 for 1/4 vel 84,
  E5 @ 2 for 1/4 vel 90,    C#5 @ 9/4 for 1/8 vel 82,
  B4 @ 19/8 for 1/8 vel 78, A4 @ 5/2 for 1/2 vel 84,
  G#4 @ 3 for 1/4 vel 82,   B4 @ 13/4 for 1/4 vel 84,
  F#5 @ 7/2 for 1/2 vel 90,""",
"""  F#4 @ 1 for 1/4 vel 84,   A4 @ 5/4 for 1/8 vel 82,
  B4 @ 11/8 for 1/8 vel 80, C#5 @ 3/2 for 1/2 vel 84,
  E5 @ 2 for 1/4 vel 90,    C#5 @ 9/4 for 1/8 vel 82,
  B4 @ 19/8 for 1/8 vel 78, A4 @ 5/2 for 1/2 vel 84,
  G#4 @ 3 for 1/4 vel 82,   B4 @ 13/4 for 1/4 vel 84,
  F#5 @ 7/2 for 1/2 vel 90,""")
rep("""  F#5 @ 7 for 1/4 vel 94,   E5 @ 29/4 for 1/4 vel 84,
  C#5 @ 15/2 for 1/4 vel 82, A4 @ 31/4 for 1/4 vel 80
};""",
"""  F#5 @ 7 for 1/2 vel 94,   E5 @ 15/2 for 1/8 vel 84,
  C#5 @ 61/8 for 1/8 vel 82, A4 @ 31/4 for 1/2 vel 80
};""")
rep("""  F#4 @ 1 for 1/4 vel 82,   A4 @ 5/4 for 1/4 vel 80,
  B4 @ 3/2 for 1/4 vel 78,  C#5 @ 7/4 for 1/4 vel 82,
  E5 @ 2 for 1/4 vel 88,    C#5 @ 9/4 for 1/8 vel 80,""",
"""  F#4 @ 1 for 1/4 vel 82,   A4 @ 5/4 for 1/8 vel 80,
  B4 @ 11/8 for 1/8 vel 78, C#5 @ 3/2 for 1/2 vel 82,
  E5 @ 2 for 1/4 vel 88,    C#5 @ 9/4 for 1/8 vel 80,""")

# ---- master densify slightly, then trim ----------------------------------
rep("processor MasterGlue = compressor { threshold = -21 dB; ratio = 2.4; attack = 24 ms; release = 220 ms; makeup = 2.6 dB; };",
    "processor MasterGlue = compressor { threshold = -23 dB; ratio = 2.8; attack = 22 ms; release = 210 ms; makeup = 3.6 dB; };")
rep("processor MasterLimit = limiter { ceiling = -9.95 dB; attack = 4 ms; release = 110 ms; };",
    "processor MasterLimit = limiter { ceiling = -10.25 dB; attack = 4 ms; release = 110 ms; };")
rep("  gain = 8.6 dB;\n}", "  gain = 8.9 dB;\n}")

io.open(P, "w", encoding="utf-8", newline="\n").write(s)
print("patched 3")
