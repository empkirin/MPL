// Pupa Rework — a 176-bar, 202 BPM artcore piece, piano-forward.
// PUPA-inspired: tempo and key plan from the supplied reference events, original motif.
// Build: build\Release\mplc.exe build playbook\works\pupa-rework\piece.mpl -o out\pupa-rework

import "std/harmony.mpl";

project PupaRework {
  tempo = 202 bpm;
  meter = 4/4;
  key = G# minor;
}

asset PianoLeadAsset = instrument("ConcertPiano");
asset PianoArpAsset = instrument("FeltPiano");
asset PianoChordAsset = instrument("ConcertPiano");
asset PianoLowAsset = instrument("ConcertPiano");
asset PianoCounterAsset = instrument("FeltPiano");
asset StringAsset = instrument("StringPadSlow");
asset BassAsset = instrument("VitalRift");
asset KickAsset = sample("KickBody");
asset SnareAsset = sample("SnareDesign");
asset HatAsset = sample("HatDesign");
asset ClapAsset = sample("ClapDesign");
asset RideAsset = sample("RideCymbal");
asset CrashAsset = sample("CrashCymbal");

// ---------------------------------------------------------------------------
// Motif and key transpositions
// ---------------------------------------------------------------------------

let M = notes span 2 whole {
  G#4 @ 0 for 1/8 vel 100,
  D#5 @ 1/8 for 1/8 vel 102,
  C#5 @ 1/4 for 1/16 vel 94,
  B4 @ 5/16 for 1/16 vel 90,
  A#4 @ 3/8 for 1/4 vel 96,
  G#4 @ 5/8 for 1/4 vel 88,
  F#4 @ 1 for 1/4 vel 92,
  G#4 @ 5/4 for 1/8 vel 96,
  A#4 @ 11/8 for 1/8 vel 98,
  B4 @ 3/2 for 1/2 vel 104
};

let M_f = transpose(M, -3 st);
let M_cs = transpose(M, 5 st);
let M_a = transpose(M, 1 st);

let M_rev = reverse(M);
let M_oct = transpose(M, 12 st);
let M_aug = stretch(M, 2);
let M_dim = stretch(M, 1/2);

let M_f_rev = reverse(M_f);
let M_f_oct = transpose(M_f, 12 st);
let M_f_aug = stretch(M_f, 2);

let M_cs_rev = reverse(M_cs);
let M_cs_oct = transpose(M_cs, 12 st);
let M_cs_aug = stretch(M_cs, 2);
let M_cs_dim = stretch(M_cs, 1/2);

let M_a_rev = reverse(M_a);
let M_a_oct = transpose(M_a, 12 st);
let M_a_aug = stretch(M_a, 2);

// 8-bar lead phrases.
let PhraseA = sequence(M, M_rev, M_oct, M);
let PhraseB = sequence(M, M_oct, M_rev, M);
let PhraseC = sequence(M_rev, M, M_oct, M_rev);
let PhraseD = sequence(M_oct, M, M_oct, M_rev);

let PhraseF1 = sequence(M_f, M_f_rev, M_f_oct, M_f);
let PhraseF2 = sequence(M_f, M_f, M_f_rev, M_f_oct);

let PhraseCs1 = sequence(M_cs, M_cs_rev, M_cs_oct, M_cs);
let PhraseCs2 = sequence(M_cs_rev, M_cs, M_cs_oct, M_cs);

let PhraseA1 = sequence(M_a, M_a_rev, M_a_oct, M_a);
let PhraseA2 = sequence(M_a, M_a_oct, M_a_rev, M_a);
let PhraseA3 = sequence(M_a_rev, M_a, M_a_oct, M_a_rev);
let PhraseA4 = sequence(M_a_oct, M_a, M_a_oct, M_a_rev);

// 20 bars of outro lead; the final four bars are a separate sustained note.
let OutroRecall = sequence(M_a, M_a_rev, M_a, M_a);
let OutroAug = repeat(M_a_aug, 2);
let OutroLead = sequence(OutroRecall, OutroAug, M_a, M_a_rev);

// Long-note counterlines for the two drops.
let CounterG = notes span 8 whole {
  G#3 @ 0 for 2 whole vel 64,
  B3 @ 2 for 2 whole vel 66,
  D#4 @ 4 for 2 whole vel 68,
  F#4 @ 6 for 2 whole vel 70
};

let CounterA = notes span 8 whole {
  A3 @ 0 for 2 whole vel 66,
  C4 @ 2 for 2 whole vel 68,
  E4 @ 4 for 2 whole vel 70,
  G4 @ 6 for 2 whole vel 72
};

// ---------------------------------------------------------------------------
// Harmony cycles, one chord per bar, eight bars each.
// ---------------------------------------------------------------------------

let H_G = harmony span 8 whole {
  "G#m9"  @ 0 whole for 1 whole,
  "D#m9"  @ 1 whole for 1 whole,
  "E6"    @ 2 whole for 1 whole,
  "F#"    @ 3 whole for 1 whole,
  "C#m9"  @ 4 whole for 1 whole,
  "D#7b9" @ 5 whole for 1 whole,
  "G#m9"  @ 6 whole for 1 whole,
  "D#7b9" @ 7 whole for 1 whole
};

let H_F = harmony span 8 whole {
  "Fm9"    @ 0 whole for 1 whole,
  "Dbmaj9" @ 1 whole for 1 whole,
  "Bbm9"   @ 2 whole for 1 whole,
  "C7b9"   @ 3 whole for 1 whole,
  "Fm9"    @ 4 whole for 1 whole,
  "Dbmaj9" @ 5 whole for 1 whole,
  "Bbm9"   @ 6 whole for 1 whole,
  "C7b9"   @ 7 whole for 1 whole
};

let H_Cs = harmony span 8 whole {
  "C#m9"  @ 0 whole for 1 whole,
  "G#m9"  @ 1 whole for 1 whole,
  "A6"    @ 2 whole for 1 whole,
  "B"     @ 3 whole for 1 whole,
  "F#m9"  @ 4 whole for 1 whole,
  "G#7b9" @ 5 whole for 1 whole,
  "C#m9"  @ 6 whole for 1 whole,
  "G#7b9" @ 7 whole for 1 whole
};

let H_A = harmony span 8 whole {
  "Am9"   @ 0 whole for 1 whole,
  "Em9"   @ 1 whole for 1 whole,
  "Fmaj9" @ 2 whole for 1 whole,
  "G"     @ 3 whole for 1 whole,
  "Dm9"   @ 4 whole for 1 whole,
  "E7b9"  @ 5 whole for 1 whole,
  "Am9"   @ 6 whole for 1 whole,
  "E7b9"  @ 7 whole for 1 whole
};

// ---------------------------------------------------------------------------
// Rhythm cells
// ---------------------------------------------------------------------------

let Arp8 = rhythm {
  hit 1/8 accent 2, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8 accent 2, hit 1/8, hit 1/8, hit 1/8
};

let Arp16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16
};

let ArpSlow = rhythm {
  hit 1/4 accent 2, hit 1/4, hit 1/4, hit 1/4
};

let PadTwo = rhythm { hit 1 whole, hit 1 whole };
let PadFour = rhythm { hit 1 whole, hit 1 whole, hit 1 whole, hit 1 whole };
let Stab4 = rhythm { hit 1/4 accent 2, hit 1/4, hit 1/4, hit 1/4 };
let BassQ = rhythm { hit 1/4 accent 2, hit 1/4, hit 1/4, hit 1/4 };
let BassH = rhythm { hit 1/2 accent 2, hit 1/2 };

// ---------------------------------------------------------------------------
// Voiced helpers
// ---------------------------------------------------------------------------

// Four sustained voices from the harmony timeline. cycle alone is monophonic.
fn padAt(r: Rhythm, h: Harmony, at: Duration, low: Pitch, high: Pitch,
         velocity: Int) -> Fragment {
  let v = voicing(chordAt(h, at), low, high, 4, 0, 19);
  let ps = voicingNotes(v);
  return parallel(
    cycle(r, [ps[0]], velocity),
    cycle(r, [ps[1]], velocity),
    cycle(r, [ps[2]], velocity),
    cycle(r, [ps[3]], velocity)
  );
}

// Two-voice piano stabs: enough to state the chord without burying the lead.
fn pad2At(r: Rhythm, h: Harmony, at: Duration, low: Pitch, high: Pitch,
          velocity: Int) -> Fragment {
  let v = voicing(chordAt(h, at), low, high, 2, 0, 19);
  let ps = voicingNotes(v);
  return parallel(
    cycle(r, [ps[0]], velocity),
    cycle(r, [ps[1]], velocity)
  );
}

// ---------------------------------------------------------------------------
// 8-bar arpeggio cycles
// ---------------------------------------------------------------------------

let ArpG8 = sequence(
  arpBarAt(Arp8, H_G, 0 whole, G#2, G#4, 4, 78),
  arpBarAt(Arp8, H_G, 1 whole, G#2, G#4, 4, 78),
  arpBarAt(Arp8, H_G, 2 whole, G#2, G#4, 4, 80),
  arpBarAt(Arp8, H_G, 3 whole, G#2, G#4, 4, 80),
  arpBarAt(Arp8, H_G, 4 whole, G#2, G#4, 4, 80),
  arpBarAt(Arp8, H_G, 5 whole, G#2, G#4, 4, 82),
  arpBarAt(Arp8, H_G, 6 whole, G#2, G#4, 4, 80),
  arpBarAt(Arp8, H_G, 7 whole, G#2, G#4, 4, 82)
);

let ArpG16 = sequence(
  arpBarAt(Arp16, H_G, 0 whole, G#3, G#5, 4, 86),
  arpBarAt(Arp16, H_G, 1 whole, G#3, G#5, 4, 86),
  arpBarAt(Arp16, H_G, 2 whole, G#3, G#5, 4, 88),
  arpBarAt(Arp16, H_G, 3 whole, G#3, G#5, 4, 88),
  arpBarAt(Arp16, H_G, 4 whole, G#3, G#5, 4, 88),
  arpBarAt(Arp16, H_G, 5 whole, G#3, G#5, 4, 90),
  arpBarAt(Arp16, H_G, 6 whole, G#3, G#5, 4, 88),
  arpBarAt(Arp16, H_G, 7 whole, G#3, G#5, 4, 90)
);

let ArpF8 = sequence(
  arpBarAt(Arp8, H_F, 0 whole, F2, F4, 4, 78),
  arpBarAt(Arp8, H_F, 1 whole, F2, F4, 4, 78),
  arpBarAt(Arp8, H_F, 2 whole, F2, F4, 4, 80),
  arpBarAt(Arp8, H_F, 3 whole, F2, F4, 4, 80),
  arpBarAt(Arp8, H_F, 4 whole, F2, F4, 4, 80),
  arpBarAt(Arp8, H_F, 5 whole, F2, F4, 4, 82),
  arpBarAt(Arp8, H_F, 6 whole, F2, F4, 4, 80),
  arpBarAt(Arp8, H_F, 7 whole, F2, F4, 4, 82)
);

let ArpF16 = sequence(
  arpBarAt(Arp16, H_F, 0 whole, F3, F5, 4, 86),
  arpBarAt(Arp16, H_F, 1 whole, F3, F5, 4, 86),
  arpBarAt(Arp16, H_F, 2 whole, F3, F5, 4, 88),
  arpBarAt(Arp16, H_F, 3 whole, F3, F5, 4, 88),
  arpBarAt(Arp16, H_F, 4 whole, F3, F5, 4, 88),
  arpBarAt(Arp16, H_F, 5 whole, F3, F5, 4, 90),
  arpBarAt(Arp16, H_F, 6 whole, F3, F5, 4, 88),
  arpBarAt(Arp16, H_F, 7 whole, F3, F5, 4, 90)
);

let ArpCs8 = sequence(
  arpBarAt(Arp8, H_Cs, 0 whole, C#2, C#4, 4, 78),
  arpBarAt(Arp8, H_Cs, 1 whole, C#2, C#4, 4, 78),
  arpBarAt(Arp8, H_Cs, 2 whole, C#2, C#4, 4, 80),
  arpBarAt(Arp8, H_Cs, 3 whole, C#2, C#4, 4, 80),
  arpBarAt(Arp8, H_Cs, 4 whole, C#2, C#4, 4, 80),
  arpBarAt(Arp8, H_Cs, 5 whole, C#2, C#4, 4, 82),
  arpBarAt(Arp8, H_Cs, 6 whole, C#2, C#4, 4, 80),
  arpBarAt(Arp8, H_Cs, 7 whole, C#2, C#4, 4, 82)
);

let ArpCs16 = sequence(
  arpBarAt(Arp16, H_Cs, 0 whole, C#3, C#5, 4, 86),
  arpBarAt(Arp16, H_Cs, 1 whole, C#3, C#5, 4, 86),
  arpBarAt(Arp16, H_Cs, 2 whole, C#3, C#5, 4, 88),
  arpBarAt(Arp16, H_Cs, 3 whole, C#3, C#5, 4, 88),
  arpBarAt(Arp16, H_Cs, 4 whole, C#3, C#5, 4, 88),
  arpBarAt(Arp16, H_Cs, 5 whole, C#3, C#5, 4, 90),
  arpBarAt(Arp16, H_Cs, 6 whole, C#3, C#5, 4, 88),
  arpBarAt(Arp16, H_Cs, 7 whole, C#3, C#5, 4, 90)
);

let ArpA8 = sequence(
  arpBarAt(Arp8, H_A, 0 whole, A2, A4, 4, 78),
  arpBarAt(Arp8, H_A, 1 whole, A2, A4, 4, 78),
  arpBarAt(Arp8, H_A, 2 whole, A2, A4, 4, 80),
  arpBarAt(Arp8, H_A, 3 whole, A2, A4, 4, 80),
  arpBarAt(Arp8, H_A, 4 whole, A2, A4, 4, 80),
  arpBarAt(Arp8, H_A, 5 whole, A2, A4, 4, 82),
  arpBarAt(Arp8, H_A, 6 whole, A2, A4, 4, 80),
  arpBarAt(Arp8, H_A, 7 whole, A2, A4, 4, 82)
);

let ArpA16 = sequence(
  arpBarAt(Arp16, H_A, 0 whole, A3, A5, 4, 86),
  arpBarAt(Arp16, H_A, 1 whole, A3, A5, 4, 86),
  arpBarAt(Arp16, H_A, 2 whole, A3, A5, 4, 88),
  arpBarAt(Arp16, H_A, 3 whole, A3, A5, 4, 88),
  arpBarAt(Arp16, H_A, 4 whole, A3, A5, 4, 88),
  arpBarAt(Arp16, H_A, 5 whole, A3, A5, 4, 90),
  arpBarAt(Arp16, H_A, 6 whole, A3, A5, 4, 88),
  arpBarAt(Arp16, H_A, 7 whole, A3, A5, 4, 90)
);

// ---------------------------------------------------------------------------
// 8-bar chord and bass cycles
// ---------------------------------------------------------------------------

let ChordsG = sequence(
  padAt(PadTwo, H_G, 0 whole, G#2, G#4, 56),
  padAt(PadTwo, H_G, 2 whole, G#2, G#4, 56),
  padAt(PadTwo, H_G, 4 whole, G#2, G#4, 56),
  padAt(PadTwo, H_G, 6 whole, G#2, G#4, 56)
);

let ChordsGStab = sequence(
  pad2At(Stab4, H_G, 0 whole, G#2, G#4, 72),
  pad2At(Stab4, H_G, 1 whole, G#2, G#4, 72),
  pad2At(Stab4, H_G, 2 whole, G#2, G#4, 74),
  pad2At(Stab4, H_G, 3 whole, G#2, G#4, 74),
  pad2At(Stab4, H_G, 4 whole, G#2, G#4, 74),
  pad2At(Stab4, H_G, 5 whole, G#2, G#4, 76),
  pad2At(Stab4, H_G, 6 whole, G#2, G#4, 74),
  pad2At(Stab4, H_G, 7 whole, G#2, G#4, 76)
);

let StringsG = sequence(
  padAt(PadFour, H_G, 0 whole, G#2, G#4, 38),
  padAt(PadFour, H_G, 4 whole, G#2, G#4, 38)
);

let BassG = sequence(
  bassBarAt(BassQ, H_G, 0 whole, G#1, G#2, 1, 88),
  bassBarAt(BassQ, H_G, 1 whole, G#1, G#2, 1, 88),
  bassBarAt(BassQ, H_G, 2 whole, G#1, G#2, 1, 90),
  bassBarAt(BassQ, H_G, 3 whole, G#1, G#2, 1, 90),
  bassBarAt(BassQ, H_G, 4 whole, G#1, G#2, 1, 90),
  bassBarAt(BassQ, H_G, 5 whole, G#1, G#2, 1, 92),
  bassBarAt(BassQ, H_G, 6 whole, G#1, G#2, 1, 90),
  bassBarAt(BassQ, H_G, 7 whole, G#1, G#2, 1, 92)
);

let BassGH = sequence(
  bassBarAt(BassH, H_G, 0 whole, G#1, G#2, 1, 84),
  bassBarAt(BassH, H_G, 1 whole, G#1, G#2, 1, 84),
  bassBarAt(BassH, H_G, 2 whole, G#1, G#2, 1, 86),
  bassBarAt(BassH, H_G, 3 whole, G#1, G#2, 1, 86),
  bassBarAt(BassH, H_G, 4 whole, G#1, G#2, 1, 86),
  bassBarAt(BassH, H_G, 5 whole, G#1, G#2, 1, 88),
  bassBarAt(BassH, H_G, 6 whole, G#1, G#2, 1, 86),
  bassBarAt(BassH, H_G, 7 whole, G#1, G#2, 1, 88)
);

let LowG = sequence(
  bassBarAt(BassQ, H_G, 0 whole, G#1, G#3, 2, 70),
  bassBarAt(BassQ, H_G, 1 whole, G#1, G#3, 2, 70),
  bassBarAt(BassQ, H_G, 2 whole, G#1, G#3, 2, 72),
  bassBarAt(BassQ, H_G, 3 whole, G#1, G#3, 2, 72),
  bassBarAt(BassQ, H_G, 4 whole, G#1, G#3, 2, 72),
  bassBarAt(BassQ, H_G, 5 whole, G#1, G#3, 2, 74),
  bassBarAt(BassQ, H_G, 6 whole, G#1, G#3, 2, 72),
  bassBarAt(BassQ, H_G, 7 whole, G#1, G#3, 2, 74)
);

let ChordsF = sequence(
  padAt(PadTwo, H_F, 0 whole, F2, F4, 54),
  padAt(PadTwo, H_F, 2 whole, F2, F4, 54),
  padAt(PadTwo, H_F, 4 whole, F2, F4, 54),
  padAt(PadTwo, H_F, 6 whole, F2, F4, 54)
);

let ChordsFStab = sequence(
  pad2At(Stab4, H_F, 0 whole, F2, F4, 70),
  pad2At(Stab4, H_F, 1 whole, F2, F4, 70),
  pad2At(Stab4, H_F, 2 whole, F2, F4, 72),
  pad2At(Stab4, H_F, 3 whole, F2, F4, 72),
  pad2At(Stab4, H_F, 4 whole, F2, F4, 72),
  pad2At(Stab4, H_F, 5 whole, F2, F4, 74),
  pad2At(Stab4, H_F, 6 whole, F2, F4, 72),
  pad2At(Stab4, H_F, 7 whole, F2, F4, 74)
);

let StringsF = sequence(
  padAt(PadFour, H_F, 0 whole, F2, F4, 36),
  padAt(PadFour, H_F, 4 whole, F2, F4, 36)
);

let BassF = sequence(
  bassBarAt(BassQ, H_F, 0 whole, F1, F2, 1, 88),
  bassBarAt(BassQ, H_F, 1 whole, F1, F2, 1, 88),
  bassBarAt(BassQ, H_F, 2 whole, F1, F2, 1, 90),
  bassBarAt(BassQ, H_F, 3 whole, F1, F2, 1, 90),
  bassBarAt(BassQ, H_F, 4 whole, F1, F2, 1, 90),
  bassBarAt(BassQ, H_F, 5 whole, F1, F2, 1, 92),
  bassBarAt(BassQ, H_F, 6 whole, F1, F2, 1, 90),
  bassBarAt(BassQ, H_F, 7 whole, F1, F2, 1, 92)
);

let BassFH = sequence(
  bassBarAt(BassH, H_F, 0 whole, F1, F2, 1, 84),
  bassBarAt(BassH, H_F, 1 whole, F1, F2, 1, 84),
  bassBarAt(BassH, H_F, 2 whole, F1, F2, 1, 86),
  bassBarAt(BassH, H_F, 3 whole, F1, F2, 1, 86),
  bassBarAt(BassH, H_F, 4 whole, F1, F2, 1, 86),
  bassBarAt(BassH, H_F, 5 whole, F1, F2, 1, 88),
  bassBarAt(BassH, H_F, 6 whole, F1, F2, 1, 86),
  bassBarAt(BassH, H_F, 7 whole, F1, F2, 1, 88)
);

let ChordsCs = sequence(
  padAt(PadTwo, H_Cs, 0 whole, C#2, C#4, 54),
  padAt(PadTwo, H_Cs, 2 whole, C#2, C#4, 54),
  padAt(PadTwo, H_Cs, 4 whole, C#2, C#4, 54),
  padAt(PadTwo, H_Cs, 6 whole, C#2, C#4, 54)
);

let ChordsCsStab = sequence(
  pad2At(Stab4, H_Cs, 0 whole, C#2, C#4, 70),
  pad2At(Stab4, H_Cs, 1 whole, C#2, C#4, 70),
  pad2At(Stab4, H_Cs, 2 whole, C#2, C#4, 72),
  pad2At(Stab4, H_Cs, 3 whole, C#2, C#4, 72),
  pad2At(Stab4, H_Cs, 4 whole, C#2, C#4, 72),
  pad2At(Stab4, H_Cs, 5 whole, C#2, C#4, 74),
  pad2At(Stab4, H_Cs, 6 whole, C#2, C#4, 72),
  pad2At(Stab4, H_Cs, 7 whole, C#2, C#4, 74)
);

let StringsCs = sequence(
  padAt(PadFour, H_Cs, 0 whole, C#2, C#4, 36),
  padAt(PadFour, H_Cs, 4 whole, C#2, C#4, 36)
);

let BassCs = sequence(
  bassBarAt(BassQ, H_Cs, 0 whole, C#1, C#2, 1, 88),
  bassBarAt(BassQ, H_Cs, 1 whole, C#1, C#2, 1, 88),
  bassBarAt(BassQ, H_Cs, 2 whole, C#1, C#2, 1, 90),
  bassBarAt(BassQ, H_Cs, 3 whole, C#1, C#2, 1, 90),
  bassBarAt(BassQ, H_Cs, 4 whole, C#1, C#2, 1, 90),
  bassBarAt(BassQ, H_Cs, 5 whole, C#1, C#2, 1, 92),
  bassBarAt(BassQ, H_Cs, 6 whole, C#1, C#2, 1, 90),
  bassBarAt(BassQ, H_Cs, 7 whole, C#1, C#2, 1, 92)
);

let ChordsA = sequence(
  padAt(PadTwo, H_A, 0 whole, A2, A4, 56),
  padAt(PadTwo, H_A, 2 whole, A2, A4, 56),
  padAt(PadTwo, H_A, 4 whole, A2, A4, 56),
  padAt(PadTwo, H_A, 6 whole, A2, A4, 56)
);

let ChordsAStab = sequence(
  pad2At(Stab4, H_A, 0 whole, A2, A4, 72),
  pad2At(Stab4, H_A, 1 whole, A2, A4, 72),
  pad2At(Stab4, H_A, 2 whole, A2, A4, 74),
  pad2At(Stab4, H_A, 3 whole, A2, A4, 74),
  pad2At(Stab4, H_A, 4 whole, A2, A4, 74),
  pad2At(Stab4, H_A, 5 whole, A2, A4, 76),
  pad2At(Stab4, H_A, 6 whole, A2, A4, 74),
  pad2At(Stab4, H_A, 7 whole, A2, A4, 76)
);

let StringsA = sequence(
  padAt(PadFour, H_A, 0 whole, A2, A4, 38),
  padAt(PadFour, H_A, 4 whole, A2, A4, 38)
);

let BassA = sequence(
  bassBarAt(BassQ, H_A, 0 whole, A1, A2, 1, 90),
  bassBarAt(BassQ, H_A, 1 whole, A1, A2, 1, 90),
  bassBarAt(BassQ, H_A, 2 whole, A1, A2, 1, 92),
  bassBarAt(BassQ, H_A, 3 whole, A1, A2, 1, 92),
  bassBarAt(BassQ, H_A, 4 whole, A1, A2, 1, 92),
  bassBarAt(BassQ, H_A, 5 whole, A1, A2, 1, 94),
  bassBarAt(BassQ, H_A, 6 whole, A1, A2, 1, 92),
  bassBarAt(BassQ, H_A, 7 whole, A1, A2, 1, 94)
);

let BassAH = sequence(
  bassBarAt(BassH, H_A, 0 whole, A1, A2, 1, 84),
  bassBarAt(BassH, H_A, 1 whole, A1, A2, 1, 84),
  bassBarAt(BassH, H_A, 2 whole, A1, A2, 1, 86),
  bassBarAt(BassH, H_A, 3 whole, A1, A2, 1, 86),
  bassBarAt(BassH, H_A, 4 whole, A1, A2, 1, 86),
  bassBarAt(BassH, H_A, 5 whole, A1, A2, 1, 88),
  bassBarAt(BassH, H_A, 6 whole, A1, A2, 1, 86),
  bassBarAt(BassH, H_A, 7 whole, A1, A2, 1, 88)
);

let LowA = sequence(
  bassBarAt(BassQ, H_A, 0 whole, A1, A3, 2, 72),
  bassBarAt(BassQ, H_A, 1 whole, A1, A3, 2, 72),
  bassBarAt(BassQ, H_A, 2 whole, A1, A3, 2, 74),
  bassBarAt(BassQ, H_A, 3 whole, A1, A3, 2, 74),
  bassBarAt(BassQ, H_A, 4 whole, A1, A3, 2, 74),
  bassBarAt(BassQ, H_A, 5 whole, A1, A3, 2, 76),
  bassBarAt(BassQ, H_A, 6 whole, A1, A3, 2, 74),
  bassBarAt(BassQ, H_A, 7 whole, A1, A3, 2, 76)
);

// ---------------------------------------------------------------------------
// Drums
// ---------------------------------------------------------------------------

let HalfKick = notes span 2 whole {
  C2 @ 0 for 1/16 vel 108,
  C2 @ 3/4 for 1/16 vel 100,
  C2 @ 1 for 1/16 vel 108,
  C2 @ 7/4 for 1/16 vel 100
};

let HalfSnare = notes span 2 whole {
  D2 @ 1/2 for 1/8 vel 104,
  D2 @ 3/2 for 1/8 vel 108
};

let HalfHat = notes span 2 whole {
  F#2 @ 0 for 1/16 vel 54,
  F#2 @ 1/4 for 1/16 vel 50,
  F#2 @ 1/2 for 1/16 vel 54,
  F#2 @ 3/4 for 1/16 vel 50,
  F#2 @ 1 for 1/16 vel 54,
  F#2 @ 5/4 for 1/16 vel 50,
  F#2 @ 3/2 for 1/16 vel 54,
  F#2 @ 7/4 for 1/16 vel 50
};

let FullKick = notes span 2 whole {
  C2 @ 0 for 1/16 vel 112,
  C2 @ 1/2 for 1/16 vel 106,
  C2 @ 1 for 1/16 vel 112,
  C2 @ 3/2 for 1/16 vel 106,
  C2 @ 7/4 for 1/16 vel 100
};

let FullSnare = notes span 2 whole {
  D2 @ 1/4 for 1/8 vel 110,
  D2 @ 3/4 for 1/8 vel 112,
  D2 @ 5/4 for 1/8 vel 110,
  D2 @ 7/4 for 1/8 vel 114
};

let FullHat = notes span 2 whole {
  F#2 @ 0 for 1/16 vel 58,
  F#2 @ 1/8 for 1/16 vel 52,
  F#2 @ 1/4 for 1/16 vel 58,
  F#2 @ 3/8 for 1/16 vel 52,
  F#2 @ 1/2 for 1/16 vel 58,
  F#2 @ 5/8 for 1/16 vel 52,
  F#2 @ 3/4 for 1/16 vel 58,
  F#2 @ 7/8 for 1/16 vel 52,
  F#2 @ 1 for 1/16 vel 58,
  F#2 @ 9/8 for 1/16 vel 52,
  F#2 @ 5/4 for 1/16 vel 58,
  F#2 @ 11/8 for 1/16 vel 52,
  F#2 @ 3/2 for 1/16 vel 58,
  F#2 @ 13/8 for 1/16 vel 52,
  F#2 @ 7/4 for 1/16 vel 58,
  F#2 @ 15/8 for 1/16 vel 52
};

let ClapBack = notes span 2 whole {
  D2 @ 1/4 for 1/16 vel 96,
  D2 @ 3/4 for 1/16 vel 98,
  D2 @ 5/4 for 1/16 vel 96,
  D2 @ 7/4 for 1/16 vel 100
};

let Ride8 = notes span 2 whole {
  F#2 @ 0 for 1/16 vel 48,
  F#2 @ 1/8 for 1/16 vel 42,
  F#2 @ 1/4 for 1/16 vel 48,
  F#2 @ 3/8 for 1/16 vel 42,
  F#2 @ 1/2 for 1/16 vel 48,
  F#2 @ 5/8 for 1/16 vel 42,
  F#2 @ 3/4 for 1/16 vel 48,
  F#2 @ 7/8 for 1/16 vel 42,
  F#2 @ 1 for 1/16 vel 48,
  F#2 @ 9/8 for 1/16 vel 42,
  F#2 @ 5/4 for 1/16 vel 48,
  F#2 @ 11/8 for 1/16 vel 42,
  F#2 @ 3/2 for 1/16 vel 48,
  F#2 @ 13/8 for 1/16 vel 42,
  F#2 @ 7/4 for 1/16 vel 48,
  F#2 @ 15/8 for 1/16 vel 42
};

let BuildSnare = notes span 1 whole {
  D2 @ 1/2 for 1/16 vel 62,
  D2 @ 9/16 for 1/16 vel 70,
  D2 @ 5/8 for 1/16 vel 78,
  D2 @ 11/16 for 1/16 vel 86,
  D2 @ 3/4 for 1/16 vel 92,
  D2 @ 13/16 for 1/16 vel 100,
  D2 @ 7/8 for 1/16 vel 108,
  D2 @ 15/16 for 1/16 vel 116
};

let CrashHit = note(C2, 1/4, 104);

// ---------------------------------------------------------------------------
// Mix
// ---------------------------------------------------------------------------

processor HpPad = biquad { mode = highpass; frequency = 130 Hz; q = 0.7; };
processor HpArp = biquad { mode = highpass; frequency = 90 Hz; q = 0.7; };
processor Hall = reverb { room = 0.74; damping = 0.38; mix = 0.75; };
processor CompBass = compressor {
  threshold = -22 dB;
  ratio = 4;
  attack = 8 ms;
  release = 140 ms;
  makeup = 2 dB;
};
processor Limit = limiter { ceiling = -1 dB; attack = 3 ms; release = 80 ms; };

bus Rev {
  insert Hall;
  gain = -10 dB;
}

track KickT { asset = KickAsset; role = percussion; gain = -4 dB; }
track SnareT { asset = SnareAsset; role = percussion; gain = -6 dB; }
track HatT { asset = HatAsset; role = percussion; gain = -16 dB; pan = 0.18; }
track ClapT { asset = ClapAsset; role = percussion; gain = -10 dB; pan = 0.1; }
track RideT { asset = RideAsset; role = percussion; gain = -18 dB; pan = -0.2; }
track CrashT { asset = CrashAsset; role = percussion; gain = -12 dB; }

track Bass {
  asset = BassAsset;
  role = bass;
  gain = -6 dB;
  insert CompBass;
  sidechain CompBass from KickT;
}

track PianoLead {
  asset = PianoLeadAsset;
  role = melodic;
  gain = -3 dB;
  pan = -0.06;
  send 0.22 to Rev;
}

track PianoArp {
  asset = PianoArpAsset;
  role = harmony;
  gain = -10 dB;
  pan = 0.22;
  insert HpArp;
  send 0.18 to Rev;
}

track PianoChord {
  asset = PianoChordAsset;
  role = harmony;
  gain = -12 dB;
  pan = -0.2;
  insert HpPad;
  send 0.2 to Rev;
}

track PianoLow {
  asset = PianoLowAsset;
  role = bass;
  gain = -10 dB;
  send 0.12 to Rev;
}

track PianoCounter {
  asset = PianoCounterAsset;
  role = texture;
  gain = -11 dB;
  pan = 0.12;
  send 0.15 to Rev;
}

track Strings {
  asset = StringAsset;
  role = texture;
  gain = -16 dB;
  pan = 0.3;
  insert HpPad;
  send 0.3 to Rev;
}

master {
  insert Limit;
  gain = -1 dB;
}

curve Open on musical for 176 bars = keyframes {
  0: 600 linear,
  8: 900 linear,
  64: 1200 linear,
  72: 4800 smoothstep,
  104: 3000 linear,
  112: 900 linear,
  120: 5200 smoothstep,
  152: 4200 linear,
  176: 1000 smoothstep
};

curve Space on musical for 176 bars = keyframes {
  0: 0.2 linear,
  8: 0.25 linear,
  64: 0.3 linear,
  72: 0.5 smoothstep,
  104: 0.45 linear,
  112: 0.3 linear,
  120: 0.55 smoothstep,
  152: 0.45 linear,
  176: 0.25 smoothstep
};

automation PianoArp.HpArp.frequency = Open;
automation Rev.Hall.mix = Space;

// ---------------------------------------------------------------------------
// Form: 176 bars
// ---------------------------------------------------------------------------

section Intro(8 bars) {
  clip PianoArp "Arp" { play ArpG8; }
  clip PianoChord "Chords" { play ChordsG; }
  clip Strings "Pad" { play StringsG; }
  clip PianoLead "M" at 2 bars { play M; }
  clip PianoLead "M_rev" at 4 bars { play M_rev; }
  clip HatT "Hats" at 4 bars { play repeat(HalfHat, 2); }
  clip Bass "Roots" at 6 bars { play sequence(
    bassBarAt(BassH, H_G, 6 whole, G#1, G#2, 1, 80),
    bassBarAt(BassH, H_G, 7 whole, G#1, G#2, 1, 82)
  ); }
}

section A1(16 bars) {
  clip PianoLead "Theme" { play sequence(PhraseA, PhraseB); }
  clip PianoArp "Arp" { play repeat(ArpG8, 2); }
  clip PianoChord "Chords" { play repeat(ChordsG, 2); }
  clip Strings "Pad" { play repeat(StringsG, 2); }
  clip Bass "Roots" { play repeat(BassGH, 2); }
  clip KickT "Half" { play repeat(HalfKick, 8); }
  clip SnareT "Half" { play repeat(HalfSnare, 8); }
  clip HatT "Half" { play repeat(HalfHat, 8); }
}

section A2(16 bars) {
  clip PianoLead "Theme" { play sequence(PhraseC, PhraseD); }
  clip PianoArp "Arp" { play repeat(ArpG8, 2); }
  clip PianoChord "Stabs" { play repeat(ChordsGStab, 2); }
  clip PianoLow "Low" { play repeat(LowG, 2); }
  clip Strings "Pad" { play repeat(StringsG, 2); }
  clip Bass "Roots" { play repeat(BassG, 2); }
  clip KickT "Full" { play repeat(FullKick, 8); }
  clip SnareT "Full" { play repeat(FullSnare, 8); }
  clip HatT "Full" { play repeat(FullHat, 8); }
  clip ClapT "Backbeat" { play repeat(ClapBack, 8); }
  clip RideT "Ride" { play repeat(Ride8, 8); }
  clip CrashT "Crash" at 0 { play CrashHit; }
}

section B1(16 bars) {
  clip PianoLead "F Theme" { play sequence(PhraseF1, PhraseF2); }
  clip PianoArp "F Arp" { play repeat(ArpF8, 2); }
  clip PianoChord "F Chords" { play repeat(ChordsF, 2); }
  clip Strings "F Pad" { play repeat(StringsF, 2); }
  clip Bass "F Roots" { play repeat(BassFH, 2); }
  clip KickT "Half" { play repeat(HalfKick, 8); }
  clip SnareT "Half" { play repeat(HalfSnare, 8); }
  clip HatT "Half" { play repeat(HalfHat, 8); }
}

section Break1(8 bars) {
  clip PianoLead "F Break" { play sequence(M_f_aug, M_f, M_f_rev); }
  clip PianoArp "F Arp" { play ArpF8; }
  clip PianoChord "F Chords" { play ChordsF; }
  clip Strings "F Pad" { play StringsF; }
}

section Build1(8 bars) {
  clip PianoLead "Build" { play repeat(M_dim, 8); }
  clip PianoArp "Build Arp" { play ArpG16; }
  clip PianoChord "Build Chords" { play ChordsGStab; }
  clip Bass "Build Bass" { play BassG; }
  clip KickT "Build Kick" { play repeat(HalfKick, 4); }
  clip SnareT "Build Roll" { play repeat(BuildSnare, 8); }
  clip CrashT "Build Crash" at 0 { play CrashHit; }
}

section Drop1(32 bars) {
  clip PianoLead "Drop Lead" { play sequence(PhraseA, PhraseB, PhraseC, PhraseD); }
  clip PianoArp "Drop Arp" { play repeat(ArpG16, 4); }
  clip PianoChord "Drop Chords" { play repeat(ChordsGStab, 4); }
  clip PianoLow "Drop Low" { play repeat(LowG, 4); }
  clip PianoCounter "Drop Counter" { play repeat(CounterG, 4); }
  clip Strings "Drop Pad" { play repeat(StringsG, 4); }
  clip Bass "Drop Bass" { play repeat(BassG, 4); }
  clip KickT "Full" { play repeat(FullKick, 16); }
  clip SnareT "Full" { play repeat(FullSnare, 16); }
  clip HatT "Full" { play repeat(FullHat, 16); }
  clip ClapT "Backbeat" { play repeat(ClapBack, 16); }
  clip RideT "Ride" { play repeat(Ride8, 16); }
  clip CrashT "Drop Crash" at 0 { play CrashHit; }
  clip CrashT "Mid Crash" at 16 bars { play CrashHit; }
}

section Break2(8 bars) {
  clip PianoLead "Cs Break" { play sequence(M_cs_aug, M_cs, M_cs_rev); }
  clip PianoArp "Cs Arp" { play ArpCs8; }
  clip PianoChord "Cs Chords" { play ChordsCs; }
  clip Strings "Cs Pad" { play StringsCs; }
}

section Build2(8 bars) {
  clip PianoLead "Build Cs" { play repeat(M_cs_dim, 8); }
  clip PianoArp "Cs Arp" { play ArpCs16; }
  clip PianoChord "Cs Stabs" { play ChordsCsStab; }
  clip Bass "Cs Bass" { play BassCs; }
  clip KickT "Build Kick" { play repeat(HalfKick, 4); }
  clip SnareT "Build Roll" { play repeat(BuildSnare, 8); }
  clip CrashT "Build Crash" at 0 { play CrashHit; }
}

section Drop2(32 bars) {
  clip PianoLead "Final Lead" { play sequence(PhraseA1, PhraseA2, PhraseA3, PhraseA4); }
  clip PianoArp "Final Arp" { play repeat(ArpA16, 4); }
  clip PianoChord "Final Chords" { play repeat(ChordsAStab, 4); }
  clip PianoLow "Final Low" { play repeat(LowA, 4); }
  clip PianoCounter "Final Counter" { play repeat(CounterA, 4); }
  clip Strings "Final Pad" { play repeat(StringsA, 4); }
  clip Bass "Final Bass" { play repeat(BassA, 4); }
  clip KickT "Full" { play repeat(FullKick, 16); }
  clip SnareT "Full" { play repeat(FullSnare, 16); }
  clip HatT "Full" { play repeat(FullHat, 16); }
  clip ClapT "Backbeat" { play repeat(ClapBack, 16); }
  clip RideT "Ride" { play repeat(Ride8, 16); }
  clip CrashT "Final Crash" at 0 { play CrashHit; }
  clip CrashT "Final Mid" at 16 bars { play CrashHit; }
}

section Outro(24 bars) {
  clip PianoLead "Recall" { play OutroLead; }
  clip PianoLead "Final A" at 20 bars { play note(A4, 4 whole, 70); }
  clip PianoArp "Outro Arp" { play repeat(ArpA8, 3); }
  clip PianoChord "Outro Chords" { play repeat(ChordsA, 3); }
  clip Strings "Outro Pad" { play repeat(StringsA, 3); }
  clip Bass "Outro Bass" { play repeat(BassAH, 2); }
}

arrangement {
  play Intro;
  play A1;
  play A2;
  play B1;
  play Break1;
  play Build1;
  play Drop1;
  play Break2;
  play Build2;
  play Drop2;
  play Outro;
}

export midi("pupa-rework.mid");
export wav("pupa-rework.wav");
