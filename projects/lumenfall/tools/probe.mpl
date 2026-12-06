// Syntax probe for the Lumenfall piano-only piece.
// Checks: chordNotes + cycle, 1/16 grid rhythm, clip lanes, 7/8 fragment.

import "std/harmony.mpl";

project Probe {
  tempo = 184 bpm;
  meter = 4/4;
  key = F# minor;
}

asset Piano = instrument("ConcertPiano");
asset Felt = instrument("FeltPiano");

processor ProbeLp = biquad { mode = lowpass; frequency = 2400 Hz; q = 0.7; };
curve Cresc on relative = linear(0.7, 1.0);
curve Shorten on relative = linear(1.0, 0.6);
let R16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16
};
let R3 = rhythm { hit 3/8, hit 3/8, hit 1/4 };

let ArpBar = cycle(R16, chordNotes("F#m9", F#2, F#4, 5, 0), 80);
let ArpBar3 = cycle(R3, chordNotes("F#m9", F#3, F#5, 5, 0), 84);
let SevenBar = notes span 7/8 whole {
  F#4 @ 0 for 3/8 vel 90,
  A4 @ 3/8 for 2/8 vel 82,
  C#5 @ 5/8 for 2/8 vel 86
};

track Lead { asset = Piano; role = melodic; gain = -8 dB; insert ProbeLp; }
track Inner { asset = Felt; role = harmony; gain = -12 dB; pan = -0.2; }

section One(2 bars) {
  clip Lead "Lead" { play sequence(ArpBar, ArpBar3); velocity = Cresc; }
  clip Inner "Inner" { play sequence(SevenBar, SevenBar); gate = Shorten; }
}

arrangement {
  play One;
}

export wav("probe.wav");
