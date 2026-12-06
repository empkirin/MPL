// "Drop A/B" - a controlled 60-second comparison at 191 BPM.
//
// A_Dense: 20+ active layers, the "stack everything" drop.
// B_Subtractive: the same lead, drums and bass, but only 9-10 active layers.
//
// Same key, tempo, hook, drum pattern and bass line. The only variable is
// arrangement density. 48 bars total = 60.31 s at 191 BPM.

import "std/harmony.mpl";

project DropAB {
  tempo = 191 bpm;
  meter = 4/4;
  key = C# minor;
}

asset LeadInst = instrument("VitalEmber");
asset Lead2Inst = instrument("VitalSeraph");
asset ArpInst = instrument("VitalCrystal");
asset PadInst = instrument("VitalAurora");
asset ChoirInst = instrument("VitalChoir");
asset BassInst = instrument("VitalRift");
asset StringInst = instrument("StringEnsemble");
asset CelloInst = instrument("Cello");
asset ViolinInst = instrument("Violin");
asset WideSawInst = instrument("WideSaw");
asset PianoInst = instrument("ConcertPiano");
asset FeltPianoInst = instrument("FeltPiano");

asset KickSample = sample("KickBody");
asset ClickSample = sample("KickClick");
asset SnareSample = sample("SnareDesign");
asset ClapSample = sample("ClapDesign");
asset HatSample = sample("HatDesign");
asset OpenHatSample = sample("OpenHat");
asset RideSample = sample("RideCymbal");
asset CrashSample = sample("CrashCymbal");
asset ImpactSample = sample("ImpactHit");
asset RiserSample = sample("RiserDrums");
asset TomSample = sample("TomDesign");

processor PianoHp = biquad { mode = highpass; frequency = 80 Hz; q = 0.7; };
processor PianoEq = biquad { mode = peaking; frequency = 3200 Hz; q = 0.85; gain = 2.4 dB; };
processor PianoChorus = chorus { rate = 0.3 Hz; depth = 0.34; mix = 0.2; };
processor StringHp = biquad { mode = highpass; frequency = 95 Hz; q = 0.7; };
processor StringChorus = chorus { rate = 0.2 Hz; depth = 0.38; mix = 0.26; };
processor StringWidth = stereowidth { width = 1.34; mono = 0.12; };
processor PadPhaser = phaser { rate = 0.14 Hz; depth = 0.8; feedback = 0.42; mix = 0.34; };
processor PadWidth = stereowidth { width = 1.42; mono = 0.18; };
processor ArpFlanger = flanger { rate = 0.23 Hz; depth = 0.7; feedback = 0.42; mix = 0.3; };
processor ArpCrush = bitcrusher { bits = 11; downsample = 2; mix = 0.14; };
processor LeadDrive = drive { drive = 7 dB; tone = 0.68; mix = 0.7; };
processor LeadFilter = biquad { mode = lowpass; frequency = 11000 Hz; q = 0.8; };
processor LeadWidth = stereowidth { width = 1.2; mono = 0.08; };
processor BassDrive = drive { drive = 5.5 dB; tone = 0.36; mix = 0.6; };
processor BassComp = compressor { threshold = -20 dB; ratio = 4.2; attack = 8 ms; release = 100 ms; makeup = 3 dB; };
processor KickEq = biquad { mode = lowshelf; frequency = 72 Hz; q = 0.7; gain = 4.8 dB; };
processor KickComp = compressor { threshold = -16 dB; ratio = 4.5; attack = 2 ms; release = 65 ms; makeup = 3 dB; };
processor SnareHp = biquad { mode = highpass; frequency = 760 Hz; q = 0.75; };
processor HatHp = biquad { mode = highpass; frequency = 5600 Hz; q = 0.7; };
processor RideHp = biquad { mode = highpass; frequency = 3600 Hz; q = 0.65; };
processor TomDrive = drive { drive = 4 dB; tone = 0.55; mix = 0.45; };
processor RiserFilter = biquad { mode = highpass; frequency = 320 Hz; q = 0.7; };
processor Hall = reverb { room = 0.85; damping = 0.3; mix = 0.72; };
processor Echo = pingpong { time = 314 ms; feedback = 0.42; mix = 0.3; };
processor MasterComp = compressor { threshold = -19 dB; ratio = 3.1; attack = 17 ms; release = 210 ms; makeup = 8.5 dB; };
processor MasterWidth = stereowidth { width = 1.13; mono = 0.1; };
processor MasterLimit = limiter { ceiling = -2.5 dB; attack = 5 ms; release = 110 ms; };

bus Space {
  insert Hall;
  gain = -10 dB;
}
bus EchoBus {
  insert Echo;
  gain = -10 dB;
}

let RWhole = rhythm { hit 1 whole };
let R8 = rhythm { hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8 };
let R16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16
};
let RStab = rhythm {
  rest 1/8, hit 1/8, rest 1/8, hit 1/8,
  rest 1/8, hit 1/8, rest 1/8, hit 1/8
};
let R3 = rhythm { hit 3/8 };

// --- harmony ---------------------------------------------------------------
let PadCsm = cycle(RWhole, chordNotes("C#m9", C#3, C#5, 5, 0), 50);
let PadA = cycle(RWhole, chordNotes("Amaj9", A2, A4, 5, 0), 50);
let PadE = cycle(RWhole, chordNotes("E6", E2, E4, 5, 1), 50);
let PadB = cycle(RWhole, chordNotes("B/G#", G#2, G#4, 5, 0), 50);
let PadFsm = cycle(RWhole, chordNotes("F#m9", F#2, F#4, 5, 0), 50);
let PadGs = cycle(RWhole, chordNotes("G#7b9", G#2, G#4, 5, 0), 50);
let PadD = cycle(RWhole, chordNotes("Dmaj7", D3, D5, 5, 0), 50);
let PadB6 = cycle(RWhole, chordNotes("B6", B2, B4, 5, 1), 50);
let Pad8 = sequence(PadCsm, PadA, PadE, PadB, PadFsm, PadGs, PadD, PadB6);
let Pad24 = repeat(Pad8, 3);

let ChoirCsm = cycle(RWhole, chordNotes("C#m9", C#3, C#5, 5, 1), 42);
let ChoirA = cycle(RWhole, chordNotes("Amaj9", A2, A4, 5, 0), 42);
let ChoirE = cycle(RWhole, chordNotes("E6", E2, E4, 5, 1), 42);
let ChoirB = cycle(RWhole, chordNotes("B/G#", G#2, G#4, 5, 0), 42);
let ChoirFsm = cycle(RWhole, chordNotes("F#m9", F#2, F#4, 5, 1), 42);
let ChoirGs = cycle(RWhole, chordNotes("G#7b9", G#2, G#4, 5, 0), 42);
let ChoirD = cycle(RWhole, chordNotes("Dmaj7", D3, D5, 5, 0), 42);
let ChoirB6 = cycle(RWhole, chordNotes("B6", B2, B4, 5, 1), 42);
let Choir8 = sequence(ChoirCsm, ChoirA, ChoirE, ChoirB, ChoirFsm, ChoirGs, ChoirD, ChoirB6);
let Choir24 = repeat(Choir8, 3);

let StrCsm = cycle(RWhole, chordNotes("C#m9", C#2, C#4, 4, 0), 40);
let StrA = cycle(RWhole, chordNotes("Amaj9", A1, A3, 4, 0), 40);
let StrE = cycle(RWhole, chordNotes("E6", E2, E4, 4, 0), 40);
let StrB = cycle(RWhole, chordNotes("B/G#", G#2, G#4, 4, 0), 40);
let StrFsm = cycle(RWhole, chordNotes("F#m9", F#2, F#4, 4, 0), 40);
let StrGs = cycle(RWhole, chordNotes("G#7b9", G#1, G#3, 4, 0), 40);
let StrD = cycle(RWhole, chordNotes("Dmaj7", D2, D4, 4, 0), 40);
let StrB6 = cycle(RWhole, chordNotes("B6", B1, B3, 4, 0), 40);
let Str8 = sequence(StrCsm, StrA, StrE, StrB, StrFsm, StrGs, StrD, StrB6);
let Str24 = repeat(Str8, 3);

let ArpCsm = cycle(R16, chordNotes("C#m9", C#3, C#5, 6, 0), 74);
let ArpA = cycle(R16, chordNotes("Amaj9", A2, A4, 6, 1), 74);
let ArpE = cycle(R16, chordNotes("E6", E2, E4, 6, 1), 74);
let ArpB = cycle(R16, chordNotes("B/G#", G#2, G#4, 6, 0), 74);
let ArpFsm = cycle(R16, chordNotes("F#m9", F#2, F#4, 6, 0), 74);
let ArpGs = cycle(R16, chordNotes("G#7b9", G#2, G#4, 6, 0), 74);
let ArpD = cycle(R16, chordNotes("Dmaj7", D3, D5, 6, 0), 74);
let ArpB6 = cycle(R16, chordNotes("B6", B2, B4, 6, 1), 74);
let Arp8 = sequence(ArpCsm, ArpA, ArpE, ArpB, ArpFsm, ArpGs, ArpD, ArpB6);
let Arp24 = repeat(Arp8, 3);

let StabCsm = cycle(RStab, chordNotes("C#m9", C#3, C#5, 4, 0), 78);
let StabA = cycle(RStab, chordNotes("Amaj9", A2, A4, 4, 0), 78);
let StabE = cycle(RStab, chordNotes("E6", E2, E4, 4, 1), 78);
let StabB = cycle(RStab, chordNotes("B/G#", G#2, G#4, 4, 0), 78);
let StabFsm = cycle(RStab, chordNotes("F#m9", F#2, F#4, 4, 0), 78);
let StabGs = cycle(RStab, chordNotes("G#7b9", G#2, G#4, 4, 0), 78);
let StabD = cycle(RStab, chordNotes("Dmaj7", D3, D5, 4, 0), 78);
let StabB6 = cycle(RStab, chordNotes("B6", B2, B4, 4, 1), 78);
let Stab8 = sequence(StabCsm, StabA, StabE, StabB, StabFsm, StabGs, StabD, StabB6);
let Stab24 = repeat(Stab8, 3);

let P3Csm = cycle(R3, chordNotes("C#m9", C#4, C#6, 7, 0), 70);
let P3A = cycle(R3, chordNotes("Amaj9", A3, A5, 7, 0), 70);
let P3E = cycle(R3, chordNotes("E6", E3, E5, 7, 1), 70);
let P3B = cycle(R3, chordNotes("B/G#", G#3, G#5, 7, 0), 70);
let P3Fsm = cycle(R3, chordNotes("F#m9", F#3, F#5, 7, 0), 70);
let P3Gs = cycle(R3, chordNotes("G#7b9", G#3, G#5, 7, 0), 70);
let P3D = cycle(R3, chordNotes("Dmaj7", D3, D5, 7, 0), 70);
let P3B6 = cycle(R3, chordNotes("B6", B3, B5, 7, 1), 70);
let P3Seq = sequence(P3Csm, P3A, P3E, P3B, P3Fsm, P3Gs, P3D, P3B6);
let Piano3x24 = repeat(P3Seq, 8);

let DropBassCsm = cycle(R8, [C#1, C#1, G#1, C#1, E2, C#1, G#1, B1], 112);
let DropBassA = cycle(R8, [A1, A1, E2, A1, C#2, A1, E2, G#2], 112);
let DropBassE = cycle(R8, [E1, E1, B1, E1, G#2, E1, B1, D#2], 112);
let DropBassB = cycle(R8, [B1, B1, F#2, B1, D#2, B1, F#2, A2], 112);
let DropBassFsm = cycle(R8, [F#1, F#1, C#2, F#1, A2, F#1, C#2, E2], 112);
let DropBassGs = cycle(R8, [G#1, G#1, D#2, G#1, B1, G#1, C#2, D#2], 112);
let DropBassD = cycle(R8, [D2, D2, A2, D2, F#2, D2, A2, C#3], 112);
let DropBassB6 = cycle(R8, [B1, B1, F#2, B1, D#2, B1, F#2, G#2], 112);
let DropBass8 = sequence(DropBassCsm, DropBassA, DropBassE, DropBassB,
                         DropBassFsm, DropBassGs, DropBassD, DropBassB6);
let DropBass24 = repeat(DropBass8, 3);

let Counter4 = notes span 4 bars {
  G#3 @ 0 for 1/2 vel 64,
  F#3 @ 1/2 for 1/2 vel 62,
  E3 @ 1 for 1/2 vel 62,
  B2 @ 3/2 for 1/2 vel 60,
  A2 @ 2 for 1/2 vel 62,
  G#2 @ 5/2 for 1/2 vel 60,
  F#2 @ 3 for 1/2 vel 62,
  E2 @ 7/2 for 1/2 vel 60
};
let Counter8 = repeat(Counter4, 2);
let Counter24 = repeat(Counter4, 6);

// --- hook ------------------------------------------------------------------
let ThemeBQuestion = notes span 4 bars {
  C#6 @ 0 for 1/4 vel 112,
  E6 @ 1/4 for 1/8 vel 106,
  D#6 @ 3/8 for 1/8 vel 108,
  C#6 @ 1/2 for 1/4 vel 112,
  A5 @ 3/4 for 1/4 vel 104,
  G#5 @ 1 for 1/8 vel 102,
  A5 @ 9/8 for 1/8 vel 104,
  B5 @ 5/4 for 1/4 vel 108,
  C#6 @ 3/2 for 1/2 vel 112,
  E6 @ 2 for 1/8 vel 114,
  D#6 @ 17/8 for 1/8 vel 108,
  C#6 @ 9/4 for 1/4 vel 110,
  B5 @ 5/2 for 1/4 vel 104,
  G#5 @ 11/4 for 1/4 vel 100,
  A5 @ 3 for 1/2 vel 104,
  G#5 @ 7/2 for 1/2 vel 100
};
let ThemeBAnswer = notes span 4 bars {
  C#6 @ 0 for 1/4 vel 112,
  E6 @ 1/4 for 1/8 vel 106,
  D#6 @ 3/8 for 1/8 vel 108,
  C#6 @ 1/2 for 1/4 vel 110,
  A5 @ 3/4 for 1/4 vel 104,
  B5 @ 1 for 1/8 vel 104,
  C#6 @ 9/8 for 1/8 vel 106,
  D#6 @ 5/4 for 1/4 vel 110,
  E6 @ 3/2 for 1/2 vel 114,
  F#6 @ 2 for 1/8 vel 116,
  E6 @ 17/8 for 1/8 vel 110,
  D#6 @ 9/4 for 1/4 vel 108,
  C#6 @ 5/2 for 1/4 vel 104,
  B5 @ 11/4 for 1/4 vel 100,
  C#6 @ 3 for 1/2 vel 110,
  G#5 @ 7/2 for 1/4 vel 98,
  B5 @ 15/4 for 1/4 vel 104
};
let ThemeB = sequence(ThemeBQuestion, ThemeBAnswer);

// --- drums -----------------------------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 124,
  C2 @ 3/16 for 1/16 vel 96,
  C2 @ 1/2 for 1/16 vel 118,
  C2 @ 11/16 for 1/16 vel 100,
  C2 @ 7/8 for 1/16 vel 108
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 122,
  C2 @ 1/4 for 1/16 vel 104,
  C2 @ 3/8 for 1/16 vel 92,
  C2 @ 5/8 for 1/16 vel 112,
  C2 @ 3/4 for 1/16 vel 94,
  C2 @ 7/8 for 1/16 vel 106
};
let KickFill = notes span 1 bars {
  C2 @ 0 for 1/16 vel 122,
  C2 @ 1/4 for 1/16 vel 110,
  C2 @ 1/2 for 1/16 vel 118,
  C2 @ 5/8 for 1/16 vel 92,
  C2 @ 3/4 for 1/16 vel 114,
  C2 @ 13/16 for 1/16 vel 102,
  C2 @ 7/8 for 1/16 vel 120
};
let Kick4 = sequence(KickA, KickB, KickA, KickFill);
let Kick24 = repeat(Kick4, 6);

let Click24 = repeat(transpose(Kick4, 24 st), 6);

let SnareA = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 110,
  D2 @ 3/4 for 1/16 vel 102,
  D2 @ 7/8 for 1/32 vel 48
};
let SnareB = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 112,
  D2 @ 5/8 for 1/32 vel 56,
  D2 @ 3/4 for 1/16 vel 106
};
let SnareFill = notes span 1 bars {
  D2 @ 1/2 for 1/16 vel 98,
  D2 @ 9/16 for 1/16 vel 102,
  D2 @ 5/8 for 1/16 vel 106,
  D2 @ 11/16 for 1/16 vel 110,
  D2 @ 3/4 for 1/16 vel 114,
  D2 @ 13/16 for 1/16 vel 118,
  D2 @ 7/8 for 1/16 vel 122
};
let Snare4 = sequence(SnareA, SnareB, SnareA, SnareFill);
let Snare24 = repeat(Snare4, 6);

let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 38, F#5 @ 1/16 for 1/16 vel 27,
  F#5 @ 1/8 for 1/16 vel 34, F#5 @ 3/16 for 1/16 vel 25,
  F#5 @ 1/4 for 1/16 vel 38, F#5 @ 5/16 for 1/16 vel 27,
  F#5 @ 3/8 for 1/16 vel 34, F#5 @ 7/16 for 1/16 vel 25,
  F#5 @ 1/2 for 1/16 vel 40, F#5 @ 9/16 for 1/16 vel 27,
  F#5 @ 5/8 for 1/16 vel 34, F#5 @ 11/16 for 1/16 vel 25,
  F#5 @ 3/4 for 1/16 vel 38, F#5 @ 13/16 for 1/16 vel 27,
  F#5 @ 7/8 for 1/16 vel 34, F#5 @ 15/16 for 1/16 vel 25
};
let HatB = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 34, F#5 @ 1/4 for 1/16 vel 27,
  F#5 @ 1/2 for 1/16 vel 36, F#5 @ 3/4 for 1/16 vel 27
};
let Hat4 = sequence(HatA, HatB, HatA, HatB);
let Hat24 = repeat(Hat4, 6);

let OpenA = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 44,
  D6 @ 3/8 for 1/16 vel 42,
  D6 @ 5/8 for 1/16 vel 46,
  D6 @ 7/8 for 1/16 vel 42
};
let Open24 = repeat(OpenA, 24);

let ClapA = notes span 1 bars {
  D3 @ 1/4 for 1/16 vel 90,
  D3 @ 3/4 for 1/16 vel 86
};
let Clap24 = repeat(ClapA, 24);

let RideA = notes span 1 bars {
  A5 @ 0 for 1/16 vel 40,
  A5 @ 1/8 for 1/16 vel 34,
  A5 @ 1/4 for 1/16 vel 40,
  A5 @ 3/8 for 1/16 vel 34,
  A5 @ 1/2 for 1/16 vel 42,
  A5 @ 5/8 for 1/16 vel 34,
  A5 @ 3/4 for 1/16 vel 40,
  A5 @ 7/8 for 1/16 vel 34
};
let Ride16 = repeat(RideA, 16);

let TomFill = notes span 1 bars {
  A1 @ 1/2 for 1/16 vel 84,
  A1 @ 9/16 for 1/16 vel 88,
  G1 @ 5/8 for 1/16 vel 94,
  G1 @ 11/16 for 1/16 vel 98,
  F1 @ 3/4 for 1/16 vel 104,
  F1 @ 13/16 for 1/16 vel 108,
  E1 @ 7/8 for 1/16 vel 112,
  E1 @ 15/16 for 1/16 vel 118
};
let Tom4 = repeat(TomFill, 4);
let Crash12 = repeat(notes span 4 bars { C6 @ 0 for 1/2 vel 68 }, 3);
let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 126 };
let Riser4 = notes span 4 bars { C6 @ 0 for 4 bars vel 56 };

// --- tracks ----------------------------------------------------------------
track Lead { asset = LeadInst; role = melodic; gain = -6 dB; insert LeadDrive; insert LeadFilter; insert LeadWidth; send 0.25 to EchoBus; send 0.18 to Space; }
track Lead2 { asset = Lead2Inst; role = melodic; gain = -9 dB; insert LeadDrive; insert LeadFilter; send 0.18 to EchoBus; send 0.14 to Space; }
track LeadOct { asset = WideSawInst; role = harmony; gain = -14 dB; insert PianoChorus; send 0.18 to Space; }
track Arp { asset = ArpInst; role = melodic; gain = -12 dB; insert ArpFlanger; insert ArpCrush; send 0.24 to EchoBus; }
track Piano { asset = PianoInst; role = melodic; gain = -7 dB; insert PianoHp; insert PianoEq; insert PianoChorus; send 0.2 to Space; }
track Felt { asset = FeltPianoInst; role = harmony; gain = -12 dB; insert PianoChorus; send 0.25 to Space; }
track Pad { asset = PadInst; role = harmony; gain = -12 dB; insert PadPhaser; insert PadWidth; send 0.34 to Space; }
track Choir { asset = ChoirInst; role = harmony; gain = -13 dB; insert StringWidth; send 0.38 to Space; }
track Strings { asset = StringInst; role = harmony; gain = -10 dB; insert StringHp; insert StringChorus; insert StringWidth; send 0.3 to Space; }
track Cello { asset = CelloInst; role = harmony; gain = -10 dB; insert StringHp; insert StringChorus; send 0.24 to Space; }
track Violin { asset = ViolinInst; role = melodic; gain = -9 dB; insert StringHp; insert StringChorus; send 0.22 to Space; }
track Kick { asset = KickSample; role = percussion; gain = -3 dB; insert KickEq; insert KickComp; }
track Sub { asset = BassInst; role = bass; gain = -4 dB; insert BassComp; sidechain BassComp from Kick; }
track Reese { asset = BassInst; role = bass; gain = -9 dB; insert BassDrive; insert BassComp; sidechain BassComp from Kick; }
track Click { asset = ClickSample; role = percussion; gain = -14 dB; insert HatHp; }
track Snare { asset = SnareSample; role = percussion; gain = -5 dB; insert SnareHp; send 0.16 to Space; }
track Clap { asset = ClapSample; role = percussion; gain = -10 dB; insert SnareHp; send 0.2 to Space; }
track Hats { asset = HatSample; role = percussion; gain = -14 dB; pan = 0.22; insert HatHp; }
track Open { asset = OpenHatSample; role = percussion; gain = -18 dB; pan = -0.2; insert HatHp; }
track Ride { asset = RideSample; role = percussion; gain = -17 dB; pan = 0.18; insert RideHp; send 0.15 to Space; }
track Toms { asset = TomSample; role = percussion; gain = -9 dB; pan = -0.18; insert TomDrive; send 0.18 to Space; }
track Crash { asset = CrashSample; role = percussion; gain = -15 dB; send 0.3 to Space; }
track Impact { asset = ImpactSample; role = percussion; gain = -4 dB; send 0.22 to Space; }
track Riser { asset = RiserSample; role = texture; gain = -15 dB; insert RiserFilter; send 0.2 to Space; }

// --- A: the stacked drop ---------------------------------------------------
section A_Dense(24 bars) {
  clip Impact "A Impact" { play Impact1; }
  clip Crash "A Crash A" { play Crash12; }
  clip Crash "A Crash B" at 12 bars { play Crash12; }
  clip Lead "A Lead" { play repeat(ThemeB, 3); }
  clip Lead2 "A Double" at 8 bars { play repeat(ThemeB, 2); }
  clip LeadOct "A Octave" at 16 bars { play transpose(ThemeB, 12 st); }
  clip Arp "A Arp" { play Arp24; }
  clip Piano "A Piano" { play Arp24; }
  clip Felt "A 3/8" { play Piano3x24; }
  clip Pad "A Pad" { play Pad24; }
  clip Choir "A Choir" { play Choir24; }
  clip Strings "A Strings" { play Str24; }
  clip Cello "A Cello" { play Counter24; }
  clip Sub "A Sub" { play DropBass24; }
  clip Reese "A Reese" { play DropBass24; }
  clip Kick "A Kick" { play Kick24; }
  clip Click "A Click" { play Click24; }
  clip Snare "A Snare" { play Snare24; }
  clip Clap "A Clap" { play Clap24; }
  clip Hats "A Hats" { play Hat24; }
  clip Open "A Open" { play Open24; }
  clip Ride "A Ride" at 8 bars { play Ride16; }
  clip Toms "A Toms" at 20 bars { play Tom4; }
  clip Riser "A Riser" at 20 bars { play Riser4; }
}

// --- B: the same drop after subtraction -------------------------------------
section B_Subtractive(24 bars) {
  clip Impact "B Impact" { play Impact1; }
  clip Lead "B Lead" { play repeat(ThemeB, 3); }
  clip Sub "B Sub" { play DropBass24; }
  clip Kick "B Kick" { play Kick24; }
  clip Snare "B Snare" { play Snare24; }
  clip Hats "B Hats" { play Hat24; }
  clip Open "B Open" { play Open24; }
  clip Violin "B Violin" at 8 bars { play Counter8; }
  clip Strings "B Strings" at 16 bars { play Str8; }
  clip Felt "B Felt" at 16 bars { play Stab8; }
}

arrangement {
  play A_Dense;
  play B_Subtractive;
}

master {
  insert MasterComp;
  insert MasterWidth;
  insert MasterLimit;
  gain = -0.2 dB;
}

export wav("drop-ab.wav");
