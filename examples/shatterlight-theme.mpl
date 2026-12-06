// "Shatterlight" - 191 BPM experimental artcore theme and development study.
//
// Exact 8-bar theme supplied in the brief:
//   F#5(1) C#6(4) B5(7) G#5(9) A5(12) E#5(15) in 1/16 grid, etc.
//
// 96 bars of 4/4 = 120.63 s. The melody is stated, inverted, fragmented,
// expanded and dissolved; glitch piano / granular pluck / stutter choir share
// the same three-note fragment.

import "std/harmony.mpl";

project Shatterlight {
  tempo = 191 bpm;
  meter = 4/4;
  key = F# minor;
}

asset PianoInst = instrument("ConcertPiano");
asset CrystalInst = instrument("VitalCrystal");
asset PrismInst = instrument("VitalPrism");
asset ChoirInst = instrument("VitalChoir");
asset StringInst = instrument("StringEnsemble");
asset CelloInst = instrument("Cello");
asset PadInst = instrument("VitalAurora");
asset HaloInst = instrument("VitalHalo");
asset SubInst = instrument("VitalAbyss");
asset GrowlInst = instrument("VitalMaw");
asset KickSample = sample("DubstepKick");
asset SnareSample = sample("DubstepSnareClean");
asset ClapSample = sample("ClapDesign");
asset HatSample = sample("HatDesign");
asset OpenSample = sample("OpenHat");
asset RideSample = sample("RideCymbal");
asset CrashSample = sample("CrashCymbal");
asset ImpactSample = sample("ImpactHit");
asset RiserSample = sample("RiserDrums");
asset TomSample = sample("TomDesign");

processor PianoHp = biquad { mode = highpass; frequency = 130 Hz; q = 0.7; };
processor PianoEq = biquad { mode = peaking; frequency = 3200 Hz; q = 0.8; gain = 1.6 dB; };
processor PianoChorus = chorus { rate = 0.3 Hz; depth = 0.3; mix = 0.16; };
processor PianoFilter = biquad { mode = lowpass; frequency = 14000 Hz; q = 0.7; };
processor GlitchTrem = tremolo { rate = 9.5 Hz; depth = 0.62; };
processor GlitchFlanger = flanger { rate = 0.35 Hz; depth = 0.6; feedback = 0.45; mix = 0.28; };
processor GlitchDelay = pingpong { time = 78 ms; feedback = 0.38; mix = 0.2; };
processor GranTrem = tremolo { rate = 13.5 Hz; depth = 0.32; };
processor GranFlanger = flanger { rate = 0.22 Hz; depth = 0.55; feedback = 0.4; mix = 0.24; };
processor GranDelay = pingpong { time = 118 ms; feedback = 0.36; mix = 0.18; };
processor StutterTrem = tremolo { rate = 7.5 Hz; depth = 0.78; };
processor StutterHp = biquad { mode = highpass; frequency = 350 Hz; q = 0.7; };
processor StringHp = biquad { mode = highpass; frequency = 110 Hz; q = 0.7; };
processor StringChorus = chorus { rate = 0.2 Hz; depth = 0.34; mix = 0.2; };
processor StringWidth = stereowidth { width = 1.26; mono = 0.14; };
processor PadPhaser = phaser { rate = 0.12 Hz; depth = 0.7; feedback = 0.34; mix = 0.28; };
processor PadWidth = stereowidth { width = 1.38; mono = 0.2; };
processor BassComp = compressor { threshold = -20 dB; ratio = 3.5; attack = 10 ms; release = 110 ms; makeup = 2.5 dB; };
processor GrowlFilter = biquad { mode = lowpass; frequency = 1600 Hz; q = 0.8; };
processor KickEq = biquad { mode = lowshelf; frequency = 70 Hz; q = 0.7; gain = 4 dB; };
processor KickComp = compressor { threshold = -14 dB; ratio = 4; attack = 1.5 ms; release = 60 ms; makeup = 3 dB; };
processor SnareHp = biquad { mode = highpass; frequency = 120 Hz; q = 0.7; };
processor SnareBody = biquad { mode = peaking; frequency = 240 Hz; q = 0.9; gain = 1.8 dB; };
processor SnareComp = compressor { threshold = -14 dB; ratio = 2.8; attack = 3 ms; release = 90 ms; makeup = 1.5 dB; };
processor HatHp = biquad { mode = highpass; frequency = 6200 Hz; q = 0.7; };
processor HatTone = biquad { mode = highshelf; frequency = 9000 Hz; q = 0.7; gain = -1.2 dB; };
processor RideHp = biquad { mode = highpass; frequency = 4200 Hz; q = 0.65; };
processor RiserFilter = biquad { mode = highpass; frequency = 340 Hz; q = 0.7; };
processor Hall = reverb { room = 0.9; damping = 0.24; mix = 0.72; };
processor Plate = reverb { room = 0.55; damping = 0.45; mix = 0.52; };
processor Echo = pingpong { time = 314 ms; feedback = 0.38; mix = 0.24; };
processor MasterTone = biquad { mode = highshelf; frequency = 8500 Hz; q = 0.7; gain = -1.2 dB; };
processor MasterWarmth = biquad { mode = peaking; frequency = 300 Hz; q = 0.75; gain = 1.0 dB; };
processor MasterComp = compressor { threshold = -20 dB; ratio = 2.2; attack = 26 ms; release = 240 ms; makeup = 7.5 dB; };
processor MasterWidth = stereowidth { width = 1.12; mono = 0.12; };
processor MasterLimit = limiter { ceiling = -4 dB; attack = 5 ms; release = 120 ms; };

bus Space { insert Hall; gain = -10 dB; }
bus PlateBus { insert Plate; gain = -12 dB; }
bus EchoBus { insert Echo; gain = -10 dB; }

let RWhole = rhythm { hit 1 whole };
let R8 = rhythm { hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8 };
let R16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16
};

// --- exact harmony ---------------------------------------------------------
// F#m(add9) | Dmaj9#11 | Bm11 | C#7b9 | F#m9/A | Dmaj9#11 | Bm11 | C#7b9 -> F#m(add9)
let Harmony8 = notes span 8 bars {
  F#2 @ 0 for 1 whole vel 50,
  C#3 @ 0 for 1 whole vel 46,
  A3 @ 0 for 1 whole vel 44,
  G#4 @ 0 for 1 whole vel 42,
  D2 @ 1 for 1 whole vel 50,
  A2 @ 1 for 1 whole vel 46,
  C#3 @ 1 for 1 whole vel 44,
  E3 @ 1 for 1 whole vel 42,
  G#3 @ 1 for 1 whole vel 40,
  B1 @ 2 for 1 whole vel 50,
  F#2 @ 2 for 1 whole vel 46,
  A2 @ 2 for 1 whole vel 44,
  C#3 @ 2 for 1 whole vel 42,
  E3 @ 2 for 1 whole vel 40,
  C#2 @ 3 for 1 whole vel 50,
  G#2 @ 3 for 1 whole vel 46,
  B2 @ 3 for 1 whole vel 44,
  D3 @ 3 for 1 whole vel 42,
  F3 @ 3 for 1 whole vel 40,
  A1 @ 4 for 1 whole vel 50,
  C#3 @ 4 for 1 whole vel 46,
  F#3 @ 4 for 1 whole vel 44,
  G#3 @ 4 for 1 whole vel 42,
  D2 @ 5 for 1 whole vel 50,
  A2 @ 5 for 1 whole vel 46,
  C#3 @ 5 for 1 whole vel 44,
  E3 @ 5 for 1 whole vel 42,
  G#3 @ 5 for 1 whole vel 40,
  B1 @ 6 for 1 whole vel 50,
  F#2 @ 6 for 1 whole vel 46,
  A2 @ 6 for 1 whole vel 44,
  C#3 @ 6 for 1 whole vel 42,
  E3 @ 6 for 1 whole vel 40,
  C#2 @ 7 for 1/2 vel 52,
  G#2 @ 7 for 1/2 vel 46,
  B2 @ 7 for 1/2 vel 44,
  D3 @ 7 for 1/2 vel 42,
  F3 @ 7 for 1/2 vel 40,
  F#2 @ 15/2 for 1/2 vel 52,
  C#3 @ 15/2 for 1/2 vel 46,
  A3 @ 15/2 for 1/2 vel 44,
  G#4 @ 15/2 for 1/2 vel 42
};
let Harmony8Low = transpose(Harmony8, -12 st);
let Bass8 = notes span 8 bars {
  F#1 @ 0 for 1 whole vel 96,
  D1 @ 1 for 1 whole vel 96,
  B1 @ 2 for 1 whole vel 96,
  C#2 @ 3 for 1 whole vel 96,
  A1 @ 4 for 1 whole vel 96,
  D1 @ 5 for 1 whole vel 96,
  B1 @ 6 for 1 whole vel 96,
  C#2 @ 7 for 1/2 vel 98,
  F#1 @ 15/2 for 1/2 vel 98
};

// --- exact theme A ---------------------------------------------------------
let ThemeA = notes span 8 bars {
  // Bar 1: F#5 C#6 B5 G#5 A5 E#5
  F#5 @ 0 for 1/8 vel 96,
  C#6 @ 3/16 for 1/16 vel 83,
  B5 @ 3/8 for 1/8 vel 88,
  G#5 @ 1/2 for 1/8 vel 94,
  A5 @ 11/16 for 1/16 vel 80,
  E#5 @ 7/8 for 1/8 vel 87,
  // Bar 2: F#5 A5 C#6 G#5 F#5 E5
  F#5 @ 1 for 1/8 vel 94,
  A5 @ 5/4 for 1/16 vel 86,
  C#6 @ 11/8 for 1/8 vel 90,
  G#5 @ 25/16 for 1/8 vel 92,
  F#5 @ 27/16 for 1/16 vel 84,
  E5 @ 15/8 for 1/8 vel 82,
  // Bar 3: D5 A5 G#5 F#5 E5 C#5
  D5 @ 2 for 1/8 vel 88,
  A5 @ 35/16 for 1/16 vel 82,
  G#5 @ 19/8 for 1/8 vel 86,
  F#5 @ 5/2 for 1/8 vel 88,
  E5 @ 43/16 for 1/16 vel 80,
  C#5 @ 23/8 for 1/8 vel 78,
  // Bar 4: D5 G#5 F#5 E#5 D5 C#5
  D5 @ 3 for 1/8 vel 86,
  G#5 @ 51/16 for 1/16 vel 84,
  F#5 @ 27/8 for 1/8 vel 88,
  E#5 @ 7/2 for 1/8 vel 90,
  D5 @ 15/4 for 1/16 vel 82,
  C#5 @ 31/8 for 1/8 vel 78,
  // Bar 5: F#5 C#6 B5 G#5 A5 C#6 E6
  F#5 @ 4 for 1/8 vel 96,
  C#6 @ 67/16 for 1/16 vel 84,
  B5 @ 35/8 for 1/8 vel 88,
  G#5 @ 9/2 for 1/8 vel 94,
  A5 @ 75/16 for 1/16 vel 82,
  C#6 @ 77/16 for 1/16 vel 86,
  E6 @ 39/8 for 1/16 vel 90,
  // Bar 6: D6 C#6 A5 G#5 F#5 E5
  D6 @ 5 for 1/8 vel 92,
  C#6 @ 21/4 for 1/16 vel 86,
  A5 @ 43/8 for 1/8 vel 88,
  G#5 @ 89/16 for 1/8 vel 90,
  F#5 @ 91/16 for 1/16 vel 82,
  E5 @ 47/8 for 1/8 vel 80,
  // Bar 7: B5 F#6 E6 C#6 D6 A5
  B5 @ 6 for 1/8 vel 90,
  F#6 @ 99/16 for 1/16 vel 94,
  E6 @ 51/8 for 1/8 vel 92,
  C#6 @ 7 for 1/8 vel 90,
  D6 @ 107/16 for 1/16 vel 86,
  A5 @ 55/8 for 1/8 vel 84,
  // Bar 8: G#5 D6 C#6 B5 G#5 E#5 F#5
  G#5 @ 7 for 1/8 vel 88,
  D6 @ 115/16 for 1/16 vel 90,
  C#6 @ 59/8 for 1/8 vel 88,
  B5 @ 15/2 for 1/8 vel 86,
  G#5 @ 123/16 for 1/16 vel 84,
  E#5 @ 125/16 for 1/16 vel 82,
  F#5 @ 63/8 for 1/8 vel 84
};

// --- development B: interval inversion -------------------------------------
// Inverted around F#5; same rhythm. Then sequenced up a whole tone for bars 5-8.
let ThemeB4 = notes span 4 bars {
  F#5 @ 0 for 1/8 vel 92,
  B4 @ 3/16 for 1/16 vel 80,
  C#5 @ 3/8 for 1/8 vel 86,
  E5 @ 1/2 for 1/8 vel 90,
  D#5 @ 11/16 for 1/16 vel 78,
  G#4 @ 7/8 for 1/8 vel 76,
  F#5 @ 1 for 1/8 vel 92,
  D5 @ 5/4 for 1/16 vel 82,
  B4 @ 11/8 for 1/8 vel 84,
  E5 @ 25/16 for 1/8 vel 88,
  F#5 @ 27/16 for 1/16 vel 80,
  G#5 @ 15/8 for 1/8 vel 86,
  A#5 @ 2 for 1/8 vel 90,
  D#5 @ 35/16 for 1/16 vel 80,
  E5 @ 19/8 for 1/8 vel 86,
  F#5 @ 5/2 for 1/8 vel 90,
  G#5 @ 43/16 for 1/16 vel 82,
  B5 @ 23/8 for 1/8 vel 88,
  A#5 @ 3 for 1/8 vel 86,
  E5 @ 51/16 for 1/16 vel 80,
  F#5 @ 27/8 for 1/8 vel 88,
  G#4 @ 7/2 for 1/8 vel 76,
  A#5 @ 15/4 for 1/16 vel 82,
  B5 @ 31/8 for 1/8 vel 86
};
let ThemeB = sequence(ThemeB4, transpose(ThemeB4, 2 st));

// --- development C: three-note fragmentation -------------------------------
let Fragment1 = notes span 1 bars {
  F#5 @ 0 for 1/32 vel 92,
  C#6 @ 1/32 for 1/32 vel 84,
  B5 @ 1/16 for 1/16 vel 88,
  F#5 @ 1/4 for 1/32 vel 90,
  C#6 @ 9/32 for 1/32 vel 82,
  B5 @ 5/16 for 1/16 vel 86,
  F#5 @ 1/2 for 1/32 vel 94,
  C#6 @ 17/32 for 1/32 vel 86,
  B5 @ 9/16 for 1/16 vel 90,
  F#5 @ 3/4 for 1/32 vel 88,
  C#6 @ 25/32 for 1/32 vel 80,
  B5 @ 13/16 for 1/16 vel 84
};
let ThemeC = repeat(Fragment1, 8);
let FragmentHigh = transpose(Fragment1, 12 st);
let ThemeCHigh = repeat(FragmentHigh, 8);

// --- development D: register expansion -------------------------------------
let ThemeD = transpose(ThemeA, 12 st);

// --- drums -----------------------------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 122,
  C2 @ 3/8 for 1/16 vel 104,
  C2 @ 3/4 for 1/16 vel 112
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 122,
  C2 @ 1/2 for 1/16 vel 116,
  C2 @ 7/8 for 1/16 vel 98
};
let Kick4 = sequence(KickA, KickB, KickA, KickB);
let Kick8 = repeat(Kick4, 2);
let SnareA = notes span 1 bars {
  D2 @ 1/2 for 1/8 vel 120,
  D2 @ 15/16 for 1/32 vel 44
};
let SnareB = notes span 1 bars {
  D2 @ 1/2 for 1/8 vel 120,
  D2 @ 7/8 for 1/32 vel 58
};
let Snare4 = sequence(SnareA, SnareB, SnareA, SnareB);
let Snare8 = repeat(Snare4, 2);
let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 28, F#5 @ 1/16 for 1/16 vel 18,
  F#5 @ 1/8 for 1/16 vel 24, F#5 @ 3/16 for 1/16 vel 16,
  F#5 @ 1/4 for 1/16 vel 28, F#5 @ 5/16 for 1/16 vel 18,
  F#5 @ 3/8 for 1/16 vel 24, F#5 @ 7/16 for 1/16 vel 16,
  F#5 @ 1/2 for 1/16 vel 30, F#5 @ 9/16 for 1/16 vel 18,
  F#5 @ 5/8 for 1/16 vel 24, F#5 @ 11/16 for 1/16 vel 16,
  F#5 @ 3/4 for 1/16 vel 28, F#5 @ 13/16 for 1/16 vel 18,
  F#5 @ 7/8 for 1/16 vel 24, F#5 @ 15/16 for 1/16 vel 16
};
let Hat8 = repeat(HatA, 8);
let OpenA = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 34,
  D6 @ 3/8 for 1/16 vel 32,
  D6 @ 5/8 for 1/16 vel 36,
  D6 @ 7/8 for 1/16 vel 32
};
let Open8 = repeat(OpenA, 8);
let ClapA = notes span 1 bars {
  D3 @ 1/2 for 1/16 vel 78
};
let Clap8 = repeat(ClapA, 8);
let RideA = notes span 1 bars {
  A5 @ 0 for 1/16 vel 32,
  A5 @ 1/4 for 1/16 vel 32,
  A5 @ 1/2 for 1/16 vel 34,
  A5 @ 3/4 for 1/16 vel 32
};
let Ride8 = repeat(RideA, 8);
let Crash4 = notes span 4 bars { C6 @ 0 for 1/2 vel 66 };
let Crash8 = repeat(Crash4, 2);
let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 124 };
let Riser4 = notes span 4 bars { C6 @ 0 for 4 bars vel 52 };
let Riser2 = notes span 2 bars { C6 @ 0 for 2 bars vel 52 };
let Roll4 = notes span 4 bars {
  D2 @ 0 for 1/16 vel 40, D2 @ 1/16 for 1/16 vel 44,
  D2 @ 1/8 for 1/16 vel 48, D2 @ 3/16 for 1/16 vel 52,
  D2 @ 1/4 for 1/16 vel 56, D2 @ 5/16 for 1/16 vel 60,
  D2 @ 3/8 for 1/16 vel 64, D2 @ 7/16 for 1/16 vel 68,
  D2 @ 1/2 for 1/16 vel 72, D2 @ 9/16 for 1/16 vel 76,
  D2 @ 5/8 for 1/16 vel 80, D2 @ 11/16 for 1/16 vel 84,
  D2 @ 3/4 for 1/16 vel 88, D2 @ 13/16 for 1/16 vel 92,
  D2 @ 7/8 for 1/16 vel 96, D2 @ 15/16 for 1/16 vel 100
};
let Tom4 = notes span 4 bars {
  A1 @ 1/2 for 1/16 vel 74, A1 @ 9/16 for 1/16 vel 80,
  G1 @ 5/8 for 1/16 vel 86, G1 @ 11/16 for 1/16 vel 90,
  F1 @ 3/4 for 1/16 vel 94, F1 @ 13/16 for 1/16 vel 98,
  E1 @ 7/8 for 1/16 vel 102, E1 @ 15/16 for 1/16 vel 108
};

// --- tracks ----------------------------------------------------------------
track Piano { asset = PianoInst; role = melodic; gain = -7 dB; insert PianoHp; insert PianoEq; insert PianoChorus; insert PianoFilter; send 0.24 to Space; send 0.16 to PlateBus; }
track Glitch { asset = PianoInst; role = melodic; gain = -13 dB; insert PianoHp; insert GlitchTrem; insert GlitchFlanger; insert GlitchDelay; send 0.2 to Space; }
track Pluck { asset = CrystalInst; role = melodic; gain = -12 dB; insert GranTrem; insert GranFlanger; insert GranDelay; send 0.22 to EchoBus; }
track Stutter { asset = ChoirInst; role = harmony; gain = -16 dB; insert StutterHp; insert StutterTrem; send 0.3 to Space; }
track Strings { asset = StringInst; role = harmony; gain = -11 dB; insert StringHp; insert StringChorus; insert StringWidth; send 0.34 to Space; }
track Cello { asset = CelloInst; role = harmony; gain = -11 dB; insert StringHp; insert StringChorus; send 0.2 to Space; }
track Choir { asset = ChoirInst; role = harmony; gain = -14 dB; insert StringWidth; send 0.4 to Space; }
track Pad { asset = PadInst; role = harmony; gain = -13 dB; insert PadPhaser; insert PadWidth; send 0.36 to Space; }
track Halo { asset = HaloInst; role = melodic; gain = -13 dB; send 0.24 to EchoBus; send 0.32 to Space; }
track Kick { asset = KickSample; role = percussion; gain = -2 dB; insert KickEq; insert KickComp; }
track Sub { asset = SubInst; role = bass; gain = -3 dB; insert BassComp; sidechain BassComp from Kick; }
track Growl { asset = GrowlInst; role = bass; gain = -10 dB; insert GrowlFilter; insert BassComp; sidechain BassComp from Kick; }
track Snare { asset = SnareSample; role = percussion; gain = -4 dB; insert SnareHp; insert SnareBody; insert SnareComp; send 0.12 to PlateBus; }
track Clap { asset = ClapSample; role = percussion; gain = -12 dB; send 0.16 to Space; }
track Hats { asset = HatSample; role = percussion; gain = -16 dB; pan = 0.22; insert HatHp; insert HatTone; }
track Open { asset = OpenSample; role = percussion; gain = -20 dB; pan = -0.2; insert HatHp; insert HatTone; }
track Ride { asset = RideSample; role = percussion; gain = -18 dB; pan = 0.18; insert RideHp; send 0.14 to Space; }
track Crash { asset = CrashSample; role = percussion; gain = -16 dB; send 0.3 to Space; }
track Impact { asset = ImpactSample; role = percussion; gain = -4 dB; send 0.22 to Space; }
track Riser { asset = RiserSample; role = texture; gain = -16 dB; insert RiserFilter; send 0.2 to Space; }
track Toms { asset = TomSample; role = percussion; gain = -11 dB; pan = -0.18; send 0.16 to Space; }

// --- sections --------------------------------------------------------------
// Fragmented memory intro: no drums, isolated theme notes.
section Intro(8 bars) {
  clip Pad "Intro Pad" { play Harmony8; }
  clip Halo "Intro Halo" { play notes span 8 bars {
    F#5 @ 0 for 1/8 vel 54,
    C#6 @ 3/16 for 1/16 vel 48,
    B5 @ 3/8 for 1/8 vel 50,
    G#5 @ 1/2 for 1/8 vel 52,
    A5 @ 11/16 for 1/16 vel 46,
    E#5 @ 7/8 for 1/8 vel 50,
    F#5 @ 3 for 1/8 vel 52,
    C#6 @ 51/16 for 1/16 vel 46,
    B5 @ 27/8 for 1/8 vel 50
  }; }
  clip Pluck "Intro Pluck" at 4 bars { play notes span 4 bars {
    F#5 @ 0 for 1/16 vel 70,
    C#6 @ 3/16 for 1/16 vel 64,
    B5 @ 3/8 for 1/16 vel 66,
    G#5 @ 1/2 for 1/16 vel 68,
    A5 @ 11/16 for 1/16 vel 62,
    E#5 @ 7/8 for 1/16 vel 66
  }; }
  clip Riser "Intro Riser" at 6 bars { play Riser2; }
}

// A1: exact theme on high piano, no drums.
section A1(8 bars) {
  clip Piano "A1 Piano" { play ThemeA; }
  clip Pad "A1 Pad" { play Harmony8; }
  clip Strings "A1 Strings" { play Harmony8Low; }
  clip Cello "A1 Cello" { play Bass8; }
  clip Halo "A1 Halo" { play ThemeA; }
}

// A2: piano + granular pluck doubling, soft pulse.
section A2(8 bars) {
  clip Piano "A2 Piano" { play ThemeA; }
  clip Pluck "A2 Pluck" { play ThemeA; }
  clip Strings "A2 Strings" { play Harmony8Low; }
  clip Pad "A2 Pad" { play Harmony8; }
  clip Sub "A2 Sub" { play Bass8; }
  clip Kick "A2 Kick" { play Kick8; }
  clip Hats "A2 Hats" { play Hat8; }
  clip Open "A2 Open" { play Open8; }
}

// B1: inverted motif on glitch piano.
section B1(8 bars) {
  clip Glitch "B1 Glitch" { play ThemeB; }
  clip Piano "B1 Piano" { play ThemeB; }
  clip Strings "B1 Strings" { play Harmony8Low; }
  clip Pad "B1 Pad" { play Harmony8; }
  clip Sub "B1 Sub" { play Bass8; }
  clip Kick "B1 Kick" { play Kick8; }
  clip Snare "B1 Snare" { play Snare8; }
  clip Hats "B1 Hats" { play Hat8; }
  clip Open "B1 Open" { play Open8; }
}

// B2: inversion sequenced up a whole tone, strings open.
section B2(8 bars) {
  clip Glitch "B2 Glitch" { play ThemeB; }
  clip Piano "B2 Piano" { play transpose(ThemeB, 12 st); }
  clip Strings "B2 Strings" { play Harmony8; }
  clip Choir "B2 Choir" { play Harmony8; }
  clip Sub "B2 Sub" { play Bass8; }
  clip Kick "B2 Kick" { play Kick8; }
  clip Snare "B2 Snare" { play Snare8; }
  clip Hats "B2 Hats" { play Hat8; }
  clip Open "B2 Open" { play Open8; }
  clip Ride "B2 Ride" { play Ride8; }
}

// C1: three-note fragment across glitch piano, granular pluck, stutter choir.
section C1(8 bars) {
  clip Glitch "C1 Glitch" { play ThemeC; }
  clip Pluck "C1 Pluck" { play ThemeCHigh; }
  clip Stutter "C1 Stutter" { play ThemeC; }
  clip Pad "C1 Pad" { play Harmony8; }
  clip Strings "C1 Strings" { play Harmony8Low; }
  clip Halo "C1 Halo" { play ThemeCHigh; }
  clip Riser "C1 Riser" at 4 bars { play Riser4; }
}

// C2: fragment with broken beat and low growl.
section C2(8 bars) {
  clip Glitch "C2 Glitch" { play ThemeC; }
  clip Pluck "C2 Pluck" { play ThemeCHigh; }
  clip Stutter "C2 Stutter" { play ThemeC; }
  clip Strings "C2 Strings" { play Harmony8Low; }
  clip Pad "C2 Pad" { play Harmony8; }
  clip Sub "C2 Sub" { play Bass8; }
  clip Growl "C2 Growl" { play Bass8; }
  clip Kick "C2 Kick" { play Kick8; }
  clip Snare "C2 Snare" { play Snare8; }
  clip Hats "C2 Hats" { play Hat8; }
  clip Open "C2 Open" { play Open8; }
  clip Toms "C2 Toms" at 4 bars { play Tom4; }
}

// Break: no drums; fragments suspended over the cold harmony.
section Break(8 bars) {
  clip Piano "Break Piano" { play transpose(ThemeC, -12 st); }
  clip Glitch "Break Glitch" { play ThemeC; }
  clip Stutter "Break Stutter" { play ThemeC; }
  clip Pad "Break Pad" { play Harmony8; }
  clip Choir "Break Choir" { play Harmony8; }
  clip Strings "Break Strings" { play Harmony8Low; }
  clip Halo "Break Halo" { play ThemeCHigh; }
  clip Riser "Break Riser" at 4 bars { play Riser4; }
}

// D1: expansion, high piano + strings + drums.
section D1(8 bars) {
  clip Piano "D1 Piano" { play ThemeD; }
  clip Pluck "D1 Pluck" { play ThemeD; }
  clip Strings "D1 Strings" { play Harmony8; }
  clip Choir "D1 Choir" { play Harmony8; }
  clip Sub "D1 Sub" { play Bass8; }
  clip Growl "D1 Growl" { play Bass8; }
  clip Kick "D1 Kick" { play Kick8; }
  clip Snare "D1 Snare" { play Snare8; }
  clip Clap "D1 Clap" { play Clap8; }
  clip Hats "D1 Hats" { play Hat8; }
  clip Open "D1 Open" { play Open8; }
  clip Crash "D1 Crash" { play Crash8; }
  clip Ride "D1 Ride" { play Ride8; }
}

// D2: climax, octave piano and full kit.
section D2(8 bars) {
  clip Piano "D2 Piano" { play ThemeD; }
  clip Pluck "D2 Pluck" { play ThemeD; }
  clip Halo "D2 Halo" { play ThemeD; }
  clip Strings "D2 Strings" { play Harmony8; }
  clip Choir "D2 Choir" { play Harmony8; }
  clip Sub "D2 Sub" { play Bass8; }
  clip Growl "D2 Growl" { play Bass8; }
  clip Kick "D2 Kick" { play Kick8; }
  clip Snare "D2 Snare" { play Snare8; }
  clip Clap "D2 Clap" { play Clap8; }
  clip Hats "D2 Hats" { play Hat8; }
  clip Open "D2 Open" { play Open8; }
  clip Crash "D2 Crash" { play Crash8; }
  clip Ride "D2 Ride" { play Ride8; }
  clip Toms "D2 Toms" at 4 bars { play Tom4; }
  clip Impact "D2 Impact" at 7 bars { play Impact1; }
}

// A3: return to exact theme, drums pull back.
section A3(8 bars) {
  clip Piano "A3 Piano" { play ThemeA; }
  clip Glitch "A3 Glitch" { play ThemeA; }
  clip Strings "A3 Strings" { play Harmony8Low; }
  clip Pad "A3 Pad" { play Harmony8; }
  clip Cello "A3 Cello" { play Bass8; }
  clip Kick "A3 Kick" { play Kick8; }
  clip Hats "A3 Hats" { play Hat8; }
}

// Outro: dissolve to piano/strings; end on E# leading tone over C#7b9.
section Outro(8 bars) {
  clip Piano "Outro Piano" { play notes span 8 bars {
    F#5 @ 0 for 1/4 vel 82,
    E#5 @ 1/4 for 1/4 vel 78,
    C#6 @ 1/2 for 1/2 vel 80,
    B5 @ 2 for 1/4 vel 76,
    G#5 @ 9/4 for 1/4 vel 74,
    F#5 @ 5/2 for 1/2 vel 78,
    E#5 @ 4 for 1/4 vel 72,
    C#6 @ 17/4 for 1/4 vel 74,
    B5 @ 9/2 for 1/2 vel 76,
    G#5 @ 6 for 1/4 vel 70,
    E#5 @ 25/4 for 1/4 vel 68,
    F#5 @ 13/2 for 1/2 vel 72
  }; }
  clip Strings "Outro Strings" { play Harmony8Low; }
  clip Choir "Outro Choir" { play Harmony8; }
  clip Pad "Outro Pad" { play Harmony8; }
  clip Halo "Outro Halo" { play notes span 8 bars {
    E#6 @ 0 for 1/2 vel 54,
    F#6 @ 2 for 1/2 vel 50,
    E#6 @ 4 for 1/2 vel 52,
    C#6 @ 6 for 1/2 vel 48
  }; }
}

arrangement {
  play Intro;
  play A1;
  play A2;
  play B1;
  play B2;
  play C1;
  play C2;
  play Break;
  play D1;
  play D2;
  play A3;
  play Outro;
}

master {
  insert MasterTone;
  insert MasterWarmth;
  insert MasterComp;
  insert MasterWidth;
  insert MasterLimit;
  gain = 1.4 dB;
}

export wav("shatterlight.wav");
