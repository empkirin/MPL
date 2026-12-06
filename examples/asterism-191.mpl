// "Asterism" - another 191 BPM artcore piece, built melody-first.
//
// 136 bars of 4/4 plus 8 bars of 7/8 = 572 quarter-note beats.
// At 191 BPM that is 179.69 s of musical time, before the render tail.
//
// The hook uses the .dsh/skills/artcore-melody-craft grammar:
// a short-short-long cell, a 4-bar question ending on the 5th, a 4-bar answer
// ending on the tonic, an 8-bar drop hook, a 3+2+2 break, and a +2 semitone
// final lift from C# minor to D# minor.

import "std/harmony.mpl";

project Asterism {
  tempo = 191 bpm;
  meter = 4/4;
  key = C# minor;
}

// --- instruments -----------------------------------------------------------
asset VitalPadInst = instrument("VitalAurora");
asset VitalVeilInst = instrument("VitalVeil");
asset VitalLeadInst = instrument("VitalEmber");
asset VitalLead2Inst = instrument("VitalSeraph");
asset VitalPrismInst = instrument("VitalPrism");
asset VitalArpInst = instrument("VitalCrystal");
asset VitalBassInst = instrument("VitalRift");
asset VitalChoirInst = instrument("VitalChoir");
asset VitalDarkInst = instrument("VitalNocturne");
asset VitalBellInst = instrument("VitalHalo");

asset ConcertPianoInst = instrument("ConcertPiano");
asset FeltPianoInst = instrument("FeltPiano");
asset StringInst = instrument("StringEnsemble");
asset CelloInst = instrument("Cello");
asset ViolinInst = instrument("Violin");
asset WideSawInst = instrument("WideSaw");
asset GlassBellInst = instrument("GlassBell");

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

// --- processors ------------------------------------------------------------
processor PianoHp = biquad {
  mode = highpass;
  frequency = 80 Hz;
  q = 0.7;
};
processor PianoEq = biquad {
  mode = peaking;
  frequency = 3200 Hz;
  q = 0.85;
  gain = 2.6 dB;
};
processor PianoChorus = chorus {
  rate = 0.3 Hz;
  depth = 0.34;
  mix = 0.2;
};
processor StringHp = biquad {
  mode = highpass;
  frequency = 95 Hz;
  q = 0.7;
};
processor StringChorus = chorus {
  rate = 0.2 Hz;
  depth = 0.38;
  mix = 0.26;
};
processor StringWidth = stereowidth {
  width = 1.34;
  mono = 0.12;
};
processor StringDuck = compressor {
  threshold = -21 dB;
  ratio = 2.3;
  attack = 20 ms;
  release = 180 ms;
  makeup = 2 dB;
};
processor StringTrem = tremolo {
  rate = 6.6 Hz;
  depth = 0.3;
};
processor PadPhaser = phaser {
  rate = 0.14 Hz;
  depth = 0.8;
  feedback = 0.42;
  mix = 0.34;
};
processor PadWidth = stereowidth {
  width = 1.42;
  mono = 0.18;
};
processor PadDuck = compressor {
  threshold = -22 dB;
  ratio = 2.7;
  attack = 12 ms;
  release = 150 ms;
  makeup = 2.5 dB;
};
processor ArpFlanger = flanger {
  rate = 0.23 Hz;
  depth = 0.7;
  feedback = 0.42;
  mix = 0.3;
};
processor ArpCrush = bitcrusher {
  bits = 11;
  downsample = 2;
  mix = 0.14;
};
processor LeadDrive = drive {
  drive = 7 dB;
  tone = 0.68;
  mix = 0.7;
};
processor LeadFilter = biquad {
  mode = lowpass;
  frequency = 9500 Hz;
  q = 0.8;
};
processor LeadWidth = stereowidth {
  width = 1.2;
  mono = 0.08;
};
processor BassDrive = drive {
  drive = 5.5 dB;
  tone = 0.36;
  mix = 0.6;
};
processor BassComp = compressor {
  threshold = -20 dB;
  ratio = 4.2;
  attack = 8 ms;
  release = 100 ms;
  makeup = 3 dB;
};
processor KickEq = biquad {
  mode = lowshelf;
  frequency = 72 Hz;
  q = 0.7;
  gain = 4.8 dB;
};
processor KickComp = compressor {
  threshold = -16 dB;
  ratio = 4.5;
  attack = 2 ms;
  release = 65 ms;
  makeup = 3 dB;
};
processor SnareHp = biquad {
  mode = highpass;
  frequency = 760 Hz;
  q = 0.75;
};
processor HatHp = biquad {
  mode = highpass;
  frequency = 5600 Hz;
  q = 0.7;
};
processor RideHp = biquad {
  mode = highpass;
  frequency = 3600 Hz;
  q = 0.65;
};
processor TomDrive = drive {
  drive = 4 dB;
  tone = 0.55;
  mix = 0.45;
};
processor RiserFilter = biquad {
  mode = highpass;
  frequency = 320 Hz;
  q = 0.7;
};
processor Hall = reverb {
  room = 0.85;
  damping = 0.3;
  mix = 0.72;
};
processor Plate = reverb {
  room = 0.52;
  damping = 0.48;
  mix = 0.55;
};
processor Echo = pingpong {
  time = 314 ms;
  feedback = 0.42;
  mix = 0.3;
};
processor MasterComp = compressor {
  threshold = -19 dB;
  ratio = 3.1;
  attack = 17 ms;
  release = 210 ms;
  makeup = 9.5 dB;
};
processor MasterWidth = stereowidth {
  width = 1.13;
  mono = 0.1;
};
processor MasterLimit = limiter {
  ceiling = -2.5 dB;
  attack = 5 ms;
  release = 110 ms;
};

bus Space {
  insert Hall;
  gain = -10 dB;
}
bus PlateBus {
  insert Plate;
  gain = -12 dB;
}
bus EchoBus {
  insert Echo;
  gain = -10 dB;
}

// --- rhythmic atoms --------------------------------------------------------
let RWhole = rhythm { hit 1 whole };
let R8 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8, hit 1/8
};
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
let R7 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8
};
let R7Long = rhythm { hit 7/8 };
let R7Bass = rhythm { hit 3/8, rest 1/8, hit 3/8 };

// --- harmony: C# minor -----------------------------------------------------
let PadCsm = cycle(RWhole, chordNotes("C#m9", C#3, C#5, 5, 0), 50);
let PadA = cycle(RWhole, chordNotes("Amaj9", A2, A4, 5, 0), 50);
let PadE = cycle(RWhole, chordNotes("E6", E2, E4, 5, 1), 50);
let PadB = cycle(RWhole, chordNotes("B/G#", G#2, G#4, 5, 0), 50);
let PadFsm = cycle(RWhole, chordNotes("F#m9", F#2, F#4, 5, 0), 50);
let PadGs = cycle(RWhole, chordNotes("G#7b9", G#2, G#4, 5, 0), 50);
let PadD = cycle(RWhole, chordNotes("Dmaj7", D3, D5, 5, 0), 50);
let PadB6 = cycle(RWhole, chordNotes("B6", B2, B4, 5, 1), 50);
let Pad8 = sequence(PadCsm, PadA, PadE, PadB, PadFsm, PadGs, PadD, PadB6);
let Pad4 = sequence(PadCsm, PadA, PadE, PadB);
let Pad16 = repeat(Pad8, 2);
let Pad24 = repeat(Pad8, 3);

let ChoirCsm = cycle(RWhole, chordNotes("C#m9", C#3, C#5, 5, 1), 42);
let ChoirA = cycle(RWhole, chordNotes("Amaj9", A2, A4, 5, 0), 42);
let ChoirE = cycle(RWhole, chordNotes("E6", E2, E4, 5, 1), 42);
let ChoirB = cycle(RWhole, chordNotes("B/G#", G#2, G#4, 5, 0), 42);
let ChoirFsm = cycle(RWhole, chordNotes("F#m9", F#2, F#4, 5, 1), 42);
let ChoirGs = cycle(RWhole, chordNotes("G#7b9", G#2, G#4, 5, 0), 42);
let ChoirD = cycle(RWhole, chordNotes("Dmaj7", D3, D5, 5, 0), 42);
let ChoirB6 = cycle(RWhole, chordNotes("B6", B2, B4, 5, 1), 42);
let Choir8 = sequence(ChoirCsm, ChoirA, ChoirE, ChoirB, ChoirFsm, ChoirGs,
                      ChoirD, ChoirB6);
let Choir16 = repeat(Choir8, 2);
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
let Str16 = repeat(Str8, 2);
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
let Arp16 = repeat(Arp8, 2);
let Arp24 = repeat(Arp8, 3);

let StabCsm = cycle(RStab, chordNotes("C#m9", C#3, C#5, 4, 0), 78);
let StabA = cycle(RStab, chordNotes("Amaj9", A2, A4, 4, 0), 78);
let StabE = cycle(RStab, chordNotes("E6", E2, E4, 4, 1), 78);
let StabB = cycle(RStab, chordNotes("B/G#", G#2, G#4, 4, 0), 78);
let StabFsm = cycle(RStab, chordNotes("F#m9", F#2, F#4, 4, 0), 78);
let StabGs = cycle(RStab, chordNotes("G#7b9", G#2, G#4, 4, 0), 78);
let StabD = cycle(RStab, chordNotes("Dmaj7", D3, D5, 4, 0), 78);
let StabB6 = cycle(RStab, chordNotes("B6", B2, B4, 4, 1), 78);
let Stab8 = sequence(StabCsm, StabA, StabE, StabB, StabFsm, StabGs,
                     StabD, StabB6);
let Stab16 = repeat(Stab8, 2);
let Stab24 = repeat(Stab8, 3);

let BassCsm = cycle(R8, chordNotes("C#m9", C#1, C#2, 3, 0), 106);
let BassA = cycle(R8, chordNotes("Amaj9", A1, A2, 3, 0), 106);
let BassE = cycle(R8, chordNotes("E6", E1, E2, 3, 0), 106);
let BassB = cycle(R8, chordNotes("B/G#", B1, B2, 3, 0), 106);
let BassFsm = cycle(R8, chordNotes("F#m9", F#1, F#2, 3, 0), 106);
let BassGs = cycle(R8, chordNotes("G#7b9", G#1, G#2, 3, 0), 106);
let BassD = cycle(R8, chordNotes("Dmaj7", D2, D3, 3, 0), 106);
let BassB6 = cycle(R8, chordNotes("B6", B1, B2, 3, 0), 106);
let Bass8 = sequence(BassCsm, BassA, BassE, BassB, BassFsm, BassGs,
                     BassD, BassB6);
let Bass16 = repeat(Bass8, 2);
let Bass24 = repeat(Bass8, 3);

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
let DropBass16 = repeat(DropBass8, 2);
let DropBass24 = repeat(DropBass8, 3);

// --- 3/8 piano cell --------------------------------------------------------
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

// --- harmony: 7/8 break ----------------------------------------------------
let Pad7A = cycle(R7Long, chordNotes("Amaj9", A2, A4, 5, 0), 50);
let Pad7Fsm = cycle(R7Long, chordNotes("F#m9", F#2, F#4, 5, 0), 50);
let Pad7D = cycle(R7Long, chordNotes("Dmaj7", D3, D5, 5, 0), 50);
let Pad7Gs = cycle(R7Long, chordNotes("G#7b9", G#2, G#4, 5, 0), 50);
let Pad7x8 = sequence(repeat(Pad7A, 2), repeat(Pad7Fsm, 2),
                      repeat(Pad7D, 2), repeat(Pad7Gs, 2));

let Choir7A = cycle(R7Long, chordNotes("Amaj9", A3, A5, 4, 0), 44);
let Choir7Fsm = cycle(R7Long, chordNotes("F#m9", F#3, F#5, 4, 0), 44);
let Choir7D = cycle(R7Long, chordNotes("Dmaj7", D3, D5, 4, 0), 44);
let Choir7Gs = cycle(R7Long, chordNotes("G#7b9", G#3, G#5, 4, 0), 44);
let Choir7x8 = sequence(repeat(Choir7A, 2), repeat(Choir7Fsm, 2),
                        repeat(Choir7D, 2), repeat(Choir7Gs, 2));

let P7A = cycle(R7, chordNotes("Amaj9", A3, A5, 7, 0), 72);
let P7Fsm = cycle(R7, chordNotes("F#m9", F#3, F#5, 7, 0), 72);
let P7D = cycle(R7, chordNotes("Dmaj7", D3, D5, 7, 0), 72);
let P7Gs = cycle(R7, chordNotes("G#7b9", G#3, G#5, 7, 0), 72);
let Piano7x8 = sequence(repeat(P7A, 2), repeat(P7Fsm, 2),
                        repeat(P7D, 2), repeat(P7Gs, 2));

let Bass7A = cycle(R7Bass, chordNotes("Amaj9", A1, A2, 2, 0), 104);
let Bass7Fsm = cycle(R7Bass, chordNotes("F#m9", F#1, F#2, 2, 0), 104);
let Bass7D = cycle(R7Bass, chordNotes("Dmaj7", D2, D3, 2, 0), 104);
let Bass7Gs = cycle(R7Bass, chordNotes("G#7b9", G#1, G#2, 2, 0), 104);
let Bass7x8 = sequence(repeat(Bass7A, 2), repeat(Bass7Fsm, 2),
                       repeat(Bass7D, 2), repeat(Bass7Gs, 2));

// --- harmony: D# minor final lift ------------------------------------------
let LiftDsm = cycle(RWhole, chordNotes("D#m9", D#3, D#5, 5, 0), 52);
let LiftB = cycle(RWhole, chordNotes("Bmaj9", B2, B4, 5, 0), 52);
let LiftFs = cycle(RWhole, chordNotes("F#6", F#2, F#4, 5, 1), 52);
let LiftCs = cycle(RWhole, chordNotes("C#/G#", G#2, G#4, 5, 0), 52);
let LiftPad4 = sequence(LiftDsm, LiftB, LiftFs, LiftCs);
let LiftPad8 = repeat(LiftPad4, 2);
let LiftChoir4 = sequence(
    cycle(RWhole, chordNotes("D#m9", D#3, D#5, 5, 1), 44),
    cycle(RWhole, chordNotes("Bmaj9", B2, B4, 5, 1), 44),
    cycle(RWhole, chordNotes("F#6", F#2, F#4, 5, 0), 44),
    cycle(RWhole, chordNotes("C#/G#", G#2, G#4, 5, 0), 44));
let LiftChoir8 = repeat(LiftChoir4, 2);
let LiftStr4 = sequence(
    cycle(RWhole, chordNotes("D#m9", D#2, D#4, 4, 0), 42),
    cycle(RWhole, chordNotes("Bmaj9", B1, B3, 4, 0), 42),
    cycle(RWhole, chordNotes("F#6", F#1, F#3, 4, 0), 42),
    cycle(RWhole, chordNotes("C#/G#", G#2, G#4, 4, 0), 42));
let LiftStr8 = repeat(LiftStr4, 2);
let LiftArp4 = sequence(
    cycle(R16, chordNotes("D#m9", D#3, D#5, 6, 0), 76),
    cycle(R16, chordNotes("Bmaj9", B2, B4, 6, 1), 76),
    cycle(R16, chordNotes("F#6", F#2, F#4, 6, 1), 76),
    cycle(R16, chordNotes("C#/G#", G#2, G#4, 6, 0), 76));
let LiftArp8 = repeat(LiftArp4, 2);
let LiftStab4 = sequence(
    cycle(RStab, chordNotes("D#m9", D#3, D#5, 4, 0), 80),
    cycle(RStab, chordNotes("Bmaj9", B2, B4, 4, 1), 80),
    cycle(RStab, chordNotes("F#6", F#2, F#4, 4, 0), 80),
    cycle(RStab, chordNotes("C#/G#", G#2, G#4, 4, 1), 80));
let LiftStab8 = repeat(LiftStab4, 2);
let LiftBass4 = sequence(
    cycle(R8, chordNotes("D#m9", D#1, D#2, 3, 0), 108),
    cycle(R8, chordNotes("Bmaj9", B1, B2, 3, 0), 108),
    cycle(R8, chordNotes("F#6", F#1, F#2, 3, 0), 108),
    cycle(R8, chordNotes("C#/G#", C#2, C#3, 3, 0), 108));
let LiftBass8 = repeat(LiftBass4, 2);
let LiftDropBass4 = sequence(
    cycle(R8, [D#1, D#1, A#1, D#1, F#2, D#1, A#1, C#2], 112),
    cycle(R8, [B1, B1, F#2, B1, D#2, B1, F#2, A2], 112),
    cycle(R8, [F#1, F#1, C#2, F#1, A2, F#1, C#2, E2], 112),
    cycle(R8, [C#2, C#2, G#2, C#2, F2, C#2, G#2, B2], 112));
let LiftDropBass8 = repeat(LiftDropBass4, 2);

// --- themes ----------------------------------------------------------------
let ThemeAQuestion = notes span 4 bars {
  C#5 @ 0 for 1/8 vel 104,
  E5 @ 1/8 for 1/8 vel 96,
  D#5 @ 1/4 for 1/4 vel 100,
  C#5 @ 1/2 for 1/4 vel 94,
  G#4 @ 3/4 for 1/4 vel 90,
  A4 @ 1 for 1/8 vel 92,
  B4 @ 9/8 for 1/8 vel 94,
  C#5 @ 5/4 for 1/4 vel 98,
  E5 @ 3/2 for 1/2 vel 100,
  F#5 @ 2 for 1/8 vel 102,
  E5 @ 17/8 for 1/8 vel 96,
  D#5 @ 9/4 for 1/4 vel 98,
  C#5 @ 5/2 for 1/4 vel 94,
  B4 @ 11/4 for 1/4 vel 90,
  G#4 @ 3 for 1/2 vel 88,
  A4 @ 7/2 for 1/4 vel 90,
  G#4 @ 15/4 for 1/4 vel 86
};
let ThemeAAnswer = notes span 4 bars {
  C#5 @ 0 for 1/8 vel 102,
  E5 @ 1/8 for 1/8 vel 96,
  D#5 @ 1/4 for 1/4 vel 100,
  C#5 @ 1/2 for 1/4 vel 94,
  A4 @ 3/4 for 1/4 vel 90,
  G#4 @ 1 for 1/8 vel 90,
  A4 @ 9/8 for 1/8 vel 92,
  B4 @ 5/4 for 1/4 vel 96,
  C#5 @ 3/2 for 1/2 vel 100,
  D#5 @ 2 for 1/8 vel 102,
  F#5 @ 17/8 for 1/8 vel 104,
  E5 @ 9/4 for 1/4 vel 100,
  C#5 @ 5/2 for 1/4 vel 96,
  B4 @ 11/4 for 1/4 vel 92,
  C#5 @ 3 for 1/2 vel 100,
  G#4 @ 7/2 for 1/4 vel 88,
  C#5 @ 15/4 for 1/4 vel 96
};
let ThemeA = sequence(ThemeAQuestion, ThemeAAnswer);
let ThemeA2 = diatonicTranspose(ThemeA, 2);
let ThemeAOct = transpose(ThemeA, 12 st);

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
let ThemeB2 = diatonicTranspose(ThemeB, -2);
let ThemeBOct = transpose(ThemeB, 12 st);
let FinalTheme = transpose(ThemeB, 2 st);

let ThemeC = notes span 7/2 whole {
  C#5 @ 0 for 3/8 vel 96,
  D#5 @ 3/8 for 2/8 vel 92,
  E5 @ 5/8 for 2/8 vel 94,
  G#5 @ 7/8 for 3/8 vel 100,
  F#5 @ 10/8 for 2/8 vel 96,
  E5 @ 12/8 for 2/8 vel 94,
  D#5 @ 14/8 for 3/8 vel 92,
  C#5 @ 17/8 for 2/8 vel 90,
  B4 @ 19/8 for 2/8 vel 88,
  G#4 @ 21/8 for 7/8 vel 92
};
let ThemeC2 = notes span 7/2 whole {
  E5 @ 0 for 2/8 vel 94,
  G#5 @ 2/8 for 2/8 vel 98,
  C#6 @ 4/8 for 3/8 vel 102,
  B5 @ 7/8 for 2/8 vel 96,
  G#5 @ 9/8 for 2/8 vel 94,
  E5 @ 11/8 for 3/8 vel 92,
  D#5 @ 14/8 for 2/8 vel 90,
  C#5 @ 16/8 for 2/8 vel 88,
  B4 @ 18/8 for 3/8 vel 90,
  G#4 @ 21/8 for 7/8 vel 84
};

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
let Counter16 = repeat(Counter4, 4);
let Counter24 = repeat(Counter4, 6);
let LiftCounter8 = transpose(Counter8, 2 st);

// --- drums: 4/4 ------------------------------------------------------------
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
let KickC = notes span 1 bars {
  C2 @ 0 for 1/16 vel 114,
  C2 @ 1/2 for 1/16 vel 102
};
let Kick4 = sequence(KickA, KickB, KickA, KickFill);
let Kick8 = repeat(Kick4, 2);
let Kick16 = repeat(Kick4, 4);
let Kick24 = repeat(Kick4, 6);
let HalfKick8 = repeat(KickC, 8);

let Click4 = transpose(Kick4, 24 st);
let Click16 = repeat(Click4, 4);
let Click24 = repeat(Click4, 6);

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
let Snare8 = repeat(Snare4, 2);
let Snare16 = repeat(Snare4, 4);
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
let Hat8 = repeat(Hat4, 2);
let Hat16 = repeat(Hat4, 4);
let Hat24 = repeat(Hat4, 6);

let OpenA = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 44,
  D6 @ 3/8 for 1/16 vel 42,
  D6 @ 5/8 for 1/16 vel 46,
  D6 @ 7/8 for 1/16 vel 42
};
let Open4 = repeat(OpenA, 4);
let Open8 = repeat(Open4, 2);
let Open16 = repeat(Open4, 4);
let Open24 = repeat(Open4, 6);

let ClapA = notes span 1 bars {
  D3 @ 1/4 for 1/16 vel 90,
  D3 @ 3/4 for 1/16 vel 86
};
let Clap4 = repeat(ClapA, 4);
let Clap8 = repeat(Clap4, 2);
let Clap16 = repeat(Clap4, 4);
let Clap24 = repeat(Clap4, 6);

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
let Ride8 = repeat(RideA, 8);
let Ride16 = repeat(RideA, 16);
let Ride20 = repeat(RideA, 20);

let Crash4 = notes span 4 bars { C6 @ 0 for 1/2 vel 68 };
let Crash8 = repeat(Crash4, 2);
let Crash12 = repeat(Crash4, 3);
let Crash16 = repeat(Crash4, 4);
let Crash24 = repeat(Crash4, 6);

let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 126 };
let Riser2 = notes span 2 bars { C6 @ 0 for 2 bars vel 54 };
let Riser4 = notes span 4 bars { C6 @ 0 for 4 bars vel 56 };
let Riser8 = repeat(Riser4, 2);

let Roll1 = notes span 1 bars {
  D2 @ 0 for 1/16 vel 46, D2 @ 1/16 for 1/16 vel 50,
  D2 @ 1/8 for 1/16 vel 54, D2 @ 3/16 for 1/16 vel 58,
  D2 @ 1/4 for 1/16 vel 64, D2 @ 5/16 for 1/16 vel 68,
  D2 @ 3/8 for 1/16 vel 72, D2 @ 7/16 for 1/16 vel 76,
  D2 @ 1/2 for 1/16 vel 80, D2 @ 9/16 for 1/16 vel 84,
  D2 @ 5/8 for 1/16 vel 88, D2 @ 11/16 for 1/16 vel 92,
  D2 @ 3/4 for 1/16 vel 96, D2 @ 13/16 for 1/16 vel 100,
  D2 @ 7/8 for 1/16 vel 104, D2 @ 15/16 for 1/16 vel 108
};
let Roll4 = repeat(Roll1, 4);
let Roll8 = repeat(Roll1, 8);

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

// --- drums: 7/8 ------------------------------------------------------------
let Kick7 = notes span 7/8 whole {
  C2 @ 0 for 1/16 vel 108,
  C2 @ 3/8 for 1/16 vel 92,
  C2 @ 5/8 for 1/16 vel 86
};
let Snare7 = notes span 7/8 whole {
  D2 @ 1/8 for 1/16 vel 44,
  D2 @ 4/8 for 1/16 vel 52,
  D2 @ 6/8 for 1/16 vel 38
};
let Hat7 = notes span 7/8 whole {
  F#5 @ 0 for 1/16 vel 30,
  F#5 @ 1/8 for 1/16 vel 22,
  F#5 @ 2/8 for 1/16 vel 28,
  F#5 @ 3/8 for 1/16 vel 22,
  F#5 @ 4/8 for 1/16 vel 30,
  F#5 @ 5/8 for 1/16 vel 22,
  F#5 @ 6/8 for 1/16 vel 26
};
let Tom7 = notes span 7/8 whole {
  A1 @ 3/8 for 1/16 vel 78,
  G1 @ 5/8 for 1/16 vel 92
};
let Impact7 = notes span 7/8 whole { C1 @ 0 for 1/2 vel 122 };
let Riser7 = notes span 7/2 whole { C6 @ 0 for 7/2 whole vel 54 };

// --- long spans ------------------------------------------------------------
let Drone8 = notes span 8 bars {
  C#1 @ 0 for 8 bars vel 44,
  G#1 @ 0 for 8 bars vel 38
};
let Drone7 = notes span 7 whole {
  A1 @ 0 for 7 whole vel 42,
  E2 @ 0 for 7 whole vel 34
};
let FinalPad16 = sequence(Pad8, LiftPad8);
let FinalChoir16 = sequence(Choir8, LiftChoir8);
let FinalStr16 = sequence(Str8, LiftStr8);
let FinalArp16 = sequence(Arp8, LiftArp8);
let FinalStab16 = sequence(Stab8, LiftStab8);
let FinalBass16 = sequence(Bass8, LiftBass8);
let FinalLead = sequence(ThemeB, FinalTheme);
let FinalLeadOct = transpose(FinalLead, 12 st);
let FinalCounter16 = sequence(Counter8, LiftCounter8);
let FinalHalo = sequence(ThemeAOct, transpose(ThemeAOct, 2 st));
let OutroPad4 = sequence(PadCsm, PadA, PadE, PadCsm);
let OutroPad8 = repeat(OutroPad4, 2);
let OutroChoir4 = sequence(ChoirCsm, ChoirA, ChoirE, ChoirCsm);
let OutroChoir8 = repeat(OutroChoir4, 2);
let OutroBass4 = sequence(BassCsm, BassA, BassE, BassCsm);
let OutroBass8 = repeat(OutroBass4, 2);
let OutroPiano = sequence(ThemeAQuestion, ThemeAAnswer);

// --- tracks ----------------------------------------------------------------
track Kick {
  asset = KickSample;
  role = percussion;
  gain = -3 dB;
  insert KickEq;
  insert KickComp;
}
track Click {
  asset = ClickSample;
  role = percussion;
  gain = -14 dB;
  insert HatHp;
}
track Snare {
  asset = SnareSample;
  role = percussion;
  gain = -5 dB;
  insert SnareHp;
  send 0.16 to Space;
}
track Clap {
  asset = ClapSample;
  role = percussion;
  gain = -10 dB;
  insert SnareHp;
  send 0.2 to Space;
}
track Hats {
  asset = HatSample;
  role = percussion;
  gain = -14 dB;
  pan = 0.22;
  insert HatHp;
}
track Open {
  asset = OpenHatSample;
  role = percussion;
  gain = -18 dB;
  pan = -0.2;
  insert HatHp;
}
track Ride {
  asset = RideSample;
  role = percussion;
  gain = -17 dB;
  pan = 0.18;
  insert RideHp;
  send 0.15 to Space;
}
track Crash {
  asset = CrashSample;
  role = percussion;
  gain = -15 dB;
  send 0.3 to Space;
}
track Impact {
  asset = ImpactSample;
  role = percussion;
  gain = -4 dB;
  send 0.22 to Space;
}
track Riser {
  asset = RiserSample;
  role = texture;
  gain = -15 dB;
  insert RiserFilter;
  send 0.2 to Space;
}
track Toms {
  asset = TomSample;
  role = percussion;
  gain = -9 dB;
  pan = -0.18;
  insert TomDrive;
  send 0.18 to Space;
}
track Sub {
  asset = VitalBassInst;
  role = bass;
  gain = -4 dB;
  insert BassComp;
  sidechain BassComp from Kick;
}
track Reese {
  asset = VitalBassInst;
  role = bass;
  gain = -9 dB;
  insert BassDrive;
  insert BassComp;
  sidechain BassComp from Kick;
}
track Piano {
  asset = ConcertPianoInst;
  role = melodic;
  gain = -6 dB;
  insert PianoHp;
  insert PianoEq;
  insert PianoChorus;
  send 0.2 to Space;
  send 0.12 to PlateBus;
}
track Felt {
  asset = FeltPianoInst;
  role = harmony;
  gain = -11 dB;
  insert PianoChorus;
  send 0.25 to Space;
}
track Glass {
  asset = GlassBellInst;
  role = texture;
  gain = -17 dB;
  send 0.32 to Space;
}
track Strings {
  asset = StringInst;
  role = harmony;
  gain = -10 dB;
  insert StringHp;
  insert StringChorus;
  insert StringWidth;
  insert StringDuck;
  sidechain StringDuck from Kick;
  send 0.3 to Space;
}
track Cello {
  asset = CelloInst;
  role = harmony;
  gain = -10 dB;
  insert StringHp;
  insert StringChorus;
  send 0.24 to Space;
}
track Violin {
  asset = ViolinInst;
  role = melodic;
  gain = -8 dB;
  insert StringHp;
  insert StringChorus;
  send 0.22 to Space;
  send 0.14 to PlateBus;
}
track Lead {
  asset = VitalLeadInst;
  role = melodic;
  gain = -6 dB;
  insert LeadDrive;
  insert LeadFilter;
  insert LeadWidth;
  send 0.25 to EchoBus;
  send 0.18 to Space;
}
track Lead2 {
  asset = VitalLead2Inst;
  role = melodic;
  gain = -8 dB;
  insert LeadDrive;
  insert LeadFilter;
  insert LeadWidth;
  send 0.2 to EchoBus;
  send 0.16 to Space;
}
track LeadOct {
  asset = WideSawInst;
  role = harmony;
  gain = -13 dB;
  insert PianoChorus;
  send 0.2 to Space;
}
track Arp {
  asset = VitalArpInst;
  role = melodic;
  gain = -10 dB;
  insert ArpFlanger;
  insert ArpCrush;
  send 0.28 to EchoBus;
  send 0.16 to Space;
}
track Pad {
  asset = VitalPadInst;
  role = harmony;
  gain = -11 dB;
  insert PadPhaser;
  insert PadWidth;
  insert PadDuck;
  sidechain PadDuck from Kick;
  send 0.36 to Space;
}
track Veil {
  asset = VitalVeilInst;
  role = texture;
  gain = -14 dB;
  insert PadWidth;
  send 0.42 to Space;
}
track Choir {
  asset = VitalChoirInst;
  role = harmony;
  gain = -12 dB;
  insert StringWidth;
  send 0.4 to Space;
}
track Nocturne {
  asset = VitalDarkInst;
  role = texture;
  gain = -14 dB;
  insert PadWidth;
  send 0.45 to Space;
}
track Halo {
  asset = VitalBellInst;
  role = melodic;
  gain = -10 dB;
  send 0.24 to EchoBus;
  send 0.3 to Space;
}

let FinalDropBass16 = sequence(DropBass8, LiftDropBass8);

section Intro(8 bars) {
  clip Pad "Intro Pad" { play Pad8; }
  clip Veil "Intro Veil" { play Pad8; }
  clip Nocturne "Intro Drone" { play Drone8; }
  clip Piano "Intro Arp" { play Arp8; }
  clip Felt "Intro Felt" at 4 bars { play ThemeAQuestion; }
  clip Halo "Intro Halo" at 4 bars { play transpose(ThemeAQuestion, 12 st); }
  clip Glass "Intro Glass" at 4 bars { play ThemeAQuestion; }
  clip Kick "Intro Kick" at 4 bars { play Kick4; }
  clip Hats "Intro Hats" at 4 bars { play Hat4; }
  clip Riser "Intro Riser" at 6 bars { play Riser2; }
  clip Impact "Intro Impact" at 7 bars { play Impact1; }
}

section VerseA(16 bars) {
  clip Pad "VerseA Pad" { play Pad16; }
  clip Choir "VerseA Choir" { play Choir16; }
  clip Strings "VerseA Strings" { play Str16; }
  clip Piano "VerseA Arp" { play Arp16; }
  clip Felt "VerseA Stabs" { play Stab16; }
  clip Violin "VerseA Q" at 4 bars { play ThemeAQuestion; }
  clip Violin "VerseA A" at 8 bars { play ThemeAAnswer; }
  clip Violin "VerseA Q2" at 12 bars { play ThemeAQuestion; }
  clip Cello "VerseA Cello" { play Counter16; }
  clip Sub "VerseA Bass" { play Bass16; }
  clip Kick "VerseA Kick" { play Kick16; }
  clip Snare "VerseA Snare" { play Snare16; }
  clip Hats "VerseA Hats" { play Hat16; }
  clip Open "VerseA Open" at 8 bars { play Open8; }
  clip Halo "VerseA Halo" { play ThemeAOct; }
}

section VerseB(16 bars) {
  clip Pad "VerseB Pad" { play Pad16; }
  clip Choir "VerseB Choir" { play Choir16; }
  clip Strings "VerseB Strings" { play Str16; }
  clip Piano "VerseB Arp" { play Arp16; }
  clip Felt "VerseB Stabs" { play Stab16; }
  clip Lead "VerseB Lead" { play ThemeA; }
  clip Lead2 "VerseB Double" at 8 bars { play ThemeA2; }
  clip Cello "VerseB Cello" { play Counter16; }
  clip Sub "VerseB Bass" { play Bass16; }
  clip Kick "VerseB Kick" { play Kick16; }
  clip Snare "VerseB Snare" { play Snare16; }
  clip Hats "VerseB Hats" { play Hat16; }
  clip Open "VerseB Open" { play Open16; }
  clip Clap "VerseB Clap" { play Clap16; }
  clip Toms "VerseB Toms" at 12 bars { play Tom4; }
  clip Crash "VerseB Crash" { play Crash8; }
  clip Riser "VerseB Riser" at 12 bars { play Riser4; }
  clip Halo "VerseB Halo" at 8 bars { play ThemeBQuestion; }
}

section PreLift(8 bars) {
  clip Pad "PreLift Pad" { play Pad8; }
  clip Choir "PreLift Choir" { play Choir8; }
  clip Strings "PreLift Strings" { play Str8; }
  clip Arp "PreLift Arp" { play Arp8; }
  clip Felt "PreLift Stabs" { play Stab8; }
  clip Sub "PreLift Bass" { play Bass8; }
  clip Lead "PreLift Lead" at 4 bars { play ThemeBQuestion; }
  clip Kick "PreLift Kick" { play Kick8; }
  clip Snare "PreLift Snare" { play Snare8; }
  clip Hats "PreLift Hats" { play Hat8; }
  clip Open "PreLift Open" { play Open8; }
  clip Clap "PreLift Clap" { play Clap8; }
  clip Toms "PreLift Toms" at 4 bars { play Tom4; }
  clip Riser "PreLift Riser" at 4 bars { play Riser4; }
  clip Halo "PreLift Halo" { play ThemeBAnswer; }
  clip Impact "PreLift Impact" at 7 bars { play Impact1; }
}

section Drop(24 bars) {
  clip Impact "Drop Impact" { play Impact1; }
  clip Crash "Drop Crash A" { play Crash12; }
  clip Crash "Drop Crash B" at 12 bars { play Crash12; }
  clip Pad "Drop Pad" { play Pad24; }
  clip Choir "Drop Choir" { play Choir24; }
  clip Strings "Drop Strings" { play Str24; }
  clip Piano "Drop Arp" { play Arp24; }
  clip Felt "Drop 3/8" { play Piano3x24; }
  clip Lead "Drop Lead" { play repeat(ThemeB, 3); }
  clip Lead2 "Drop Double" at 8 bars { play repeat(ThemeB, 2); }
  clip LeadOct "Drop Octave" at 16 bars { play transpose(ThemeB, 12 st); }
  clip Halo "Drop Halo" at 4 bars { play ThemeBQuestion; }
  clip Violin "Drop Violin" at 8 bars { play ThemeBOct; }
  clip Cello "Drop Cello" { play Counter24; }
  clip Sub "Drop Sub" { play DropBass24; }
  clip Reese "Drop Reese" { play DropBass24; }
  clip Kick "Drop Kick" { play Kick24; }
  clip Click "Drop Click" { play Click24; }
  clip Snare "Drop Snare" { play Snare24; }
  clip Clap "Drop Clap" { play Clap24; }
  clip Hats "Drop Hats" { play Hat24; }
  clip Open "Drop Open" { play Open24; }
  clip Ride "Drop Ride" at 8 bars { play Ride16; }
  clip Riser "Drop Riser" at 20 bars { play Riser4; }
  clip Glass "Drop Glass" at 8 bars { play ThemeAQuestion; }
}

section Break(8 bars) meter 7/8 grouping 2+2+3 {
  clip Pad "Break Pad" { play Pad7x8; }
  clip Choir "Break Choir" { play Choir7x8; }
  clip Piano "Break Piano" { play Piano7x8; }
  clip Sub "Break Bass" { play Bass7x8; }
  clip Nocturne "Break Drone" { play Drone7; }
  clip Kick "Break Kick" { play repeat(Kick7, 8); }
  clip Snare "Break Snare" { play repeat(Snare7, 8); }
  clip Hats "Break Hats" { play repeat(Hat7, 8); }
  clip Toms "Break Toms" { play repeat(Tom7, 8); }
  clip Halo "Break Halo A" { play ThemeC2; }
  clip Halo "Break Halo B" at 4 bars { play ThemeC; }
  clip Glass "Break Glass" { play ThemeC; }
  clip Violin "Break Violin" at 4 bars { play ThemeC2; }
  clip Impact "Break Impact A" { play Impact7; }
  clip Impact "Break Impact B" at 4 bars { play Impact7; }
  clip Riser "Break Riser" at 4 bars { play Riser7; }
}

section Bridge(8 bars) {
  clip Pad "Bridge Pad" { play Pad8; }
  clip Veil "Bridge Veil" { play Pad8; }
  clip Choir "Bridge Choir" { play Choir8; }
  clip Strings "Bridge Strings" { play Str8; }
  clip Piano "Bridge Q" { play ThemeAQuestion; }
  clip Piano "Bridge A" at 4 bars { play ThemeAAnswer; }
  clip Violin "Bridge Violin" at 4 bars { play ThemeAQuestion; }
  clip Cello "Bridge Cello" { play Counter8; }
  clip Sub "Bridge Bass" { play Bass8; }
  clip Kick "Bridge Kick" { play HalfKick8; }
  clip Snare "Bridge Snare" { play Snare8; }
  clip Hats "Bridge Hats" { play Hat8; }
  clip Open "Bridge Open" { play Open8; }
  clip Halo "Bridge Halo" { play ThemeAOct; }
  clip Lead "Bridge Lead" at 4 bars { play ThemeBQuestion; }
  clip Glass "Bridge Glass" { play ThemeAQuestion; }
  clip Crash "Bridge Crash" { play Crash4; }
  clip Riser "Bridge Riser" at 4 bars { play Riser4; }
}

section Build(8 bars) {
  clip Pad "Build Pad" { play Pad8; }
  clip Veil "Build Veil" { play Pad8; }
  clip Choir "Build Choir" { play Choir8; }
  clip Strings "Build Strings" { play Str8; }
  clip Arp "Build Arp" { play Arp8; }
  clip Sub "Build Bass" { play Bass8; }
  clip Nocturne "Build Drone" { play Drone8; }
  clip Kick "Build Kick" { play Kick8; }
  clip Snare "Build Snare" { play Snare8; }
  clip Snare "Build Roll" at 4 bars { play Roll4; }
  clip Hats "Build Hats" { play Hat8; }
  clip Open "Build Open" { play Open8; }
  clip Clap "Build Clap" { play Clap8; }
  clip Toms "Build Toms" at 4 bars { play Tom4; }
  clip Halo "Build Halo" at 4 bars { play ThemeBQuestion; }
  clip Riser "Build Riser" at 4 bars { play Riser4; }
  clip Impact "Build Impact" at 7 bars { play Impact1; }
}

section Drop2(24 bars) {
  clip Impact "Drop2 Impact A" { play Impact1; }
  clip Impact "Drop2 Impact B" at 12 bars { play Impact1; }
  clip Crash "Drop2 Crash A" { play Crash12; }
  clip Crash "Drop2 Crash B" at 12 bars { play Crash12; }
  clip Pad "Drop2 Pad" { play Pad24; }
  clip Choir "Drop2 Choir" { play Choir24; }
  clip Strings "Drop2 Strings" { play Str24; }
  clip Piano "Drop2 Arp" { play Arp24; }
  clip Felt "Drop2 3/8" { play Piano3x24; }
  clip Lead "Drop2 Lead" { play repeat(ThemeB2, 3); }
  clip Lead2 "Drop2 Double" at 8 bars { play repeat(ThemeB, 2); }
  clip LeadOct "Drop2 Octave" at 8 bars { play transpose(repeat(ThemeB, 2), 12 st); }
  clip Halo "Drop2 Halo" at 4 bars { play repeat(ThemeBQuestion, 2); }
  clip Violin "Drop2 Violin" at 8 bars { play ThemeBOct; }
  clip Cello "Drop2 Cello" { play Counter24; }
  clip Sub "Drop2 Sub" { play DropBass24; }
  clip Reese "Drop2 Reese" { play DropBass24; }
  clip Kick "Drop2 Kick" { play Kick24; }
  clip Click "Drop2 Click" { play Click24; }
  clip Snare "Drop2 Snare" { play Snare24; }
  clip Clap "Drop2 Clap" { play Clap24; }
  clip Hats "Drop2 Hats" { play Hat24; }
  clip Open "Drop2 Open" { play Open24; }
  clip Ride "Drop2 Ride" at 4 bars { play Ride20; }
  clip Toms "Drop2 Toms" at 20 bars { play Tom4; }
  clip Riser "Drop2 Riser" at 20 bars { play Riser4; }
  clip Glass "Drop2 Glass" at 8 bars { play ThemeAQuestion; }
}

section Final(16 bars) {
  clip Impact "Final Impact A" { play Impact1; }
  clip Impact "Final Impact B" at 8 bars { play Impact1; }
  clip Crash "Final Crash" { play Crash16; }
  clip Pad "Final Pad" { play FinalPad16; }
  clip Choir "Final Choir" { play FinalChoir16; }
  clip Strings "Final Strings" { play FinalStr16; }
  clip Arp "Final Arp" { play FinalArp16; }
  clip Felt "Final Stabs" { play FinalStab16; }
  clip Lead "Final Lead" { play FinalLead; }
  clip Lead2 "Final Double" at 8 bars { play FinalTheme; }
  clip LeadOct "Final Octave" { play FinalLeadOct; }
  clip Halo "Final Halo" { play FinalHalo; }
  clip Violin "Final Violin" { play ThemeAOct; }
  clip Cello "Final Cello" { play FinalCounter16; }
  clip Sub "Final Sub" { play FinalDropBass16; }
  clip Reese "Final Reese" { play FinalDropBass16; }
  clip Kick "Final Kick" { play Kick16; }
  clip Click "Final Click" { play Click16; }
  clip Snare "Final Snare" { play Snare16; }
  clip Clap "Final Clap" { play Clap16; }
  clip Hats "Final Hats" { play Hat16; }
  clip Open "Final Open" { play Open16; }
  clip Ride "Final Ride" { play Ride16; }
  clip Glass "Final Glass" { play ThemeAQuestion; }
}

section Outro(8 bars) {
  clip Pad "Outro Pad" { play OutroPad8; }
  clip Choir "Outro Choir" { play OutroChoir8; }
  clip Piano "Outro Piano" { play OutroPiano; }
  clip Felt "Outro Felt" { play Stab8; }
  clip Violin "Outro Violin" { play ThemeA; }
  clip Halo "Outro Halo" { play ThemeAOct; }
  clip Glass "Outro Glass" at 4 bars { play ThemeAQuestion; }
  clip Cello "Outro Cello" { play Counter8; }
  clip Sub "Outro Bass" { play OutroBass8; }
  clip Kick "Outro Kick" { play Kick4; }
  clip Hats "Outro Hats" { play Hat4; }
}

arrangement {
  play Intro;
  play VerseA;
  play VerseB;
  play PreLift;
  play Drop;
  play Break;
  play Bridge;
  play Build;
  play Drop2;
  play Final;
  play Outro;
}

master {
  insert MasterComp;
  insert MasterWidth;
  insert MasterLimit;
  gain = -0.2 dB;
}

// --- automation ------------------------------------------------------------
curve MasterArc on musical for 143 whole = keyframes {
  0: 0.58 linear,
  8: 0.72 linear,
  24: 0.82 linear,
  40: 0.94 linear,
  48: 1.0 linear,
  60: 0.94 linear,
  72: 0.78 linear,
  79: 0.64 linear,
  87: 0.82 linear,
  95: 1.0 linear,
  119: 1.0 linear,
  135: 0.95 linear,
  143: 0.0 smoothstep
};
curve LeadSweep on musical for 143 whole = keyframes {
  0: 900 linear,
  24: 2000 smoothstep,
  40: 5000 smoothstep,
  48: 15000 smoothstep,
  60: 9000 linear,
  72: 3200 smoothstep,
  79: 1200 smoothstep,
  87: 3000 smoothstep,
  95: 16000 smoothstep,
  119: 11000 linear,
  127: 14000 smoothstep,
  135: 3400 smoothstep,
  143: 900 smoothstep
};
curve CrushArc on musical for 143 whole = keyframes {
  0: 0.04 linear,
  40: 0.08 linear,
  48: 0.36 linear,
  72: 0.12 linear,
  79: 0.05 linear,
  95: 0.42 linear,
  119: 0.3 linear,
  135: 0.1 linear,
  143: 0.03 linear
};
curve PadPhaserArc on musical for 143 whole = keyframes {
  0: 0.12 linear,
  40: 0.3 linear,
  48: 0.46 linear,
  72: 0.2 linear,
  79: 0.15 linear,
  95: 0.48 linear,
  119: 0.36 linear,
  135: 0.18 linear,
  143: 0.1 linear
};
curve RiserSweep on musical for 143 whole = keyframes {
  0: 400 linear,
  6: 400 linear,
  8: 9000 smoothstep,
  12: 400 smoothstep,
  36: 400 linear,
  40: 12000 smoothstep,
  44: 400 smoothstep,
  48: 15000 smoothstep,
  68: 400 smoothstep,
  72: 11000 smoothstep,
  151/2: 400 smoothstep,
  79: 12000 smoothstep,
  91: 400 smoothstep,
  95: 15000 smoothstep,
  139: 400 smoothstep,
  143: 400 linear
};

automation master.volume = MasterArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Lead2.LeadFilter.frequency = LeadSweep;
automation Arp.ArpCrush.mix = CrushArc;
automation Pad.PadPhaser.mix = PadPhaserArc;
automation Riser.RiserFilter.frequency = RiserSweep;

export wav("asterism.wav");
