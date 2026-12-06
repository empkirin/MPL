// MPL Studio starter — "Seven Against Four"
// A four-minute math-rock arrangement in 7/8 at 140 BPM.
//
// 160 bars = 4:00 before the render tail. Grouping is 2+2+3. The 3/8 cell is
// deliberately laid across 16 bars in the bridge (37 cells + one eighth-note
// rest), creating a polymetric layer over the 7/8 form.
//
// Arrangement: Intro, A, B, Build, Drop, Break, Bridge, Jazz, Final, Outro —
// ten 16-bar sections. Each section is four 4-bar phrases: riffs, bass and
// drums are sequenced through varied phrase orders, while the lead themes use
// transposition, retrograde, rhythmic diminution and counter-lines instead of
// a single repeated loop. Drums are four designed voices (kick body, kick
// click, snare, hats) plus toms and a noise riser. Piano, string ensemble and a
// supersaw-style HyperSynth provide the jazz texture in the last third.

import "std/harmony.mpl";

project SevenAgainstFour {
  tempo = 140 bpm;
  meter = 7/8;
  key = D minor;
}

// --- designed drum voices -------------------------------------------------
asset KickBodySample = sample("KickBody");
asset KickClickSample = sample("KickClick");
asset SnareSample = sample("SnareDesign");
asset HatSample = sample("HatDesign");
asset TomSample = sample("TomDesign");
asset CrashSample = sample("CrashDrums");

asset SteelGuitar = instrument("SteelGuitar");
asset NylonGuitar = instrument("NylonGuitar");
asset AmbientPad = instrument("WarmPad");
asset LeadSynth = instrument("SquareLead");
asset BassSynth = instrument("SubBass");
asset ConcertPiano = instrument("ConcertPiano");
asset StringEnsemble = instrument("StringEnsemble");
asset HyperSynth = instrument("HyperSynth");

// --- 7/8 engine -----------------------------------------------------------
let R7 = rhythm {
  hit 1/8 accent 3,
  hit 1/8,
  hit 1/8,
  hit 1/8 accent 2,
  hit 1/8,
  hit 1/8,
  rest 1/8
};
let R3 = rhythm {
  hit 1/8 accent 2,
  hit 1/8,
  hit 1/16,
  rest 1/16
};
let RComp = rhythm {
  hit 1/8 accent 3,
  rest 1/8,
  hit 1/8,
  hit 1/8 accent 2,
  rest 1/8,
  hit 1/8,
  rest 1/8
};
let RJazz = rhythm {
  hit 1/8,
  rest 1/8,
  hit 1/8 accent 2,
  rest 1/8,
  hit 1/8,
  hit 1/8,
  rest 1/8
};
let RPad = rhythm {
  hit 7/8
};
let RLeadA = rhythm {
  hit 1/8 accent 3,
  rest 1/8,
  hit 1/8,
  hit 1/4 accent 2,
  rest 1/8,
  hit 1/8
};
let RLeadB = rhythm {
  hit 1/8,
  hit 1/16,
  rest 1/16,
  hit 1/8 accent 2,
  hit 1/4,
  rest 1/8,
  hit 1/8
};

// --- riffs ----------------------------------------------------------------
let RiffA1 = cycle(R7, [D3, F3, A3, C4], 92);
let RiffA2 = cycle(R7, [D3, F3, A3, E4], 94);
let RiffA3 = cycle(R7, [Bb2, D3, F3, A3], 94);
let RiffA4 = cycle(R7, [C3, E3, G3, Bb3], 96);
let RiffA_G = sequence(RiffA1, RiffA2, RiffA3, RiffA4);
let RiffA_R = sequence(RiffA4, RiffA3, RiffA2, RiffA1);
let RiffA_T = sequence(RiffA2, RiffA4, RiffA1, RiffA3);
let RiffA_X = sequence(RiffA3, RiffA1, RiffA4, RiffA2);
let RiffA = sequence(RiffA_G, RiffA_R, RiffA_T, RiffA_X);

let RiffB1 = cycle(R7, [D3, F3, A3, C4], 98);
let RiffB2 = cycle(R7, [F3, A3, C4, E4], 96);
let RiffB3 = cycle(R7, [C3, E3, G3, Bb3], 98);
let RiffB4 = cycle(R7, [G3, B3, D4, F4], 96);
let RiffB_G = sequence(RiffB1, RiffB2, RiffB3, RiffB4);
let RiffB_R = sequence(RiffB4, RiffB3, RiffB2, RiffB1);
let RiffB_T = sequence(RiffB2, RiffB4, RiffB1, RiffB3);
let RiffB_X = sequence(RiffB3, RiffB1, RiffB4, RiffB2);
let RiffB = sequence(RiffB_G, RiffB_R, RiffB_T, RiffB_X);

let RiffC1 = cycle(R7, [Bb2, D3, F3, A3], 96);
let RiffC2 = cycle(R7, [C3, E3, G3, Bb3], 98);
let RiffC3 = cycle(R7, [D3, F3, A3, C4], 100);
let RiffC4 = cycle(R7, [A2, C3, E3, G3], 98);
let RiffC_G = sequence(RiffC1, RiffC2, RiffC3, RiffC4);
let RiffC_R = sequence(RiffC4, RiffC3, RiffC2, RiffC1);
let RiffC_T = sequence(RiffC2, RiffC4, RiffC1, RiffC3);
let RiffC_X = sequence(RiffC3, RiffC1, RiffC4, RiffC2);
let RiffC = sequence(RiffC_G, RiffC_R, RiffC_T, RiffC_X);

let RiffD1 = cycle(R7, [D4, A3, F3, D3], 100);
let RiffD2 = cycle(R7, [F4, C4, A3, F3], 100);
let RiffD3 = cycle(R7, [C4, G3, E3, C3], 102);
let RiffD4 = cycle(R7, [G4, D4, B3, G3], 100);
let RiffD_G = sequence(RiffD1, RiffD2, RiffD3, RiffD4);
let RiffD_R = sequence(RiffD4, RiffD3, RiffD2, RiffD1);
let RiffD_T = sequence(RiffD2, RiffD4, RiffD1, RiffD3);
let RiffD_X = sequence(RiffD3, RiffD1, RiffD4, RiffD2);
let RiffD = sequence(RiffD_G, RiffD_R, RiffD_T, RiffD_X);

let RiffE1 = cycle(R7, [D3, A3, D4, F4], 104);
let RiffE2 = cycle(R7, [Bb2, F3, Bb3, D4], 102);
let RiffE3 = cycle(R7, [C3, G3, C4, E4], 104);
let RiffE4 = cycle(R7, [A2, E3, A3, C4], 102);
let RiffE_G = sequence(RiffE1, RiffE2, RiffE3, RiffE4);
let RiffE_R = sequence(RiffE4, RiffE3, RiffE2, RiffE1);
let RiffE_T = sequence(RiffE2, RiffE4, RiffE1, RiffE3);
let RiffE_X = sequence(RiffE3, RiffE1, RiffE4, RiffE2);
let RiffE = sequence(RiffE_G, RiffE_R, RiffE_T, RiffE_X);

// --- bass -----------------------------------------------------------------
let DmBass = cycle(R7, [D2], 102);
let FBass = cycle(R7, [F2], 104);
let CBass = cycle(R7, [C2], 102);
let GBass = cycle(R7, [G2], 104);
let BbBass = cycle(R7, [Bb1], 102);
let BassA_G = sequence(DmBass);
let BassA_R = sequence(GBass, CBass, FBass, DmBass);
let BassA_T = sequence(FBass, GBass, DmBass, CBass);
let BassA_X = sequence(CBass, DmBass, GBass, FBass);
let BassA = sequence(BassA_G, BassA_R, BassA_T, BassA_X);
let BassB_G = sequence(DmBass);
let BassB_R = sequence(CBass, FBass, BbBass, DmBass);
let BassB_T = sequence(BbBass, CBass, DmBass, FBass);
let BassB_X = sequence(FBass, DmBass, CBass, BbBass);
let BassB = sequence(BassB_G, BassB_R, BassB_T, BassB_X);
let BassC_G = sequence(BbBass);
let BassC_R = sequence(DmBass, DmBass, CBass, BbBass);
let BassC_T = sequence(CBass, DmBass, BbBass, DmBass);
let BassC_X = sequence(DmBass, BbBass, DmBass, CBass);
let BassC = sequence(BassC_G, BassC_R, BassC_T, BassC_X);
let BassD_G = sequence(DmBass);
let BassD_R = sequence(GBass, FBass, DmBass, DmBass);
let BassD_T = sequence(DmBass, GBass, DmBass, FBass);
let BassD_X = sequence(FBass, DmBass, GBass, DmBass);
let BassD = sequence(BassD_G, BassD_R, BassD_T, BassD_X);
let BassE_G = sequence(DmBass);
let BassE_R = sequence(FBass, CBass, BbBass, DmBass);
let BassE_T = sequence(BbBass, FBass, DmBass, CBass);
let BassE_X = sequence(CBass, DmBass, FBass, BbBass);
let BassE = sequence(BassE_G, BassE_R, BassE_T, BassE_X);

// --- lead themes ----------------------------------------------------------
let ThemeA1 = sequence(
  cycle(R7, [D5, F5, A5, C6], 88),
  cycle(R7, [D5, F5, A5, E6], 90),
  cycle(R7, [Bb4, D5, F5, A5], 88),
  cycle(R7, [C5, E5, G5, Bb5], 90)
);
let ThemeA2 = diatonicTranspose(ThemeA1, 1);
let ThemeA3 = sequence(
  cycle(RLeadA, [D5, F5, A5, C6], 88),
  cycle(RLeadA, [D5, F5, A5, E6], 90),
  cycle(RLeadA, [Bb4, D5, F5, A5], 88),
  cycle(RLeadA, [C5, E5, G5, Bb5], 90)
);
let ThemeA4 = reverse(ThemeA1);
let ThemeA = sequence(ThemeA1, ThemeA2, ThemeA3, ThemeA4);
let ThemeA8 = sequence(ThemeA1, ThemeA2);

let ThemeB1 = sequence(
  cycle(R7, [A5, C6, E6, D6], 96),
  cycle(R7, [F5, A5, C6, E6], 94),
  cycle(R7, [G5, B5, D6, F6], 98),
  cycle(R7, [E5, G5, B5, D6], 96)
);
let ThemeB2 = reverse(ThemeB1);
let ThemeB3 = sequence(
  cycle(RLeadA, [A5, C6, E6, D6], 96),
  cycle(RLeadA, [F5, A5, C6, E6], 94),
  cycle(RLeadA, [G5, B5, D6, F6], 98),
  cycle(RLeadA, [E5, G5, B5, D6], 96)
);
let ThemeB4 = syncopate(ThemeB1, 1/8);
let ThemeB = sequence(ThemeB1, ThemeB2, ThemeB3, ThemeB4);
let ThemeHigh = transpose(ThemeB, 12 st);

let ThemeC1 = sequence(
  cycle(RLeadA, [A5, C6, E6, G6], 92),
  cycle(RLeadB, [D6, C6, A5, F5], 90),
  cycle(RLeadA, [E5, G5, B5, D6], 94),
  cycle(RLeadB, [F5, A5, C6, E6], 90)
);
let ThemeC2 = reverse(ThemeC1);
let ThemeC3 = diatonicTranspose(ThemeC1, 1);
let ThemeC4 = reverse(diatonicTranspose(ThemeC1, 1));
let ThemeC = sequence(ThemeC1, ThemeC2, ThemeC3, ThemeC4);

let CounterLine1 = sequence(
  cycle(RLeadA, [A4, C5, E5, G5], 64),
  cycle(RLeadA, [F4, A4, C5, E5], 62),
  cycle(RLeadB, [G4, B4, D5, F5], 64),
  cycle(RLeadB, [E4, G4, B4, D5], 62)
);
let CounterTheme = sequence(
  CounterLine1,
  reverse(CounterLine1),
  diatonicTranspose(CounterLine1, 1),
  reverse(diatonicTranspose(CounterLine1, 1))
);

let CounterCell = cycle(R3, [D5, F5, A5], 84);
// 37 × 3/8 + 1/8 = 112/8 = 16 bars of 7/8.
let CounterBridge = sequence(repeat(CounterCell, 37), rest(1/8));

// --- jazz harmony section -------------------------------------------------
// Dm9 | G13 | Cmaj9 | A7#9 | Bbmaj7 | E7b9 | Am11 | Dm9
let JazzPiano = repeat(sequence(
  cycle(RComp, chordNotes("Dm9", D3, D5, 4, 0), 80),
  cycle(RComp, chordNotes("G13", D3, D5, 4, 1), 82),
  cycle(RComp, chordNotes("Cmaj9", C3, C5, 4, 0), 78),
  cycle(RComp, chordNotes("A7#9", A2, A4, 4, 0), 84),
  cycle(RComp, chordNotes("Bbmaj7", Bb2, Bb4, 4, 1), 78),
  cycle(RComp, chordNotes("E7b9", E3, E5, 4, 0), 84),
  cycle(RComp, chordNotes("Am11", A2, A4, 4, 0), 78),
  cycle(RComp, chordNotes("Dm9", D3, D5, 4, 1), 82)
), 2);

let JazzStrings = repeat(sequence(
  cycle(RPad, chordNotes("Dm9", D4, D6, 3, 0), 52),
  cycle(RPad, chordNotes("G13", D4, D6, 3, 1), 54),
  cycle(RPad, chordNotes("Cmaj9", C4, C6, 3, 0), 50),
  cycle(RPad, chordNotes("A7#9", A3, A5, 3, 0), 54),
  cycle(RPad, chordNotes("Bbmaj7", Bb3, Bb5, 3, 1), 50),
  cycle(RPad, chordNotes("E7b9", E4, E6, 3, 0), 54),
  cycle(RPad, chordNotes("Am11", A3, A5, 3, 0), 50),
  cycle(RPad, chordNotes("Dm9", D4, D6, 3, 1), 52)
), 2);

let JazzBass = repeat(sequence(
  cycle(RJazz, [D2, F2, A2, C3], 92),
  cycle(RJazz, [G2, B2, D3, F3], 94),
  cycle(RJazz, [C2, E2, G2, B2], 92),
  cycle(RJazz, [A2, C#3, E3, G3], 96),
  cycle(RJazz, [Bb1, D2, F2, A2], 92),
  cycle(RJazz, [E2, G#2, B2, D3], 96),
  cycle(RJazz, [A2, C3, E3, G3], 92),
  cycle(RJazz, [D2, F2, A2, C3], 94)
), 2);

let JazzLeadA = sequence(
  cycle(RJazz, [D5, F5, A5, C6], 88),
  cycle(RJazz, [G5, B5, D6, F6], 90),
  cycle(RJazz, [C5, E5, G5, B5], 88),
  cycle(RJazz, [A5, C#6, E6, G6], 92),
  cycle(RJazz, [Bb4, D5, F5, A5], 88),
  cycle(RJazz, [E5, G#5, B5, D6], 92),
  cycle(RJazz, [A4, C5, E5, G5], 86),
  cycle(RJazz, [D5, F5, A5, C6], 90)
);
let JazzLeadB = diatonicTranspose(JazzLeadA, 1);
let JazzLead = sequence(JazzLeadA, JazzLeadB);

// String beds for the non-jazz sections.
let StringDm = cycle(RPad, chordNotes("Dm9", D4, D6, 3, 0), 50);
let StringBb = cycle(RPad, chordNotes("Bbmaj7", Bb3, Bb5, 3, 1), 50);
let StringF = cycle(RPad, chordNotes("Fmaj7", F3, F5, 3, 0), 50);
let StringC = cycle(RPad, chordNotes("Cmaj7", C4, C6, 3, 1), 52);
let StringIntro = repeat(sequence(StringDm, StringBb, StringF, StringC), 4);
let StringLift = repeat(sequence(StringBb, StringC, StringDm, StringF), 4);
let StringDrop = repeat(sequence(StringDm, StringBb, StringC, StringDm), 4);

let PianoOutro = repeat(sequence(
  cycle(RPad, chordNotes("Dm9", D3, D5, 4, 0), 54),
  cycle(RPad, chordNotes("Bbmaj7", Bb2, Bb4, 4, 1), 52),
  cycle(RPad, chordNotes("Gm7", G2, G4, 4, 0), 50),
  cycle(RPad, chordNotes("Dm9", D3, D5, 4, 1), 54)
), 4);

// --- clean arpeggio / pad -------------------------------------------------
let CleanDm = cycle(R7, [D4, A4, F4, D4], 62);
let CleanBb = cycle(R7, [Bb3, F4, D4, Bb3], 62);
let CleanF = cycle(R7, [F3, C4, A3, F3], 62);
let CleanC = cycle(R7, [C4, G4, E4, C4], 64);
let CleanArp = repeat(sequence(CleanDm, CleanBb, CleanF, CleanC), 4);

let PadD = melody { D3: 1 bars };
let PadBb = melody { Bb2: 1 bars };
let PadF = melody { F2: 1 bars };
let PadC = melody { C3: 1 bars };
let IntroPad = repeat(sequence(PadD, PadD, PadBb, PadC), 4);
let BreakPad = repeat(sequence(PadD, PadBb, PadF, PadC), 4);

// --- designed drum patterns ----------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 118,
  C2 @ 1/4 for 1/16 vel 106,
  C2 @ 1/2 for 1/16 vel 112,
  C2 @ 3/4 for 1/16 vel 108
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 120,
  C2 @ 3/8 for 1/16 vel 96,
  C2 @ 1/2 for 1/16 vel 112,
  C2 @ 13/16 for 1/16 vel 90
};
let KickHalf = notes span 1 bars {
  C2 @ 0 for 1/16 vel 116,
  C2 @ 1/2 for 1/16 vel 104
};
let KickBuild = notes span 1 bars {
  C2 @ 0 for 1/16 vel 116,
  C2 @ 1/8 for 1/16 vel 82,
  C2 @ 1/4 for 1/16 vel 108,
  C2 @ 3/8 for 1/16 vel 86,
  C2 @ 1/2 for 1/16 vel 114,
  C2 @ 5/8 for 1/16 vel 84,
  C2 @ 3/4 for 1/16 vel 110,
  C2 @ 13/16 for 1/16 vel 90
};
let KickFill = notes span 1 bars {
  C2 @ 0 for 1/16 vel 118,
  C2 @ 1/4 for 1/16 vel 106,
  C2 @ 1/2 for 1/16 vel 112,
  C2 @ 5/8 for 1/16 vel 92,
  C2 @ 3/4 for 1/16 vel 116,
  C2 @ 13/16 for 1/16 vel 96
};

let SnareA = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 102,
  D2 @ 5/8 for 1/16 vel 92,
  D2 @ 13/16 for 1/32 vel 52
};
let SnareB = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 108,
  D2 @ 1/2 for 1/16 vel 76,
  D2 @ 5/8 for 1/16 vel 100,
  D2 @ 13/16 for 1/32 vel 58
};
let SnareHalf = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 96
};

let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 42,
  F#5 @ 1/8 for 1/16 vel 34,
  F#5 @ 1/4 for 1/16 vel 40,
  F#5 @ 3/8 for 1/16 vel 32,
  F#5 @ 1/2 for 1/16 vel 42,
  F#5 @ 5/8 for 1/16 vel 34,
  F#5 @ 3/4 for 1/16 vel 40,
  F#5 @ 13/16 for 1/16 vel 32
};
let HatB = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 44,
  F#5 @ 1/16 for 1/16 vel 28,
  F#5 @ 1/8 for 1/16 vel 38,
  F#5 @ 3/16 for 1/16 vel 26,
  F#5 @ 1/4 for 1/16 vel 42,
  F#5 @ 5/16 for 1/16 vel 28,
  F#5 @ 3/8 for 1/16 vel 36,
  F#5 @ 7/16 for 1/16 vel 24,
  F#5 @ 1/2 for 1/16 vel 44,
  F#5 @ 9/16 for 1/16 vel 28,
  F#5 @ 5/8 for 1/16 vel 38,
  F#5 @ 11/16 for 1/16 vel 26,
  F#5 @ 3/4 for 1/16 vel 42,
  F#5 @ 13/16 for 1/16 vel 36
};
let JazzKick = notes span 1 bars {
  C2 @ 0 for 1/16 vel 98,
  C2 @ 3/8 for 1/16 vel 74,
  C2 @ 5/8 for 1/16 vel 90
};
let JazzSnare = notes span 1 bars {
  D2 @ 1/4 for 1/32 vel 54,
  D2 @ 5/8 for 1/32 vel 62,
  D2 @ 13/16 for 1/32 vel 44
};
let JazzHat = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 36,
  F#5 @ 1/8 for 1/16 vel 24,
  F#5 @ 1/4 for 1/16 vel 32,
  F#5 @ 3/8 for 1/16 vel 22,
  F#5 @ 1/2 for 1/16 vel 38,
  F#5 @ 5/8 for 1/16 vel 24,
  F#5 @ 3/4 for 1/16 vel 30,
  F#5 @ 13/16 for 1/16 vel 20
};
let JazzKick16 = repeat(JazzKick, 16);
let JazzSnare16 = repeat(JazzSnare, 16);
let JazzHat16 = repeat(JazzHat, 16);

let TomFill = notes span 1 bars {
  A1 @ 1/2 for 1/8 vel 82,
  A1 @ 5/8 for 1/8 vel 90,
  G1 @ 3/4 for 1/8 vel 112
};
let CrashHit = notes span 2 bars {
  C6 @ 0 for 1/2 vel 72
};
let RiserCell = notes span 1 bars {
  C6 @ 0 for 1/16 vel 30,
  C6 @ 1/4 for 1/16 vel 34,
  C6 @ 1/2 for 1/16 vel 38,
  C6 @ 3/4 for 1/16 vel 42
};
let Riser = repeat(RiserCell, 16);

let KickPhraseA1 = sequence(repeat(KickA, 3), KickFill);
let KickPhraseA2 = sequence(KickB, KickA, KickBuild, KickFill);
let KickPhraseA3 = sequence(KickA, KickBuild, KickB, KickFill);
let KickPhraseA4 = sequence(KickBuild, KickB, KickA, KickFill);
let KickA16 = sequence(KickPhraseA1, KickPhraseA2, KickPhraseA3, KickPhraseA4);

let KickPhraseB1 = sequence(repeat(KickB, 3), KickFill);
let KickPhraseB2 = sequence(KickBuild, KickB, KickA, KickFill);
let KickPhraseB3 = sequence(KickB, KickA, KickBuild, KickFill);
let KickPhraseB4 = sequence(KickA, KickBuild, KickB, KickFill);
let KickB16 = sequence(KickPhraseB1, KickPhraseB2, KickPhraseB3, KickPhraseB4);
let KickHalf16 = repeat(KickHalf, 16);

let KickPhraseC1 = sequence(KickA, KickB, KickBuild, KickFill);
let KickPhraseC2 = sequence(KickB, KickBuild, KickA, KickFill);
let KickPhraseC3 = sequence(KickBuild, KickA, KickB, KickFill);
let KickPhraseC4 = sequence(KickA, KickB, KickBuild, KickFill);
let KickBuild16 = sequence(KickPhraseC1, KickPhraseC2, KickPhraseC3, KickPhraseC4);
let KickFull16 = sequence(KickPhraseB2, KickPhraseA2, KickPhraseC2, KickPhraseB4);

let SnarePhraseA1 = sequence(repeat(SnareA, 3), SnareB);
let SnarePhraseA2 = sequence(SnareB, SnareA, SnareB, SnareA);
let SnareA16 = sequence(SnarePhraseA1, SnarePhraseA2, SnarePhraseA1, SnarePhraseA2);
let SnareB16 = sequence(SnarePhraseA2, SnarePhraseA1, SnarePhraseA2, SnarePhraseA1);
let SnareHalf16 = repeat(SnareHalf, 16);
let HatA16 = repeat(HatA, 16);
let HatB16 = repeat(HatB, 16);

// --- processors -----------------------------------------------------------
processor KickEq = biquad {
  mode = lowshelf;
  frequency = 68 Hz;
  q = 0.75;
  gain = 5 dB;
};
processor KickComp = compressor {
  threshold = -17 dB;
  ratio = 5;
  attack = 2 ms;
  release = 75 ms;
  makeup = 3 dB;
};
processor ClickHp = biquad {
  mode = highpass;
  frequency = 2600 Hz;
  q = 0.7;
};
processor SnareHp = biquad {
  mode = highpass;
  frequency = 800 Hz;
  q = 0.8;
};
processor HatHp = biquad {
  mode = highpass;
  frequency = 6500 Hz;
  q = 0.8;
};
processor TomEq = biquad {
  mode = peaking;
  frequency = 140 Hz;
  q = 0.9;
  gain = 3 dB;
};
processor GuitarFilter = biquad {
  mode = lowpass;
  frequency = 6500 Hz;
  q = 0.9;
};
processor GuitarBody = biquad {
  mode = peaking;
  frequency = 190 Hz;
  q = 1.1;
  gain = 3 dB;
};
processor GuitarComp = compressor {
  threshold = -20 dB;
  ratio = 3;
  attack = 5 ms;
  release = 90 ms;
  makeup = 2 dB;
};
processor LeadFilter = biquad {
  mode = lowpass;
  frequency = 9000 Hz;
  q = 0.8;
};
processor PianoEq = biquad {
  mode = peaking;
  frequency = 2400 Hz;
  q = 0.8;
  gain = 1.5 dB;
};
processor StringShelf = biquad {
  mode = highshelf;
  frequency = 6000 Hz;
  q = 0.7;
  gain = -3 dB;
};
processor SynthFilter = biquad {
  mode = lowpass;
  frequency = 7000 Hz;
  q = 1.1;
};
processor BassComp = compressor {
  threshold = -18 dB;
  ratio = 4;
  attack = 10 ms;
  release = 110 ms;
  makeup = 2 dB;
};
processor LeadDelay = delay {
  time = 214 ms;
  feedback = 0.28;
  mix = 0.18;
};
processor Hall = reverb {
  room = 0.7;
  damping = 0.4;
  mix = 0.3;
};
processor MasterComp = compressor {
  threshold = -14 dB;
  ratio = 2.5;
  attack = 20 ms;
  release = 240 ms;
  makeup = 1 dB;
};
processor MasterLimit = limiter {
  ceiling = -1 dB;
  attack = 5 ms;
  release = 100 ms;
};

bus Echo {
  insert LeadDelay;
  gain = -9 dB;
}
bus Room {
  insert Hall;
  gain = -12 dB;
}

// --- tracks ---------------------------------------------------------------
track GuitarMain {
  asset = SteelGuitar;
  role = melodic;
  gain = -2 dB;
  pan = -0.18;
  insert GuitarFilter;
  insert GuitarBody;
  insert GuitarComp;
}
track GuitarClean {
  asset = NylonGuitar;
  role = melodic;
  gain = -5 dB;
  pan = 0.16;
  send 0.22 to Room;
}
track Pad {
  asset = AmbientPad;
  role = harmony;
  gain = -17 dB;
  pan = 0.3;
  send 0.3 to Room;
}
track Lead {
  asset = LeadSynth;
  role = melodic;
  gain = -6 dB;
  pan = 0.2;
  insert LeadFilter;
  send 0.18 to Echo;
  send 0.1 to Room;
}
track Piano {
  asset = ConcertPiano;
  role = melodic;
  gain = -6 dB;
  pan = -0.12;
  insert PianoEq;
  send 0.24 to Room;
}
track Strings {
  asset = StringEnsemble;
  role = harmony;
  gain = -16 dB;
  pan = 0.28;
  insert StringShelf;
  send 0.34 to Room;
}
track Synth {
  asset = HyperSynth;
  role = melodic;
  gain = -8 dB;
  pan = 0.08;
  insert SynthFilter;
  send 0.2 to Echo;
  send 0.12 to Room;
}
track KickBody {
  asset = KickBodySample;
  role = percussion;
  gain = -2 dB;
  insert KickEq;
  insert KickComp;
}
track KickClick {
  asset = KickClickSample;
  role = percussion;
  gain = -10 dB;
  insert ClickHp;
}
track Bass {
  asset = BassSynth;
  role = bass;
  gain = -4 dB;
  insert BassComp;
  sidechain BassComp from KickBody;
}
track Snare {
  asset = SnareSample;
  role = percussion;
  gain = -5 dB;
  insert SnareHp;
  send 0.16 to Room;
}
track Hats {
  asset = HatSample;
  role = percussion;
  gain = -12 dB;
  pan = 0.22;
  insert HatHp;
}
track Toms {
  asset = TomSample;
  role = percussion;
  gain = -7 dB;
  pan = -0.25;
  insert TomEq;
}
track RiserFX {
  asset = CrashSample;
  role = texture;
  gain = -18 dB;
  pan = -0.2;
}
track Crash {
  asset = CrashSample;
  role = percussion;
  gain = -14 dB;
  pan = 0.1;
}

master {
  insert MasterComp;
  insert MasterLimit;
  gain = -0.5 dB;
}

// --- macro arcs -----------------------------------------------------------
curve MasterArc on musical for 160 bars = keyframes {
  0: 0.48 linear,
  14: 0.7 linear,
  28: 0.82 linear,
  42: 0.76 linear,
  56: 0.94 linear,
  70: 0.7 linear,
  84: 0.86 linear,
  98: 1.0 linear,
  112: 0.82 linear,
  126: 0.9 linear,
  140: 0.0 smoothstep
};
curve GuitarSweep on musical for 160 bars = keyframes {
  0: 1100 linear,
  14: 2800 linear,
  28: 6200 linear,
  42: 1500 linear,
  56: 7000 linear,
  70: 1800 linear,
  84: 3600 linear,
  98: 8500 linear,
  112: 2600 linear,
  126: 5200 linear,
  140: 900 linear
};
curve LeadSweep on musical for 160 bars = keyframes {
  0: 1800 linear,
  14: 6200 linear,
  28: 9000 linear,
  42: 2600 linear,
  56: 10000 linear,
  70: 3000 linear,
  84: 6800 linear,
  98: 10000 linear,
  112: 4200 linear,
  126: 8000 linear,
  140: 1200 linear
};
curve RoomSize on musical for 160 bars = keyframes {
  0: 0.3 linear,
  14: 0.42 linear,
  28: 0.35 linear,
  42: 0.5 linear,
  56: 0.28 linear,
  70: 0.55 smoothstep,
  98: 0.32 linear,
  126: 0.5 linear,
  140: 0.72 smoothstep
};

// --- 10 × 16 bars = 160 bars ---------------------------------------------
section Intro(16 bars) {
  clip GuitarClean "Clean arp" { play CleanArp; }
  clip Strings "Intro strings" { play StringIntro; }
  clip Pad "Intro pad" { play IntroPad; }
  clip Bass "Intro bass" at 8 bars { play repeat(DmBass, 8); }
  clip Lead "Intro motif" at 8 bars { play ThemeA8; }
}

section A(16 bars) {
  clip GuitarMain "Riff A" { play RiffA; }
  clip Bass "Bass A" { play BassA; }
  clip KickBody "Kick A" { play KickA16; }
  clip KickClick "Click A" { play transpose(KickA16, 24 st); }
  clip Snare "Snare A" { play SnareA16; }
  clip Hats "Hats A" { play HatA16; }
}

section B(16 bars) {
  clip GuitarMain "Riff B" { play RiffB; }
  clip Strings "B strings" { play StringLift; }
  clip Bass "Bass B" { play BassB; }
  clip KickBody "Kick B" { play KickB16; }
  clip KickClick "Click B" { play transpose(KickB16, 24 st); }
  clip Snare "Snare B" { play SnareB16; }
  clip Hats "Hats B" { play HatB16; }
  clip Lead "Theme A" { play ThemeA; }
}

section Build(16 bars) {
  clip GuitarMain "Riff C" { play RiffC; }
  clip Piano "Build piano" { play JazzPiano; }
  clip Strings "Build strings" { play StringLift; }
  clip Bass "Bass C" { play BassC; }
  clip KickBody "Kick build" { play KickBuild16; }
  clip KickClick "Click build" { play transpose(KickBuild16, 24 st); }
  clip Snare "Snare build" { play SnareB16; }
  clip Hats "Hats build" { play HatB16; }
  clip Toms "Build toms" at 12 bars { play repeat(TomFill, 4); }
  clip RiserFX "Build riser" { play Riser; }
}

section Drop(16 bars) {
  clip GuitarMain "Riff D" { play RiffD; }
  clip Strings "Drop strings" { play StringDrop; }
  clip Synth "Drop synth" { play ThemeB; }
  clip Bass "Bass D" { play BassD; }
  clip KickBody "Kick drop" { play KickFull16; }
  clip KickClick "Click drop" { play transpose(KickFull16, 24 st); }
  clip Snare "Snare drop" { play SnareB16; }
  clip Hats "Hats drop" { play HatB16; }
  clip Lead "Drop theme" { play ThemeB; }
  clip Crash "Drop crash" at 0 bars { play CrashHit; }
}

section Break(16 bars) {
  clip GuitarClean "Break arp" { play CleanArp; }
  clip Piano "Break piano" { play JazzPiano; }
  clip Strings "Break strings" { play StringIntro; }
  clip Pad "Break pad" { play BreakPad; }
  clip Bass "Break bass" { play repeat(DmBass, 16); }
  clip Lead "Break counter" { play CounterBridge; }
}

section Bridge(16 bars) {
  clip GuitarMain "Riff E" { play RiffE; }
  clip Strings "Bridge strings" { play StringLift; }
  clip Synth "Bridge theme" { play ThemeC; }
  clip Bass "Bass E" { play BassE; }
  clip KickBody "Kick bridge" { play KickB16; }
  clip KickClick "Click bridge" { play transpose(KickB16, 24 st); }
  clip Snare "Snare bridge" { play SnareA16; }
  clip Hats "Hats bridge" { play HatA16; }
  clip Lead "3/8 counter" { play CounterBridge; }
  clip RiserFX "Bridge riser" { play Riser; }
}

section Jazz(16 bars) {
  clip Piano "Jazz comp" { play JazzPiano; }
  clip Strings "Jazz strings" { play JazzStrings; }
  clip Synth "Jazz lead" { play JazzLead; }
  clip Bass "Jazz bass" { play JazzBass; }
  clip KickBody "Jazz kick" { play JazzKick16; }
  clip KickClick "Jazz click" { play transpose(JazzKick16, 24 st); }
  clip Snare "Jazz snare" { play JazzSnare16; }
  clip Hats "Jazz hats" { play JazzHat16; }
}

section Final(16 bars) {
  clip GuitarMain "Riff A final" { play RiffA; }
  clip Piano "Final piano" { play JazzPiano; }
  clip Piano "Final counter" { play CounterTheme; }
  clip Strings "Final strings" { play StringDrop; }
  clip Synth "Final synth" { play ThemeHigh; }
  clip Bass "Bass A final" { play BassA; }
  clip KickBody "Kick final" { play KickFull16; }
  clip KickClick "Click final" { play transpose(KickFull16, 24 st); }
  clip Snare "Snare final" { play SnareB16; }
  clip Hats "Hats final" { play HatB16; }
  clip Toms "Final toms" at 12 bars { play repeat(TomFill, 4); }
  clip Lead "Final theme" { play ThemeHigh; }
  clip Crash "Final crash" at 0 bars { play CrashHit; }
}

section Outro(16 bars) {
  clip GuitarClean "Last clean" { play CleanArp; }
  clip Piano "Last piano" { play PianoOutro; }
  clip Strings "Last strings" { play StringIntro; }
  clip Pad "Last pad" { play IntroPad; }
  clip Bass "Last bass" at 0 bars { play repeat(DmBass, 8); }
  clip Lead "Last motif" at 8 bars { play ThemeA8; }
}

arrangement {
  play Intro;
  play A;
  play B;
  play Build;
  play Drop;
  play Break;
  play Bridge;
  play Jazz;
  play Final;
  play Outro;
}

automation GuitarMain.GuitarFilter.frequency = GuitarSweep;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Synth.SynthFilter.frequency = LeadSweep;
automation master.volume = MasterArc;
automation Room.Hall.mix = RoomSize;

export midi("seven-against-four.mid");
export wav("seven-against-four.wav");
