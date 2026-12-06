"""Second balance pass: restore the pedal fundamentals, tame the sub cluster,
lift the intro, add the bridge inversion/retrograde, retune the master.

Kept in the project so the final render is reproducible from the early file.
"""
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

# ---- pedal track: stop high-passing the fundamentals away -----------------
rep("processor FeltHp = biquad { mode = highpass; frequency = 105 Hz; q = 0.7; };",
    """processor FeltHp = biquad { mode = highpass; frequency = 105 Hz; q = 0.7; };
processor DeepHp = biquad { mode = highpass; frequency = 36 Hz; q = 0.65; };
processor DeepLp = biquad { mode = lowpass; frequency = 1900 Hz; q = 0.7; };""")

rep("""track Deep {
  asset = FeltInst;
  role = harmony;
  gain = -17 dB;
  insert FeltHp;
  insert FeltLp;""",
"""track Deep {
  asset = FeltInst;
  role = harmony;
  gain = -17 dB;
  insert DeepHp;
  insert DeepLp;""")

# ---- prepared kit: keep the low body of the kick -------------------------
rep("processor PrepBand = biquad { mode = highpass; frequency = 130 Hz; q = 0.8; };",
    "processor PrepBand = biquad { mode = highpass; frequency = 65 Hz; q = 0.8; };")

# ---- cluster roll: move it out of the sub band ---------------------------
rep("let LiftRollLow = sequence(\n  repeat(cycle(R8A, [F#1], 74), 2),\n  repeat(cycle(R8A, [F#1], 82), 2),\n  repeat(cycle(R16A, [F#1], 90), 2)\n);",
    "let LiftRollLow = sequence(\n  repeat(cycle(R8A, [F#2], 74), 2),\n  repeat(cycle(R8A, [F#2], 82), 2),\n  repeat(cycle(R16A, [F#2], 90), 2)\n);")
rep("let LiftRollHigh = sequence(\n  repeat(cycle(R8A, [A1], 66), 2),\n  repeat(cycle(R8A, [A1], 74), 2),\n  repeat(cycle(R16A, [A1], 82), 2)\n);",
    "let LiftRollHigh = sequence(\n  repeat(cycle(R8A, [A2], 66), 2),\n  repeat(cycle(R8A, [A2], 74), 2),\n  repeat(cycle(R16A, [A2], 82), 2)\n);")
rep("let BuildRollLow = sequence(\n  repeat(cycle(R8A, [F#1], 78), 2),\n  repeat(cycle(R16A, [F#1], 88), 2),\n  repeat(cycle(R16A, [F#1], 100), 2),\n  cycle(R8A, [F#1], 112)\n);",
    "let BuildRollLow = sequence(\n  repeat(cycle(R8A, [F#2], 78), 2),\n  repeat(cycle(R16A, [F#2], 88), 2),\n  repeat(cycle(R16A, [F#2], 100), 2),\n  cycle(R8A, [F#2], 112)\n);")
rep("let BuildRollHigh = sequence(\n  repeat(cycle(R8A, [A1], 70), 2),\n  repeat(cycle(R16A, [A1], 80), 2),\n  repeat(cycle(R16A, [A1], 94), 2),\n  cycle(R8A, [G#1], 104)\n);",
    "let BuildRollHigh = sequence(\n  repeat(cycle(R8A, [A2], 70), 2),\n  repeat(cycle(R16A, [A2], 80), 2),\n  repeat(cycle(R16A, [A2], 94), 2),\n  cycle(R8A, [G#2], 104)\n);")

rep("processor ClusterLp = biquad { mode = lowpass; frequency = 3000 Hz; q = 0.8; };",
    """processor ClusterLp = biquad { mode = lowpass; frequency = 3000 Hz; q = 0.8; };
processor ClusterHp = biquad { mode = highpass; frequency = 55 Hz; q = 0.7; };""")
rep("  insert ClusterLp;\n  insert ClusterDrive;", "  insert ClusterHp;\n  insert ClusterLp;\n  insert ClusterDrive;")

# ---- intro: bring the first light forward --------------------------------
rep("""let IntroHigh = notes span 8 bars {
  A5 @ 0 for 1/2 vel 46,
  E6 @ 3/4 for 1/4 vel 40,
  C#6 @ 9/8 for 3/8 vel 44,
  B5 @ 25/8 for 1/4 vel 38,
  A5 @ 27/8 for 1/4 vel 42,
  G#5 @ 41/8 for 1/2 vel 36,
  F#5 @ 57/8 for 1/2 vel 40
};""",
"""let IntroHigh = notes span 8 bars {
  A5 @ 0 for 1/2 vel 60,
  E6 @ 3/4 for 1/4 vel 52,
  C#6 @ 9/8 for 3/8 vel 56,
  B5 @ 25/8 for 1/4 vel 48,
  A5 @ 27/8 for 1/4 vel 54,
  G#5 @ 41/8 for 1/2 vel 46,
  F#5 @ 57/8 for 1/2 vel 52
};""")
rep("let IntroFragment = notes span 4 bars {\n  C#5 @ 0 for 1/4 vel 54,   D5 @ 1/4 for 1/8 vel 46,\n  C#5 @ 3/8 for 1/8 vel 48, A4 @ 1/2 for 1/2 vel 52,\n  F#4 @ 1 for 1/2 vel 50,   A4 @ 3/2 for 1/4 vel 48,\n  B4 @ 7/4 for 1/4 vel 50,\n  C#5 @ 2 for 1/2 vel 54,   E5 @ 5/2 for 1/2 vel 50,\n  G#4 @ 3 for 1/2 vel 48,   B4 @ 7/2 for 1/2 vel 50\n};",
    "let IntroFragment = notes span 4 bars {\n  C#5 @ 0 for 1/4 vel 66,   D5 @ 1/4 for 1/8 vel 58,\n  C#5 @ 3/8 for 1/8 vel 60, A4 @ 1/2 for 1/2 vel 64,\n  F#4 @ 1 for 1/2 vel 62,   A4 @ 3/2 for 1/4 vel 60,\n  B4 @ 7/4 for 1/4 vel 62,\n  C#5 @ 2 for 1/2 vel 66,   E5 @ 5/2 for 1/2 vel 62,\n  G#4 @ 3 for 1/2 vel 60,   B4 @ 7/2 for 1/2 vel 62\n};")
rep("let IArpFsm = cycle(R8A, [F#2, C#3, F#3, A3, C#4, E4, C#4, A3], 44);",
    "let IArpFsm = cycle(R8A, [F#2, C#3, F#3, A3, C#4, E4, C#4, A3], 54);")
rep("let IArpDmaj = cycle(R8A, [D2, A2, D3, F#3, A3, C#4, A3, F#3], 44);",
    "let IArpDmaj = cycle(R8A, [D2, A2, D3, F#3, A3, C#4, A3, F#3], 54);")
rep("let IArpE = cycle(R8A, [E2, B2, E3, G#3, C#4, G#3, E3, B2], 44);",
    "let IArpE = cycle(R8A, [E2, B2, E3, G#3, C#4, G#3, E3, B2], 54);")
rep("let IntroAir = notes span 2 bars {\n  A6 @ 0 for 1/2 vel 32,\n  E6 @ 1 for 1/2 vel 28\n};",
    "let IntroAir = notes span 2 bars {\n  A6 @ 0 for 1/2 vel 42,\n  E6 @ 1 for 1/2 vel 38\n};")

# ---- bridge: add a retrograde and a diatonic inversion -------------------
rep("""let BridgeHarm = notes span 4 bars {
  G#6 @ 0 for 1/2 vel 34, E6 @ 1 for 1/2 vel 30,
  C#6 @ 2 for 1/2 vel 32, A5 @ 3 for 1/2 vel 28
};""",
"""let BridgeHarm = notes span 4 bars {
  G#6 @ 0 for 1/2 vel 34, E6 @ 1 for 1/2 vel 30,
  C#6 @ 2 for 1/2 vel 32, A5 @ 3 for 1/2 vel 28
};
// Diatonic inversion of the Theme B head around C#5 (F# minor):
// F#5 A5 C#6 B5 A5 becomes G#5 E5 C#5 D5 E5.
let InvertedHead = notes span 4 bars {
  G#5 @ 0 for 1/8 vel 64,   E5 @ 1/8 for 1/8 vel 58,
  C#5 @ 1/4 for 1/2 vel 66, D5 @ 3/4 for 1/8 vel 56,
  E5 @ 7/8 for 1/8 vel 60,
  C#5 @ 1 for 1/4 vel 64,   B4 @ 5/4 for 1/8 vel 56,
  G#4 @ 11/8 for 1/8 vel 58, F#4 @ 3/2 for 1/2 vel 62,
  A4 @ 2 for 1/2 vel 60,    G#4 @ 5/2 for 1/2 vel 56,
  F#4 @ 3 for 1 whole vel 64
};""")
rep("""  clip Spark  "Bridge Harm" at 4 bars { play BridgeHarm; velocity = SwellBridge; }
}""",
"""  clip Spark  "Bridge Harm" at 4 bars { play BridgeHarm; velocity = SwellBridge; }
  clip Ghost  "Bridge Retrograde" at 4 bars { play reverse(ThemeAAug4); velocity = SwellBridge; }
  clip Mirror "Bridge Inversion" at 4 bars { play InvertedHead; velocity = SwellBridge; }
}""")

# ---- tone: a touch more air ---------------------------------------------
rep("processor GrandTone = biquad { mode = peaking; frequency = 2900 Hz; q = 0.85; gain = 1.8 dB; };",
    "processor GrandTone = biquad { mode = peaking; frequency = 2900 Hz; q = 0.85; gain = 2.4 dB; };")
rep("processor WeaveScoop = biquad { mode = peaking; frequency = 1600 Hz; q = 1.1; gain = -2.2 dB; };",
    "processor WeaveScoop = biquad { mode = peaking; frequency = 1600 Hz; q = 1.1; gain = -1.6 dB; };")
rep("processor Hall = reverb { room = 0.87; damping = 0.29; mix = 0.62; };",
    "processor Hall = reverb { room = 0.87; damping = 0.26; mix = 0.62; };")

# ---- master: +1 dB, limiter ceiling tracks the post-gain peak ------------
rep("processor MasterLimit = limiter { ceiling = -8.8 dB; attack = 4 ms; release = 110 ms; };",
    "processor MasterLimit = limiter { ceiling = -9.95 dB; attack = 4 ms; release = 110 ms; };")
rep("  gain = 7.6 dB;\n}", "  gain = 8.6 dB;\n}")

io.open(P, "w", encoding="utf-8", newline="\n").write(s)
print("patched 2")
