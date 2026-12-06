"""One-shot mix-balance patch for lumenfall.mpl (kept for reproducibility)."""
import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

P = str(ROOT / "lumenfall.mpl")
s = io.open(P, encoding="utf-8").read()

def rep(old, new):
    global s
    if old not in s:
        raise SystemExit("pattern not found:\n" + old[:120])
    s = s.replace(old, new, 1)

# ---- new expression curves (velocity lanes are multipliers) ----------------
rep("""curve VeryShortGate on relative = linear(0.14, 0.12);""",
"""curve VeryShortGate on relative = linear(0.14, 0.12);
curve SwellIntro on relative = linear(1.9, 1.7);
curve SwellBreak on relative = linear(1.3, 1.26);
curve SwellBridge on relative = linear(1.9, 1.72);
curve SwellOutro on relative = linear(1.58, 1.18);""")

# ---- track gains / pans ---------------------------------------------------
rep("  gain = -10 dB;\n  pan = -0.08;", "  gain = -9 dB;\n  pan = -0.06;")
rep("  gain = -19 dB;\n  pan = 0.26;", "  gain = -16 dB;\n  pan = 0.38;")
rep("  gain = -14 dB;\n  pan = -0.2;", "  gain = -13 dB;\n  pan = -0.3;")
rep("  gain = -7 dB;\n  insert BassHp;", "  gain = -12 dB;\n  insert BassHp;")
rep("  gain = -13 dB;\n  insert PrepCrush;", "  gain = -14 dB;\n  insert PrepCrush;")
rep("  gain = -21 dB;\n  pan = 0.34;", "  gain = -20 dB;\n  pan = 0.42;")
rep("  gain = -22 dB;\n  pan = -0.3;", "  gain = -21 dB;\n  pan = -0.38;")
rep("  gain = -16 dB;\n  pan = 0.18;", "  gain = -15 dB;\n  pan = 0.28;")
rep("  gain = -17 dB;\n  insert ClusterLp;", "  gain = -16 dB;\n  insert ClusterLp;")
rep("  gain = -15 dB;\n  insert FeltHp;", "  gain = -17 dB;\n  insert FeltHp;")

# ---- bass / mid voicing ---------------------------------------------------
rep("processor BassLp = biquad { mode = lowpass; frequency = 380 Hz; q = 0.7; };",
    "processor BassLp = biquad { mode = lowpass; frequency = 320 Hz; q = 0.7; };")
rep("processor BassShelf = biquad { mode = lowshelf; frequency = 90 Hz; q = 0.7; gain = 3.4 dB; };",
    "processor BassShelf = biquad { mode = lowshelf; frequency = 90 Hz; q = 0.7; gain = 1.2 dB; };")
rep("processor BassComp = compressor { threshold = -18 dB; ratio = 3.2; attack = 12 ms; release = 140 ms; makeup = 3.2 dB; };",
    "processor BassComp = compressor { threshold = -18 dB; ratio = 3.2; attack = 12 ms; release = 140 ms; makeup = 1.5 dB; };")
rep("processor BassHp = biquad { mode = highpass; frequency = 34 Hz; q = 0.65; };",
    "processor BassHp = biquad { mode = highpass; frequency = 38 Hz; q = 0.65; };")

# ---- quieter chapters get a velocity multiplier, not a new arrangement ----
rep('clip Grand  "Intro High" { play IntroHigh; velocity = CloseSoft; }',
    'clip Grand  "Intro High" { play IntroHigh; velocity = SwellIntro; }')
rep('clip Ghost  "Intro Fragment" at 5 bars { play IntroFragment; }',
    'clip Ghost  "Intro Fragment" at 5 bars { play IntroFragment; velocity = SwellIntro; }')
rep('clip Deep   "Intro Pedal" at 4 bars { play IntroPedal8; }',
    'clip Deep   "Intro Pedal" at 4 bars { play IntroPedal8; velocity = SwellIntro; }')
rep('clip Weave  "Intro Weave" at 8 bars { play sequence(IArpFsm, IArpFsm, IArpDmaj, IArpE); }',
    'clip Weave  "Intro Weave" at 8 bars { play sequence(IArpFsm, IArpFsm, IArpDmaj, IArpE); velocity = SwellIntro; }')
rep('clip Spark  "Intro Air" at 10 bars { play IntroAir; }',
    'clip Spark  "Intro Air" at 10 bars { play IntroAir; velocity = SwellIntro; }')

rep('clip Grand  "Break Theme A" { play sequence(ThemeC1, ThemeC2); }',
    'clip Grand  "Break Theme A" { play sequence(ThemeC1, ThemeC2); velocity = SwellBreak; }')
rep('clip Felt   "Break Theme B" at 8 bars { play sequence(ThemeC1Low, ThemeC2Low); }',
    'clip Felt   "Break Theme B" at 8 bars { play sequence(ThemeC1Low, ThemeC2Low); velocity = SwellBreak; }')
rep('clip Deep   "Break Pedal" { play sequence(BreakPedal1, BreakPedal2); }',
    'clip Deep   "Break Pedal" { play sequence(BreakPedal1, BreakPedal2); velocity = SwellBreak; }')
rep('clip Weave  "Break Weave" at 8 bars { play BreakWeave8; }',
    'clip Weave  "Break Weave" at 8 bars { play BreakWeave8; velocity = SwellBreak; }')
rep('clip Prep   "Break Rim" { play repeat(Rim7, 16); gate = ShortGate; }',
    'clip Prep   "Break Rim" { play repeat(Rim7, 16); velocity = SwellBreak; gate = ShortGate; }')
rep('clip Spark  "Break Harmonics A" { play BreakHarm8; }',
    'clip Spark  "Break Harmonics A" { play BreakHarm8; velocity = SwellBreak; }')
rep('clip Spark  "Break Harmonics B" at 8 bars { play BreakHarm8; }',
    'clip Spark  "Break Harmonics B" at 8 bars { play BreakHarm8; velocity = SwellBreak; }')

rep('clip Felt   "Bridge Theme" { play sequence(ThemeAAug4, ThemeAAug4b); }',
    'clip Felt   "Bridge Theme" { play sequence(ThemeAAug4, ThemeAAug4b); velocity = SwellBridge; }')
rep('clip Deep   "Bridge Pedal" { play BridgePedal; }',
    'clip Deep   "Bridge Pedal" { play BridgePedal; velocity = SwellBridge; }')
rep('clip Weave  "Bridge Arp" { play sequence(BridgeArpDesc, BridgeArpDesc); }',
    'clip Weave  "Bridge Arp" { play sequence(BridgeArpDesc, BridgeArpDesc); velocity = SwellBridge; }')
rep('clip Spark  "Bridge Harm" at 4 bars { play BridgeHarm; }',
    'clip Spark  "Bridge Harm" at 4 bars { play BridgeHarm; velocity = SwellBridge; }')

rep('clip Grand  "Outro Theme" { play transpose(ThemeA, 2 st); velocity = CloseSoft; }',
    'clip Grand  "Outro Theme" { play transpose(ThemeA, 2 st); velocity = SwellOutro; }')
rep('clip Deep   "Outro Pedal" { play OutroPedal; }',
    'clip Deep   "Outro Pedal" { play OutroPedal; velocity = SwellOutro; }')
rep('clip Felt   "Outro Chords" at 4 bars { play OutroChords; }',
    'clip Felt   "Outro Chords" at 4 bars { play OutroChords; velocity = SwellOutro; }')
rep('clip Spark  "Outro Harm" { play OutroHarm8; }',
    'clip Spark  "Outro Harm" { play OutroHarm8; velocity = SwellOutro; }')
rep('clip Grand  "Outro Last" at 8 bars { play OutroLast; }',
    'clip Grand  "Outro Last" at 8 bars { play OutroLast; velocity = SwellOutro; }')
rep('clip Deep   "Outro Last Pedal" at 8 bars { play OutroLastPedal; }',
    'clip Deep   "Outro Last Pedal" at 8 bars { play OutroLastPedal; velocity = SwellOutro; }')

# ---- flatter section arc (the velocity lanes now carry the chapter level) --
rep("""curve MasterArc on musical for 142 whole = keyframes {
  0: 0.62 smoothstep,
  8: 0.72 linear,
  12: 0.82 linear,
  28: 0.88 linear,
  44: 0.94 linear,
  52: 1.0 linear,
  68: 0.98 linear,
  69: 0.78 smoothstep,
  82: 0.8 linear,
  90: 0.9 linear,
  98: 1.0 linear,
  114: 0.96 linear,
  130: 1.0 linear,
  136: 0.8 linear,
  141: 0.3 smoothstep,
  142: 0.0 linear
};""",
"""curve MasterArc on musical for 142 whole = keyframes {
  0: 0.9 smoothstep,
  12: 0.93 linear,
  28: 0.96 linear,
  44: 0.98 linear,
  52: 1.0 linear,
  68: 0.99 linear,
  69: 0.94 smoothstep,
  82: 0.95 linear,
  90: 0.99 linear,
  98: 1.0 linear,
  114: 0.99 linear,
  130: 1.0 linear,
  136: 0.88 linear,
  141: 0.35 smoothstep,
  142: 0.0 linear
};""")

# ---- open the arpeggio filter earlier ------------------------------------
rep("""curve WeaveSweep on musical for 142 whole = keyframes {
  0: 1400 linear,
  12: 2600 smoothstep,
  28: 5200 smoothstep,
  52: 9000 smoothstep,
  68: 7000 linear,
  69: 2600 smoothstep,
  90: 6000 smoothstep,
  98: 11000 smoothstep,
  114: 9000 linear,
  130: 5000 smoothstep,
  142: 2000 smoothstep
};""",
"""curve WeaveSweep on musical for 142 whole = keyframes {
  0: 3200 linear,
  12: 4800 smoothstep,
  28: 6500 smoothstep,
  52: 10000 smoothstep,
  68: 8000 linear,
  69: 3200 smoothstep,
  90: 6500 smoothstep,
  98: 12000 smoothstep,
  114: 10000 linear,
  130: 6000 smoothstep,
  142: 3000 smoothstep
};""")

io.open(P, "w", encoding="utf-8", newline="\n").write(s)
print("patched")
