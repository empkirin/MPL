// Demo: Chrysalis — a 16-bar artcore sketch produced with the playbook.
// The motif is stated in the intro, answered in A, lifted in B, recalled in the outro.
// Build: build\Release\mplc.exe build playbook\works\demo-artcore\piece.mpl -o out\demo-artcore

import "std/harmony.mpl";

project Chrysalis {
  tempo = 150 bpm;
  meter = 4/4;
  key = F# minor;
}

asset PianoAsset = instrument("ConcertPiano");
asset PadAsset = instrument("StringPadSlow");
asset CelloAsset = instrument("Cello");
asset BassAsset = instrument("VitalRift");
asset KickAsset = sample("KickBody");
asset SnareAsset = sample("SnareDesign");
asset HatAsset = sample("HatDesign");
asset ImpactAsset = sample("ImpactHit");

// ---------------------------------------------------------------------------
// Material: one 2-bar motif. Bar 1 is a 3+3+2 cell; bar 2 is the answer.
// ---------------------------------------------------------------------------

let M = notes span 2 whole {
  F#5 @ 0 for 3/8 vel 94,
  A5 @ 3/8 for 3/8 vel 98,
  G#5 @ 3/4 for 1/4 vel 88,
  C#5 @ 1 for 1/4 vel 92,
  B4 @ 5/4 for 1/8 vel 86,
  A4 @ 11/8 for 1/8 vel 84,
  F#4 @ 3/2 for 1/2 vel 80
};

let M_rev = reverse(M);
let M_lift = transpose(M, 5 st);
let M_high = transpose(M, 7 st);

// Cadence for the end of A: Bm9 one bar, C#7b9 one bar.
let CadenceA = notes span 2 whole {
  B4 @ 0 for 1/2 vel 88,
  D5 @ 1/2 for 1/4 vel 92,
  F#5 @ 3/4 for 1/4 vel 94,
  C#5 @ 1 for 1/2 vel 96,
  B4 @ 3/2 for 1/4 vel 88,
  G#4 @ 7/4 for 1/4 vel 84
};

// Climax on the dominant: E# is spelled F here; D is the b9 and resolves down.
let BDominant = notes span 2 whole {
  C#6 @ 0 for 1/2 vel 102,
  B5 @ 1/2 for 1/4 vel 96,
  G#5 @ 3/4 for 1/4 vel 92,
  F5 @ 1 for 1/2 vel 98,
  D5 @ 3/2 for 1/4 vel 94,
  C#5 @ 7/4 for 1/4 vel 90
};

// ---------------------------------------------------------------------------
// Harmony: one timeline for the whole 16 bars.
// ---------------------------------------------------------------------------

let H = harmony span 16 whole {
  "F#m9"  @ 0 whole for 4 whole,
  "Dmaj9" @ 4 whole for 2 whole,
  "Bm9"   @ 6 whole for 1 whole,
  "C#7b9" @ 7 whole for 1 whole,
  "Dmaj9" @ 8 whole for 2 whole,
  "E6"    @ 10 whole for 2 whole,
  "C#7b9" @ 12 whole for 2 whole,
  "F#m9"  @ 14 whole for 2 whole
};

let VF = voicing(chordAt(H, 0 whole), F#3, F#5, 4, 0, 19);
let VD = voicing(chordAt(H, 4 whole), F#3, F#5, 4, 0, 19);
let VB = voicing(chordAt(H, 6 whole), F#3, F#5, 4, 0, 19);
let VC = voicing(chordAt(H, 7 whole), F#3, F#5, 4, 0, 19);
let VE = voicing(chordAt(H, 10 whole), F#3, F#5, 4, 0, 19);

// A voicing played as four sustained voices. The rhythm controls the pad's motion.
fn padOf(r: Rhythm, v: Voicing, velocity: Int) -> Fragment {
  let ps = voicingNotes(v);
  return parallel(
    cycle(r, [ps[0]], velocity),
    cycle(r, [ps[1]], velocity),
    cycle(r, [ps[2]], velocity),
    cycle(r, [ps[3]], velocity)
  );
}

let PadBar = rhythm { hit 1 whole };
let PadTwo = rhythm { hit 1 whole, hit 1 whole };
let BassBar = rhythm { hit 1/2 accent 2, hit 1/2 };

// ---------------------------------------------------------------------------
// Piano: statement, answer, cadence; lift, peak, dominant.
// ---------------------------------------------------------------------------

let PianoA = sequence(M, M_rev, CadenceA);
let PianoB = sequence(M_lift, M_high, BDominant);

// ---------------------------------------------------------------------------
// Bass: read the shared timeline; one root per half bar.
// ---------------------------------------------------------------------------

let BassIntro = sequence(
  bassBarAt(BassBar, H, 0 whole, F#1, F#2, 1, 84),
  bassBarAt(BassBar, H, 1 whole, F#1, F#2, 1, 84)
);

let BassA = sequence(
  bassBarAt(BassBar, H, 2 whole, F#1, F#2, 1, 86),
  bassBarAt(BassBar, H, 3 whole, F#1, F#2, 1, 84),
  bassBarAt(BassBar, H, 4 whole, F#1, F#2, 1, 88),
  bassBarAt(BassBar, H, 5 whole, F#1, F#2, 1, 86),
  bassBarAt(BassBar, H, 6 whole, F#1, F#2, 1, 88),
  bassBarAt(BassBar, H, 7 whole, F#1, F#2, 1, 90)
);

let BassB = sequence(
  bassBarAt(BassBar, H, 8 whole, F#1, F#2, 1, 90),
  bassBarAt(BassBar, H, 9 whole, F#1, F#2, 1, 88),
  bassBarAt(BassBar, H, 10 whole, F#1, F#2, 1, 92),
  bassBarAt(BassBar, H, 11 whole, F#1, F#2, 1, 90),
  bassBarAt(BassBar, H, 12 whole, F#1, F#2, 1, 94),
  bassBarAt(BassBar, H, 13 whole, F#1, F#2, 1, 92)
);

let BassOutro = sequence(
  bassBarAt(BassBar, H, 14 whole, F#1, F#2, 1, 84),
  bassBarAt(BassBar, H, 15 whole, F#1, F#2, 1, 80)
);

// ---------------------------------------------------------------------------
// Drums: half-time in A, full-time in B.
// ---------------------------------------------------------------------------

let AHalfKick = notes span 2 whole {
  C2 @ 0 for 1/8 vel 106,
  C2 @ 3/4 for 1/8 vel 100,
  C2 @ 1 for 1/8 vel 106,
  C2 @ 7/4 for 1/8 vel 100
};

let AHalfSnare = notes span 2 whole {
  D2 @ 1/2 for 1/8 vel 100,
  D2 @ 3/2 for 1/8 vel 104
};

let AHalfHat = notes span 2 whole {
  F#2 @ 0 for 1/16 vel 54,
  F#2 @ 1/4 for 1/16 vel 50,
  F#2 @ 1/2 for 1/16 vel 54,
  F#2 @ 3/4 for 1/16 vel 50,
  F#2 @ 1 for 1/16 vel 54,
  F#2 @ 5/4 for 1/16 vel 50,
  F#2 @ 3/2 for 1/16 vel 54,
  F#2 @ 7/4 for 1/16 vel 50
};

let BFullKick = notes span 2 whole {
  C2 @ 0 for 1/8 vel 112,
  C2 @ 1/2 for 1/8 vel 106,
  C2 @ 3/4 for 1/16 vel 100,
  C2 @ 1 for 1/8 vel 112,
  C2 @ 3/2 for 1/8 vel 106,
  C2 @ 7/4 for 1/16 vel 100
};

let BFullSnare = notes span 2 whole {
  D2 @ 1/4 for 1/8 vel 110,
  D2 @ 3/4 for 1/8 vel 112,
  D2 @ 5/4 for 1/8 vel 110,
  D2 @ 7/4 for 1/8 vel 114
};

let BFullHat = notes span 2 whole {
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

let Impact = note(C2, 1/4, 104);

// A six-bar counterline for B: long tones in the cello's register.
let CounterB = notes span 6 whole {
  A3 @ 0 for 1 whole vel 70,
  B3 @ 1 for 1 whole vel 72,
  G#3 @ 2 for 2 whole vel 68,
  G#3 @ 4 for 1 whole vel 72,
  B3 @ 5 for 1 whole vel 74
};

// ---------------------------------------------------------------------------
// Mix: one hall send, a high-passed pad, a sidechained bass, a master limiter.
// ---------------------------------------------------------------------------

processor HpPad = biquad { mode = highpass; frequency = 140 Hz; q = 0.7; };
processor Hall = reverb { room = 0.72; damping = 0.4; mix = 0.8; };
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
  gain = -9 dB;
}

track KickT { asset = KickAsset; role = percussion; gain = -4 dB; }
track SnareT { asset = SnareAsset; role = percussion; gain = -6 dB; }
track HatT { asset = HatAsset; role = percussion; gain = -16 dB; pan = 0.18; }
track ImpactT { asset = ImpactAsset; role = percussion; gain = -12 dB; }
track Bass {
  asset = BassAsset;
  role = bass;
  gain = -6 dB;
  insert CompBass;
  sidechain CompBass from KickT;
}
track Piano {
  asset = PianoAsset;
  role = melodic;
  gain = -4 dB;
  pan = -0.08;
  send 0.25 to Rev;
}
track Pad {
  asset = PadAsset;
  role = harmony;
  gain = -13 dB;
  pan = 0.2;
  insert HpPad;
  send 0.35 to Rev;
}
track Cello {
  asset = CelloAsset;
  role = texture;
  gain = -10 dB;
  pan = -0.25;
  send 0.3 to Rev;
}

master {
  insert Limit;
  gain = -1 dB;
}

// ---------------------------------------------------------------------------
// Form: Intro 2, A 6, B 6, Outro 2.
// ---------------------------------------------------------------------------

section Intro(2 bars) {
  clip Piano "Motif" { play M; }
  clip Pad "F#m9" { play padOf(PadTwo, VF, 54); }
}

section A(6 bars) {
  clip Piano "Statement" { play PianoA; }
  clip Pad "F#m9-Dmaj9" {
    play sequence(
      padOf(PadTwo, VF, 54),
      padOf(PadTwo, VD, 54),
      padOf(PadBar, VB, 52),
      padOf(PadBar, VC, 52)
    );
  }
  clip Bass "Roots" { play BassA; }
  clip KickT "Half" { play repeat(AHalfKick, 3); }
  clip SnareT "Half" { play repeat(AHalfSnare, 3); }
  clip HatT "Half" { play repeat(AHalfHat, 3); }
}

section B(6 bars) {
  clip Piano "Lift" { play PianoB; }
  clip Pad "Dmaj9-E6-C#7b9" {
    play sequence(
      padOf(PadTwo, VD, 56),
      padOf(PadTwo, VE, 56),
      padOf(PadTwo, VC, 58)
    );
  }
  clip Cello "Counter" { play CounterB; }
  clip Bass "Roots" { play BassB; }
  clip KickT "Half" { play AHalfKick; }
  clip KickT "Full" at 2 bars { play repeat(BFullKick, 2); }
  clip SnareT "Half" { play AHalfSnare; }
  clip SnareT "Full" at 2 bars { play repeat(BFullSnare, 2); }
  clip HatT "Half" { play AHalfHat; }
  clip HatT "Full" at 2 bars { play repeat(BFullHat, 2); }
  clip ImpactT "Impact" at 0 { play Impact; }
  clip ImpactT "Drop" at 2 bars { play Impact; }
}

section Outro(2 bars) {
  clip Piano "Recall" { play M; }
  clip Pad "F#m9" { play padOf(PadTwo, VF, 50); }
  clip Bass "Root" { play BassOutro; }
}

arrangement {
  play Intro;
  play A;
  play B;
  play Outro;
}

// The pad opens across the form; the hall breathes with it.
curve Open on musical for 16 bars = keyframes {
  0: 600 linear,
  8: 900 linear,
  10: 4000 smoothstep,
  14: 2500 linear,
  16: 1000 smoothstep
};

curve Space on musical for 16 bars = keyframes {
  0: 0.2 linear,
  8: 0.25 linear,
  10: 0.5 smoothstep,
  14: 0.35 linear,
  16: 0.2 smoothstep
};

automation Pad.HpPad.frequency = Open;
automation Rev.Hall.mix = Space;

export midi("chrysalis.mid");
export wav("chrysalis.wav");
