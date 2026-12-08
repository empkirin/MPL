// Playbook example 3: independent drum roles, a shared bass, and a fill.
// Check: build\Release\mplc.exe check playbook\examples\03-rhythm.mpl

project RhythmLab {
  tempo = 150 bpm;
  meter = 4/4;
  key = F# minor;
}

asset KickAsset = sample("KickBody");
asset SnareAsset = sample("SnareDesign");
asset HatAsset = sample("HatDesign");
asset TomAsset = sample("ImpactHit");
asset BassAsset = instrument("VitalRift");

// One bar each. Rhythm is a value; the pitch is a trigger for the sample.
let KickR = rhythm {
  hit 1/4 accent 3, rest 1/4,
  hit 1/4 accent 2, rest 1/4
};

let SnareR = rhythm {
  rest 1/4, hit 1/4,
  rest 1/4, hit 1/4
};

let HatR = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8, hit 1/8
};

let BassR = rhythm {
  hit 1/8 accent 2, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8, hit 1/8
};

let Kick = cycle(KickR, [C2], 96);
let Snare = cycle(SnareR, [D2], 100);
let Hats = cycle(HatR, [F#2], 58);
let BassLine = cycle(BassR, [F#1, F#1, A1, C#2], 84);

let Fill = notes span 1 whole {
  C2 @ 0 for 1/16 vel 100,
  C2 @ 1/4 for 1/16 vel 96,
  C2 @ 1/2 for 1/16 vel 100,
  C2 @ 3/4 for 1/16 vel 104,
  C2 @ 7/8 for 1/16 vel 110
};

processor Limit = limiter { ceiling = -1 dB; attack = 3 ms; release = 80 ms; };

track KickT { asset = KickAsset; role = percussion; gain = -4 dB; }
track SnareT { asset = SnareAsset; role = percussion; gain = -5 dB; }
track HatT { asset = HatAsset; role = percussion; gain = -14 dB; pan = 0.2; }
track TomT { asset = TomAsset; role = percussion; gain = -8 dB; pan = -0.2; }
track Bass { asset = BassAsset; role = bass; gain = -6 dB; }

master { insert Limit; gain = -2 dB; }

section Intro(2 bars) {
  clip HatT "Hats" { play repeat(Hats, 2); }
}

section A(4 bars) {
  clip KickT "Kick" { play repeat(Kick, 4); }
  clip SnareT "Snare" { play repeat(Snare, 4); }
  clip HatT "Hats" { play repeat(Hats, 4); }
  clip Bass "Bass" { play repeat(BassLine, 4); }
}

section B(2 bars) {
  clip KickT "Kick" { play repeat(Kick, 2); }
  clip SnareT "Snare" { play repeat(Snare, 2); }
  clip HatT "Hats" { play repeat(Hats, 2); }
  clip TomT "Fill" at 1 bars { play Fill; }
  clip Bass "Bass" { play repeat(BassLine, 2); }
}

arrangement {
  play Intro;
  play A;
  play B;
}

export midi("03-rhythm.mid");
export wav("03-rhythm.wav");

