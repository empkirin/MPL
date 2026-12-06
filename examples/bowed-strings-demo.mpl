// Bowed-string showcase for the hybrid waveguide model.
//
// 92 BPM, F# minor, 16 bars. No drums: the point is to hear the string
// attack, bow noise, body resonances and section width.

import "std/harmony.mpl";

project BowedStringsDemo {
  tempo = 92 bpm;
  meter = 4/4;
  key = F# minor;
}

asset ViolinAsset = instrument("Violin");
asset ViolaAsset = instrument("Viola");
asset CelloAsset = instrument("Cello");
asset EnsembleAsset = instrument("StringEnsemble");
asset SlowPadAsset = instrument("StringPadSlow");

processor StringsHp = biquad {
  mode = highpass;
  frequency = 80 Hz;
  q = 0.7;
};
processor StringsChorus = chorus {
  rate = 0.24 Hz;
  depth = 0.32;
  mix = 0.2;
};
processor StringsWidth = stereowidth {
  width = 1.25;
  mono = 0.15;
};
processor Hall = reverb {
  room = 0.82;
  damping = 0.35;
  mix = 0.65;
};
processor Plate = reverb {
  room = 0.5;
  damping = 0.5;
  mix = 0.45;
};
processor MasterComp = compressor {
  threshold = -18 dB;
  ratio = 2.4;
  attack = 20 ms;
  release = 220 ms;
  makeup = 10.5 dB;
};
processor MasterLimit = limiter {
  ceiling = -2 dB;
  attack = 5 ms;
  release = 120 ms;
};

bus Space {
  insert Hall;
  gain = -9 dB;
}
bus PlateBus {
  insert Plate;
  gain = -12 dB;
}

let RWhole = rhythm { hit 1 whole };
let R8 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8, hit 1/8
};

let PadFsm = cycle(RWhole, chordNotes("F#m9", F#3, F#5, 5, 0), 52);
let PadD = cycle(RWhole, chordNotes("Dmaj9", D3, D5, 5, 0), 52);
let PadA = cycle(RWhole, chordNotes("A6", A3, A5, 5, 1), 52);
let PadE = cycle(RWhole, chordNotes("E/G#", G#3, G#5, 5, 0), 52);
let Prog4 = sequence(PadFsm, PadD, PadA, PadE);
let Prog8 = repeat(Prog4, 2);
let Prog16 = repeat(Prog8, 2);

let ViolinA = notes span 8 bars {
  C#5 @ 0 for 1/2 vel 92,
  D5 @ 1/2 for 1/4 vel 88,
  C#5 @ 3/4 for 1/4 vel 94,
  A4 @ 1 for 1/2 vel 86,
  F#4 @ 3/2 for 1/2 vel 84,
  G#4 @ 2 for 1/4 vel 88,
  A4 @ 9/4 for 1/4 vel 90,
  B4 @ 5/2 for 1/2 vel 92,
  C#5 @ 3 for 1/2 vel 96,
  E5 @ 7/2 for 1/2 vel 94,
  D5 @ 4 for 1/4 vel 90,
  C#5 @ 17/4 for 1/4 vel 92,
  B4 @ 9/2 for 1/2 vel 88,
  A4 @ 5 for 1/2 vel 84,
  G#4 @ 11/2 for 1/2 vel 82,
  F#4 @ 6 for 1 whole vel 80
};

let ViolaA = notes span 8 bars {
  F#3 @ 0 for 2 whole vel 72,
  E3 @ 2 for 2 whole vel 70,
  D3 @ 4 for 2 whole vel 72,
  C#3 @ 6 for 2 whole vel 70
};

let CelloA = notes span 8 bars {
  F#1 @ 0 for 1/2 vel 94,
  F#2 @ 1/2 for 1/2 vel 86,
  C#2 @ 1 for 1/2 vel 88,
  F#1 @ 3/2 for 1/2 vel 92,
  D2 @ 2 for 1/2 vel 90,
  D3 @ 5/2 for 1/2 vel 82,
  A2 @ 3 for 1/2 vel 86,
  D2 @ 7/2 for 1/2 vel 90,
  A1 @ 4 for 1/2 vel 92,
  A2 @ 9/2 for 1/2 vel 84,
  E2 @ 5 for 1/2 vel 88,
  A1 @ 11/2 for 1/2 vel 90,
  E2 @ 6 for 1/2 vel 88,
  G#2 @ 13/2 for 1/2 vel 84,
  B1 @ 7 for 1/2 vel 90,
  E2 @ 15/2 for 1/2 vel 88
};

let Ensemble = notes span 16 bars {
  F#3 @ 0 for 4 whole vel 54,
  A3 @ 0 for 4 whole vel 52,
  C#4 @ 0 for 4 whole vel 50,
  D3 @ 4 for 4 whole vel 52,
  F#3 @ 4 for 4 whole vel 50,
  A3 @ 4 for 4 whole vel 48,
  A2 @ 8 for 4 whole vel 54,
  C#3 @ 8 for 4 whole vel 50,
  E3 @ 8 for 4 whole vel 48,
  E2 @ 12 for 4 whole vel 52,
  G#2 @ 12 for 4 whole vel 50,
  B2 @ 12 for 4 whole vel 48
};

track Violin {
  asset = ViolinAsset;
  role = melodic;
  gain = -4 dB;
  insert StringsHp;
  insert StringsChorus;
  send 0.24 to Space;
  send 0.12 to PlateBus;
}
track Viola {
  asset = ViolaAsset;
  role = harmony;
  gain = -9 dB;
  insert StringsHp;
  insert StringsWidth;
  send 0.3 to Space;
}
track Cello {
  asset = CelloAsset;
  role = bass;
  gain = -7 dB;
  insert StringsHp;
  insert StringsChorus;
  send 0.2 to Space;
}
track EnsembleTrack {
  asset = EnsembleAsset;
  role = harmony;
  gain = -10 dB;
  insert StringsHp;
  insert StringsChorus;
  insert StringsWidth;
  send 0.36 to Space;
}
track SlowPad {
  asset = SlowPadAsset;
  role = texture;
  gain = -14 dB;
  insert StringsHp;
  send 0.4 to Space;
}

master {
  insert MasterComp;
  insert MasterLimit;
  gain = -0.5 dB;
}

section Showcase(16 bars) {
  clip Violin "Violin A" { play ViolinA; }
  clip Violin "Violin B" at 8 bars { play ViolinA; }
  clip Viola "Viola A" { play repeat(ViolaA, 2); }
  clip Cello "Cello A" { play repeat(CelloA, 2); }
  clip EnsembleTrack "Ensemble" { play Ensemble; }
  clip SlowPad "SlowPad" { play Prog16; }
}

arrangement { play Showcase; }
export wav("bowed-strings-demo.wav");
