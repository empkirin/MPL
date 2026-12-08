// Playbook example 2: one harmony timeline, three readers.
// Check: build\Release\mplc.exe check playbook\examples\02-harmony.mpl

import "std/harmony.mpl";

project HarmonyLab {
  tempo = 112 bpm;
  meter = 4/4;
  key = F# minor;
}

asset Piano = instrument("ConcertPiano");
asset PadAsset = instrument("StringPadSlow");
asset BassAsset = instrument("VitalRift");

// Eight bars: i - VI - iv - V, two bars each.
let H = harmony span 8 whole {
  "F#m9"  @ 0 whole for 2 whole,
  "Dmaj9" @ 2 whole for 2 whole,
  "Bm9"   @ 4 whole for 2 whole,
  "C#7b9" @ 6 whole for 2 whole
};

// One-bar rhythmic patterns.
let Arp = rhythm {
  hit 1/8 accent 2, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8 accent 2, hit 1/8, hit 1/8, hit 1/8
};

let PadR1 = rhythm {
  hit 1/2, hit 1/2
};

let PadR2 = rhythm {
  hit 1/2, hit 1/2, hit 1/2, hit 1/2
};

let BassR = rhythm {
  hit 1/4 accent 2, hit 1/4, hit 1/4, hit 1/4
};

// Each bar reads its chord from H. The voicing is explicit.
let ArpA = sequence(
  arpBarAt(Arp, H, 0 whole, F#3, F#5, 4, 90),
  arpBarAt(Arp, H, 1 whole, F#3, F#5, 4, 92),
  arpBarAt(Arp, H, 2 whole, F#3, F#5, 4, 94),
  arpBarAt(Arp, H, 3 whole, F#3, F#5, 4, 94)
);

let V0 = voicing(chordAt(H, 0 whole), F#3, F#5, 4, 0, 19);
let V1 = voicing(chordAt(H, 2 whole), F#3, F#5, 4, 1, 19);
let V2 = voicing(chordAt(H, 4 whole), F#3, F#5, 4, 1, 19);

// One rhythm per voice, then parallel: this is a chord, not a monophonic line.
fn padOf(r: Rhythm, v: Voicing, velocity: Int) -> Fragment {
  let ps = voicingNotes(v);
  return parallel(
    cycle(r, [ps[0]], velocity),
    cycle(r, [ps[1]], velocity),
    cycle(r, [ps[2]], velocity),
    cycle(r, [ps[3]], velocity)
  );
}

processor Limit = limiter { ceiling = -1 dB; attack = 3 ms; release = 80 ms; };

track Keys { asset = Piano; role = melodic; gain = -3 dB; pan = -0.1; }
track Pad { asset = PadAsset; role = harmony; gain = -12 dB; pan = 0.2; }
track Bass { asset = BassAsset; role = bass; gain = -4 dB; }

master { insert Limit; gain = -2 dB; }

section Intro(2 bars) {
  clip Pad "Pad" { play padOf(PadR2, V0, 60); }
}

section A(4 bars) {
  clip Keys "Arp" { play ArpA; }
  clip Pad "Pad" { play sequence(
    padOf(PadR2, V0, 64),
    padOf(PadR2, V1, 64)
  ); }
  clip Bass "Roots" { play sequence(
    repeat(bassBarAt(BassR, H, 0 whole, F#1, F#2, 1, 88), 2),
    repeat(bassBarAt(BassR, H, 2 whole, F#1, F#2, 1, 90), 2)
  ); }
}

section B(2 bars) {
  clip Keys "Arp" { play sequence(
    arpBarAt(Arp, H, 4 whole, F#3, F#5, 4, 96),
    arpBarAt(Arp, H, 5 whole, F#3, F#5, 4, 98)
  ); }
  clip Pad "Pad" { play padOf(PadR2, V2, 66); }
  clip Bass "Roots" { play repeat(bassBarAt(BassR, H, 4 whole, F#1, F#2, 1, 90), 2); }
}

arrangement {
  play Intro;
  play A;
  play B;
}

export midi("02-harmony.mid");
export wav("02-harmony.wav");

