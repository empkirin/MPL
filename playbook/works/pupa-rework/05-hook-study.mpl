// Hook study — 16 bars, one hook, three variants, no random transposition.
// The point is memorability: the same cell returns at bars 1, 5 and 9; the answer
// changes only its ending; the cadence compresses the rhythm; the tag closes.
// Check: build\Release\mplc.exe check playbook\works\pupa-rework\05-hook-study.mpl

project PupaHookStudy {
  tempo = 202 bpm;
  meter = 4/4;
  key = G# minor;
}

asset PianoAsset = instrument("ConcertPiano");

// H: repeated G#, semitone neighbour A#, a fifth leap to D#, then a descent.
let H = notes span 2 whole {
  G#4 @ 0 for 1/8 vel 102,
  G#4 @ 1/8 for 1/16 vel 96,
  A#4 @ 3/16 for 1/16 vel 94,
  D#5 @ 1/4 for 1/4 vel 106,
  C#5 @ 1/2 for 1/8 vel 98,
  B4 @ 5/8 for 1/8 vel 96,
  A#4 @ 3/4 for 1/4 vel 100,
  G#4 @ 1 for 1/4 vel 96,
  F#4 @ 5/4 for 1/8 vel 92,
  G#4 @ 11/8 for 1/8 vel 94,
  A#4 @ 3/2 for 1/4 vel 98
};

// H_ans: same rhythm, but the last note becomes D# (an open answer).
let H_ans = notes span 2 whole {
  G#4 @ 0 for 1/8 vel 102,
  G#4 @ 1/8 for 1/16 vel 96,
  A#4 @ 3/16 for 1/16 vel 94,
  D#5 @ 1/4 for 1/4 vel 106,
  C#5 @ 1/2 for 1/8 vel 98,
  B4 @ 5/8 for 1/8 vel 96,
  A#4 @ 3/4 for 1/4 vel 100,
  G#4 @ 1 for 1/4 vel 96,
  F#4 @ 5/4 for 1/8 vel 92,
  G#4 @ 11/8 for 1/8 vel 94,
  D#5 @ 3/2 for 1/4 vel 100
};

// H_cad: compressed continuation of the same contour, ending on the tonic.
let H_cad = notes span 2 whole {
  G#4 @ 0 for 1/16 vel 100,
  A#4 @ 1/16 for 1/16 vel 96,
  B4 @ 1/8 for 1/16 vel 98,
  C#5 @ 3/16 for 1/16 vel 100,
  D#5 @ 1/4 for 1/4 vel 106,
  C#5 @ 1/2 for 1/8 vel 100,
  B4 @ 5/8 for 1/8 vel 96,
  A#4 @ 3/4 for 1/4 vel 98,
  G#4 @ 1 for 1/2 vel 92
};

// Tag2: a two-bar close with a rising answer and a final G#.
let Tag2 = notes span 2 whole {
  G#4 @ 0 for 1/4 vel 88,
  B4 @ 1/4 for 1/4 vel 92,
  D#5 @ 1/2 for 1/4 vel 96,
  G#5 @ 3/4 for 1/4 vel 100,
  F#5 @ 1 for 1/2 vel 96,
  G#4 @ 3/2 for 1/2 vel 84
};

// Four exact H statements, two answers, one cadential compression, one tag.
let Study = sequence(H, H_ans, H, H_cad, H, H_ans, H, Tag2);

track PianoLead { asset = PianoAsset; role = melodic; gain = -3 dB; }

section HookStudy(16 bars) {
  clip PianoLead "Study" { play Study; }
}

arrangement { play HookStudy; }

export midi("pupa-hook-study.mid");
export wav("pupa-hook-study.wav");
