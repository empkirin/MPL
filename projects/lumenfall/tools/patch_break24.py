"""Extend the Break from 16 to 24 bars of 7/8.

Adds bars 17-20 (a 3+2+2 chorale on Felt) and bars 21-24 (an arpeggio dissolve
into the bridge), extends every break clip, and shifts all later automation by
+7 whole notes (the Break goes from 14 to 21 whole notes).
"""
import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

P = str(ROOT / "lumenfall.mpl")
s = io.open(P, encoding="utf-8").read()

def rep(old, new):
    global s
    if old not in s:
        raise SystemExit("pattern not found:\n" + old[:200])
    s = s.replace(old, new, 1)

# ---- new 7/8 material ----------------------------------------------------
rep("""let BreakPedal2 = notes span 7 whole {
  B1 @ 0 for 2 whole vel 68,
  F#1 @ 2 for 2 whole vel 66,
  G2 @ 4 for 2 whole vel 64,
  C#2 @ 6 for 1 whole vel 68
};""",
"""let BreakPedal2 = notes span 7 whole {
  B1 @ 0 for 2 whole vel 68,
  F#1 @ 2 for 2 whole vel 66,
  G2 @ 4 for 2 whole vel 64,
  C#2 @ 6 for 1 whole vel 68
};
let BreakPedal3 = notes span 7 whole {
  B1 @ 0 for 2 whole vel 70,
  G1 @ 2 for 2 whole vel 66,
  F#1 @ 4 for 2 whole vel 68,
  C#2 @ 6 for 2 whole vel 70
};

// 14 sixteenths = one 7/8 bar.
let R7_16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16
};

// Bars 17-20: the theme C rhythm as a three-voice chorale.
// Bm9 | Gmaj7#11 | Dmaj7#11 | C#7b9, top line F#4-A4-C#5 / D5-B4-G4 /
// A4-C#5-E5 / G#4-E#4-C#5.
let BreakChorale4 = notes span 7/2 whole {
  B2 @ 0 for 3/8 vel 74,      D4 @ 0 for 3/8 vel 70,
  F#4 @ 0 for 3/8 vel 76,
  B2 @ 3/8 for 2/8 vel 70,    F#3 @ 3/8 for 2/8 vel 68,
  A4 @ 3/8 for 2/8 vel 74,
  B2 @ 5/8 for 2/8 vel 70,    F#3 @ 5/8 for 2/8 vel 68,
  C#5 @ 5/8 for 2/8 vel 76,
  G2 @ 7/8 for 3/8 vel 72,    B3 @ 7/8 for 3/8 vel 68,
  D5 @ 7/8 for 3/8 vel 78,
  G2 @ 10/8 for 2/8 vel 70,   D4 @ 10/8 for 2/8 vel 68,
  B4 @ 10/8 for 2/8 vel 74,
  G2 @ 12/8 for 2/8 vel 68,   B3 @ 12/8 for 2/8 vel 66,
  G4 @ 12/8 for 2/8 vel 72,
  D3 @ 14/8 for 3/8 vel 74,   F#4 @ 14/8 for 3/8 vel 70,
  A4 @ 14/8 for 3/8 vel 76,
  D3 @ 17/8 for 2/8 vel 70,   A3 @ 17/8 for 2/8 vel 66,
  C#5 @ 17/8 for 2/8 vel 74,
  D3 @ 19/8 for 2/8 vel 70,   F#4 @ 19/8 for 2/8 vel 68,
  E5 @ 19/8 for 2/8 vel 78,
  C#3 @ 21/8 for 3/8 vel 74,  B3 @ 21/8 for 3/8 vel 68,
  G#4 @ 21/8 for 3/8 vel 76,
  C#3 @ 24/8 for 2/8 vel 70,  G#3 @ 24/8 for 2/8 vel 66,
  E#4 @ 24/8 for 2/8 vel 72,
  C#3 @ 26/8 for 2/8 vel 70,  G#3 @ 26/8 for 2/8 vel 66,
  C#5 @ 26/8 for 2/8 vel 74
};

// Bars 21-23: sixteenth arpeggios dissolve; bar 24 is left to the pedal and
// one high harmonic.
let B7_16Fsm = cycle(R7_16, [F#2, C#3, F#3, A3, C#3, E4, C#4, A3], 56);
let B7_16Gmaj = cycle(R7_16, [G2, D3, G3, B3, D3, F#4, D4, B3], 54);
let B7_8Cs = cycle(R7a, [C#3, G#3, C#4, E#4, G#4, E#4, C#4], 52);
let BreakDissolveWeave3 = sequence(B7_16Fsm, B7_16Gmaj, B7_8Cs);

let BreakDissolveGrand3 = notes span 21/8 whole {
  F#4 @ 0 for 3/8 vel 70,     A4 @ 3/8 for 2/8 vel 68,
  C#5 @ 5/8 for 2/8 vel 72,
  D5 @ 7/8 for 3/8 vel 74,    B4 @ 10/8 for 2/8 vel 68,
  G4 @ 12/8 for 2/8 vel 66,
  G#5 @ 14/8 for 3/8 vel 76,  E#5 @ 17/8 for 2/8 vel 70,
  C#5 @ 19/8 for 2/8 vel 68
};

let BreakHarmEnd = notes span 7 whole {
  F#6 @ 0 for 3/8 vel 28,     A6 @ 7/8 for 2/8 vel 24,
  C#7 @ 14/8 for 3/8 vel 22,  G#6 @ 21/8 for 2/8 vel 26,
  E6 @ 28/8 for 3/8 vel 26,   C#7 @ 35/8 for 2/8 vel 22,
  A6 @ 42/8 for 3/8 vel 24,   C#6 @ 49/8 for 7/8 vel 34
};""")

# ---- section: 24 bars, new clips -----------------------------------------
rep("""section Break(16 bars) meter 7/8 grouping 3+2+2 {
  clip Grand  "Break Theme A" { play sequence(ThemeC1, ThemeC2); velocity = SwellBreak; }
  clip Felt   "Break Theme B" at 8 bars { play sequence(ThemeC1Low, ThemeC2Low); velocity = SwellBreak; }
  clip Deep   "Break Pedal" { play sequence(BreakPedal1, BreakPedal2); velocity = SwellBreak; }
  clip Weave  "Break Weave" at 8 bars { play BreakWeave8; velocity = SwellBreak; }
  clip Prep   "Break Rim" { play repeat(Rim7, 16); velocity = SwellBreak; gate = ShortGate; }
  clip Spark  "Break Harmonics A" { play BreakHarm8; velocity = SwellBreak; }
  clip Spark  "Break Harmonics B" at 8 bars { play BreakHarm8; velocity = SwellBreak; }
}""",
"""section Break(24 bars) meter 7/8 grouping 3+2+2 {
  clip Grand  "Break Theme A" { play sequence(ThemeC1, ThemeC2); velocity = SwellBreak; }
  clip Felt   "Break Theme B" at 8 bars { play sequence(ThemeC1Low, ThemeC2Low); velocity = SwellBreak; }
  clip Felt   "Break Chorale" at 16 bars { play BreakChorale4; velocity = SwellBreak; }
  clip Deep   "Break Pedal" { play sequence(BreakPedal1, BreakPedal2, BreakPedal3); velocity = SwellBreak; }
  clip Weave  "Break Weave" at 8 bars { play BreakWeave8; velocity = SwellBreak; }
  clip Weave  "Break Dissolve Weave" at 20 bars { play BreakDissolveWeave3; velocity = CloseSoft; }
  clip Grand  "Break Dissolve Theme" at 20 bars { play BreakDissolveGrand3; velocity = CloseSoft; }
  clip Prep   "Break Rim" { play repeat(Rim7, 24); velocity = SwellBreak; gate = ShortGate; }
  clip Spark  "Break Harmonics A" { play BreakHarm8; velocity = SwellBreak; }
  clip Spark  "Break Harmonics B" at 8 bars { play BreakHarm8; velocity = SwellBreak; }
  clip Spark  "Break Harmonics C" at 16 bars { play BreakHarmEnd; velocity = SwellBreak; }
}""")

# ---- automation: extent 149, later keys +7 -------------------------------
rep("""curve MasterArc on musical for 142 whole = keyframes {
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
  134: 0.95 linear,
  138: 0.9 linear,
  142: 0.86 linear
};""",
"""curve MasterArc on musical for 149 whole = keyframes {
  0: 0.9 smoothstep,
  12: 0.93 linear,
  28: 0.96 linear,
  44: 0.98 linear,
  52: 1.0 linear,
  68: 0.99 linear,
  69: 0.94 smoothstep,
  79: 0.92 linear,
  89: 0.95 linear,
  97: 0.99 linear,
  105: 1.0 linear,
  121: 0.99 linear,
  137: 1.0 linear,
  141: 0.95 linear,
  145: 0.9 linear,
  149: 0.86 linear
};""")
rep("""curve WeaveSweep on musical for 142 whole = keyframes {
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
};""",
"""curve WeaveSweep on musical for 149 whole = keyframes {
  0: 3200 linear,
  12: 4800 smoothstep,
  28: 6500 smoothstep,
  52: 10000 smoothstep,
  68: 8000 linear,
  69: 3200 smoothstep,
  89: 4000 linear,
  97: 6500 smoothstep,
  105: 12000 smoothstep,
  121: 10000 linear,
  137: 6000 smoothstep,
  149: 3000 smoothstep
};""")
rep("""curve GrandSweep on musical for 142 whole = keyframes {
  0: 4200 linear,
  12: 8000 smoothstep,
  52: 15000 smoothstep,
  68: 15000 linear,
  69: 6000 smoothstep,
  82: 5000 smoothstep,
  90: 9000 smoothstep,
  98: 16000 smoothstep,
  130: 9000 smoothstep,
  142: 4000 smoothstep
};""",
"""curve GrandSweep on musical for 149 whole = keyframes {
  0: 4200 linear,
  12: 8000 smoothstep,
  52: 15000 smoothstep,
  68: 15000 linear,
  69: 6000 smoothstep,
  89: 5000 smoothstep,
  97: 9000 smoothstep,
  105: 16000 smoothstep,
  121: 16000 linear,
  137: 9000 smoothstep,
  149: 4000 smoothstep
};""")
rep("""curve PrepMixArc on musical for 142 whole = keyframes {
  0: 0.15 linear,
  52: 0.42 linear,
  68: 0.3 linear,
  98: 0.55 linear,
  130: 0.45 linear,
  142: 0.2 linear
};""",
"""curve PrepMixArc on musical for 149 whole = keyframes {
  0: 0.15 linear,
  52: 0.42 linear,
  68: 0.3 linear,
  105: 0.55 linear,
  137: 0.45 linear,
  149: 0.2 linear
};""")

io.open(P, "w", encoding="utf-8", newline="\n").write(s)
print("break extended to 24 bars")
