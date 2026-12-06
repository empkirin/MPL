// "Refract" - 191 BPM artcore, new melodic material and richer production.
//
// 132 bars of 4/4 + 16 bars of 7/8 = 146 whole notes = 183.46 s.
//
// Rhythm rule: no triplet-eighth stepwise lines and no old motifs. The themes
// use 3/8+1/8, 5/8+1/8+1/4, 1/8+1/16+1/16, 1/4+1/8, dotted/tied figures and
// syncopated rests. Piano has three independent layers with different rhythms.

import "std/harmony.mpl";

project Refract {
  tempo = 191 bpm;
  meter = 4/4;
  key = E minor;
}

// --- instruments -----------------------------------------------------------
asset VitalPadInst = instrument("VitalAurora");
asset VitalLeadInst = instrument("VitalSeraph");
asset VitalLead2Inst = instrument("VitalPrism");
asset VitalArpInst = instrument("VitalCrystal");
asset VitalSubInst = instrument("VitalAbyss");
asset VitalGrowlInst = instrument("VitalMaw");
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

asset KickSample = sample("DubstepKick");
asset SnareSample = sample("DubstepSnareClean");
asset ClapSample = sample("ClapDesign");
asset HatSample = sample("HatDesign");
asset OpenHatSample = sample("OpenHat");
asset RideSample = sample("RideCymbal");
asset CrashSample = sample("CrashCymbal");
asset ImpactSample = sample("ImpactHit");
asset RiserSample = sample("RiserDrums");
asset TomSample = sample("TomDesign");

// --- processors ------------------------------------------------------------
processor PianoHp = biquad { mode = highpass; frequency = 70 Hz; q = 0.7; };
processor PianoEq = biquad { mode = peaking; frequency = 3100 Hz; q = 0.8; gain = 1.8 dB; };
processor PianoBody = biquad { mode = peaking; frequency = 260 Hz; q = 0.8; gain = 1.0 dB; };
processor PianoChorus = chorus { rate = 0.28 Hz; depth = 0.28; mix = 0.14; };
processor PianoFilter = biquad { mode = lowpass; frequency = 12000 Hz; q = 0.7; };
processor PianoThrow = pingpong { time = 250 ms; feedback = 0.35; mix = 0.08; };
processor FeltHp = biquad { mode = highpass; frequency = 120 Hz; q = 0.7; };
processor FeltChorus = chorus { rate = 0.22 Hz; depth = 0.3; mix = 0.18; };
processor HighHp = biquad { mode = highpass; frequency = 500 Hz; q = 0.7; };
processor HighChorus = chorus { rate = 0.34 Hz; depth = 0.24; mix = 0.2; };
processor StringHp = biquad { mode = highpass; frequency = 100 Hz; q = 0.7; };
processor StringChorus = chorus { rate = 0.2 Hz; depth = 0.34; mix = 0.2; };
processor StringWidth = stereowidth { width = 1.28; mono = 0.14; };
processor StringDuck = compressor { threshold = -21 dB; ratio = 2.2; attack = 22 ms; release = 180 ms; makeup = 1.5 dB; };
processor PadPhaser = phaser { rate = 0.13 Hz; depth = 0.72; feedback = 0.36; mix = 0.28; };
processor PadWidth = stereowidth { width = 1.38; mono = 0.2; };
processor PadDuck = compressor { threshold = -22 dB; ratio = 2.5; attack = 14 ms; release = 160 ms; makeup = 2 dB; };
processor ArpFlanger = flanger { rate = 0.2 Hz; depth = 0.6; feedback = 0.35; mix = 0.22; };
processor LeadDrive = drive { drive = 2.5 dB; tone = 0.72; mix = 0.35; };
processor LeadFilter = biquad { mode = lowpass; frequency = 11500 Hz; q = 0.75; };
processor LeadWidth = stereowidth { width = 1.12; mono = 0.1; };
processor LeadThrow = pingpong { time = 314 ms; feedback = 0.42; mix = 0.04; };
processor GrowlDrive = drive { drive = 3.5 dB; tone = 0.42; mix = 0.4; };
processor GrowlFilter = biquad { mode = lowpass; frequency = 1800 Hz; q = 0.8; };
processor BassDrive = drive { drive = 2.5 dB; tone = 0.34; mix = 0.3; };
processor BassComp = compressor { threshold = -20 dB; ratio = 3.6; attack = 10 ms; release = 110 ms; makeup = 2.5 dB; };
processor KickEq = biquad { mode = lowshelf; frequency = 70 Hz; q = 0.7; gain = 4.2 dB; };
processor KickComp = compressor { threshold = -14 dB; ratio = 4; attack = 1.5 ms; release = 60 ms; makeup = 3.5 dB; };
processor SnareHp = biquad { mode = highpass; frequency = 90 Hz; q = 0.7; };
processor SnareTone = biquad { mode = highpass; frequency = 180 Hz; q = 0.65; };
processor SnareBody = biquad { mode = peaking; frequency = 240 Hz; q = 0.9; gain = 2.0 dB; };
processor SnareDrive = drive { drive = 1.5 dB; tone = 0.7; mix = 0.2; };
processor SnareComp = compressor { threshold = -14 dB; ratio = 2.8; attack = 3 ms; release = 90 ms; makeup = 1.5 dB; };
processor HatHp = biquad { mode = highpass; frequency = 6200 Hz; q = 0.7; };
processor HatTone = biquad { mode = highshelf; frequency = 9000 Hz; q = 0.7; gain = -1.5 dB; };
processor RideHp = biquad { mode = highpass; frequency = 4200 Hz; q = 0.65; };
processor TomDrive = drive { drive = 3 dB; tone = 0.55; mix = 0.35; };
processor RiserFilter = biquad { mode = highpass; frequency = 340 Hz; q = 0.7; };
processor Hall = reverb { room = 0.86; damping = 0.28; mix = 0.68; };
processor Plate = reverb { room = 0.52; damping = 0.48; mix = 0.5; };
processor Echo = pingpong { time = 314 ms; feedback = 0.38; mix = 0.26; };
processor MasterTone = biquad { mode = highshelf; frequency = 8500 Hz; q = 0.7; gain = -1.5 dB; };
processor MasterWarmth = biquad { mode = peaking; frequency = 300 Hz; q = 0.75; gain = 1.2 dB; };
processor MasterComp = compressor { threshold = -20 dB; ratio = 2.2; attack = 26 ms; release = 240 ms; makeup = 8.5 dB; };
processor MasterWidth = stereowidth { width = 1.1; mono = 0.12; };
processor MasterLimit = limiter { ceiling = -4 dB; attack = 5 ms; release = 120 ms; };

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
let R7 = rhythm { hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8 };
let R7Long = rhythm { hit 7/8 };
let R7Bass = rhythm { hit 3/8, rest 1/8, hit 3/8 };

// Piano rhythms: deliberately mixed note lengths, not constant 16ths.
let RPianoA = rhythm { hit 3/8, hit 1/8, hit 1/4, hit 1/8, hit 1/8 };
let RPianoB = rhythm { rest 1/8, hit 1/8, hit 1/4, hit 1/8, hit 1/8, hit 1/4 };
let RPianoC = rhythm { hit 1/4, hit 1/16, hit 1/16, hit 1/8, hit 1/4, hit 1/8, rest 1/8 };
let RPianoD = rhythm { hit 1/2, hit 1/8, hit 1/8, hit 1/4 };
let RPianoHigh = rhythm { hit 1/8, hit 1/16, hit 1/16, hit 1/4, hit 1/8, hit 1/4 };

// --- harmony: E minor ------------------------------------------------------
let PadEm = cycle(RWhole, chordNotes("Em9", E3, E5, 5, 0), 50);
let PadC = cycle(RWhole, chordNotes("Cmaj9", C3, C5, 5, 0), 50);
let PadG = cycle(RWhole, chordNotes("G6", G2, G4, 5, 1), 50);
let PadD = cycle(RWhole, chordNotes("D/F#", D3, D5, 5, 0), 50);
let PadAm = cycle(RWhole, chordNotes("Am9", A2, A4, 5, 0), 50);
let PadB = cycle(RWhole, chordNotes("B7b9", B2, B4, 5, 0), 50);
let PadCmaj7 = cycle(RWhole, chordNotes("Cmaj7", C3, C5, 5, 0), 50);
let PadD6 = cycle(RWhole, chordNotes("D6", D3, D5, 5, 1), 50);
let Pad8 = sequence(PadEm, PadC, PadG, PadD, PadAm, PadB, PadCmaj7, PadD6);
let Pad4 = sequence(PadEm, PadC, PadG, PadD);
let Pad12 = sequence(Pad8, PadEm, PadC, PadG, PadD);
let Pad16 = repeat(Pad8, 2);
let Pad24 = repeat(Pad8, 3);

let ChoirEm = cycle(RWhole, chordNotes("Em9", E3, E5, 5, 1), 42);
let ChoirC = cycle(RWhole, chordNotes("Cmaj9", C3, C5, 5, 0), 42);
let ChoirG = cycle(RWhole, chordNotes("G6", G2, G4, 5, 0), 42);
let ChoirD = cycle(RWhole, chordNotes("D/F#", D3, D5, 5, 1), 42);
let ChoirAm = cycle(RWhole, chordNotes("Am9", A2, A4, 5, 1), 42);
let ChoirB = cycle(RWhole, chordNotes("B7b9", B2, B4, 5, 0), 42);
let ChoirCmaj7 = cycle(RWhole, chordNotes("Cmaj7", C3, C5, 5, 1), 42);
let ChoirD6 = cycle(RWhole, chordNotes("D6", D3, D5, 5, 0), 42);
let Choir8 = sequence(ChoirEm, ChoirC, ChoirG, ChoirD, ChoirAm, ChoirB, ChoirCmaj7, ChoirD6);
let Choir12 = sequence(Choir8, ChoirEm, ChoirC, ChoirG, ChoirD);
let Choir16 = repeat(Choir8, 2);
let Choir24 = repeat(Choir8, 3);

let StrEm = cycle(RWhole, chordNotes("Em9", E2, E4, 4, 0), 40);
let StrC = cycle(RWhole, chordNotes("Cmaj9", C2, C4, 4, 0), 40);
let StrG = cycle(RWhole, chordNotes("G6", G1, G3, 4, 0), 40);
let StrD = cycle(RWhole, chordNotes("D/F#", D2, D4, 4, 0), 40);
let StrAm = cycle(RWhole, chordNotes("Am9", A1, A3, 4, 0), 40);
let StrB = cycle(RWhole, chordNotes("B7b9", B1, B3, 4, 0), 40);
let StrCmaj7 = cycle(RWhole, chordNotes("Cmaj7", C2, C4, 4, 0), 40);
let StrD6 = cycle(RWhole, chordNotes("D6", D2, D4, 4, 0), 40);
let Str8 = sequence(StrEm, StrC, StrG, StrD, StrAm, StrB, StrCmaj7, StrD6);
let Str12 = sequence(Str8, StrEm, StrC, StrG, StrD);
let Str16 = repeat(Str8, 2);
let Str24 = repeat(Str8, 3);

let ArpEm = cycle(R16, chordNotes("Em9", E3, E5, 6, 0), 72);
let ArpC = cycle(R16, chordNotes("Cmaj9", C3, C5, 6, 1), 72);
let ArpG = cycle(R16, chordNotes("G6", G2, G4, 6, 1), 72);
let ArpD = cycle(R16, chordNotes("D/F#", D3, D5, 6, 0), 72);
let ArpAm = cycle(R16, chordNotes("Am9", A2, A4, 6, 0), 72);
let ArpB = cycle(R16, chordNotes("B7b9", B2, B4, 6, 0), 72);
let ArpCmaj7 = cycle(R16, chordNotes("Cmaj7", C3, C5, 6, 0), 72);
let ArpD6 = cycle(R16, chordNotes("D6", D3, D5, 6, 1), 72);
let Arp8 = sequence(ArpEm, ArpC, ArpG, ArpD, ArpAm, ArpB, ArpCmaj7, ArpD6);
let Arp12 = sequence(Arp8, ArpEm, ArpC, ArpG, ArpD);
let Arp16 = repeat(Arp8, 2);
let Arp24 = repeat(Arp8, 3);

// Three piano layers, each with a different rhythm and register.
let PianoEmA = cycle(RPianoA, chordNotes("Em9", E2, E6, 7, 0), 66);
let PianoCA = cycle(RPianoA, chordNotes("Cmaj9", C3, C6, 7, 0), 66);
let PianoGA = cycle(RPianoA, chordNotes("G6", G2, G6, 7, 0), 66);
let PianoDA = cycle(RPianoA, chordNotes("D/F#", D3, D6, 7, 0), 66);
let PianoAmA = cycle(RPianoA, chordNotes("Am9", A2, A5, 7, 0), 66);
let PianoBA = cycle(RPianoA, chordNotes("B7b9", B2, B5, 7, 0), 66);
let PianoCmaj7A = cycle(RPianoA, chordNotes("Cmaj7", C3, C6, 7, 0), 66);
let PianoD6A = cycle(RPianoA, chordNotes("D6", D3, D6, 7, 0), 66);
let PianoA8 = sequence(PianoEmA, PianoCA, PianoGA, PianoDA, PianoAmA, PianoBA, PianoCmaj7A, PianoD6A);
let PianoA16 = repeat(PianoA8, 2);
let PianoA24 = repeat(PianoA8, 3);

let PianoEmB = cycle(RPianoB, chordNotes("Em9", E2, E6, 7, 0), 62);
let PianoCB = cycle(RPianoB, chordNotes("Cmaj9", C3, C6, 7, 1), 62);
let PianoGB = cycle(RPianoB, chordNotes("G6", G2, G6, 7, 1), 62);
let PianoDB = cycle(RPianoB, chordNotes("D/F#", D3, D6, 7, 0), 62);
let PianoAmB = cycle(RPianoB, chordNotes("Am9", A2, A5, 7, 0), 62);
let PianoBB = cycle(RPianoB, chordNotes("B7b9", B2, B5, 7, 0), 62);
let PianoCmaj7B = cycle(RPianoB, chordNotes("Cmaj7", C3, C6, 7, 0), 62);
let PianoD6B = cycle(RPianoB, chordNotes("D6", D3, D6, 7, 1), 62);
let PianoB8 = sequence(PianoEmB, PianoCB, PianoGB, PianoDB, PianoAmB, PianoBB, PianoCmaj7B, PianoD6B);
let PianoB12 = sequence(PianoB8, PianoEmB, PianoCB, PianoGB, PianoDB);
let PianoB16 = repeat(PianoB8, 2);
let PianoB24 = repeat(PianoB8, 3);

let PianoHighEm = cycle(RPianoHigh, chordNotes("Em9", E4, E6, 6, 0), 54);
let PianoHighC = cycle(RPianoHigh, chordNotes("Cmaj9", C4, C6, 6, 0), 54);
let PianoHighG = cycle(RPianoHigh, chordNotes("G6", G3, G6, 6, 0), 54);
let PianoHighD = cycle(RPianoHigh, chordNotes("D/F#", D4, D6, 6, 0), 54);
let PianoHighAm = cycle(RPianoHigh, chordNotes("Am9", A3, A5, 6, 0), 54);
let PianoHighB = cycle(RPianoHigh, chordNotes("B7b9", B3, B5, 6, 0), 54);
let PianoHighCmaj7 = cycle(RPianoHigh, chordNotes("Cmaj7", C4, C6, 6, 0), 54);
let PianoHighD6 = cycle(RPianoHigh, chordNotes("D6", D4, D6, 6, 0), 54);
let PianoHigh8 = sequence(PianoHighEm, PianoHighC, PianoHighG, PianoHighD, PianoHighAm, PianoHighB, PianoHighCmaj7, PianoHighD6);
let PianoHigh16 = repeat(PianoHigh8, 2);
let PianoHigh24 = repeat(PianoHigh8, 3);

let FeltEm = cycle(RStab, chordNotes("Em9", E3, E5, 4, 0), 74);
let FeltC = cycle(RStab, chordNotes("Cmaj9", C3, C5, 4, 0), 74);
let FeltG = cycle(RStab, chordNotes("G6", G2, G4, 4, 1), 74);
let FeltD = cycle(RStab, chordNotes("D/F#", D3, D5, 4, 0), 74);
let FeltAm = cycle(RStab, chordNotes("Am9", A2, A4, 4, 0), 74);
let FeltB = cycle(RStab, chordNotes("B7b9", B2, B4, 4, 0), 74);
let FeltCmaj7 = cycle(RStab, chordNotes("Cmaj7", C3, C5, 4, 0), 74);
let FeltD6 = cycle(RStab, chordNotes("D6", D3, D5, 4, 1), 74);
let Felt8 = sequence(FeltEm, FeltC, FeltG, FeltD, FeltAm, FeltB, FeltCmaj7, FeltD6);
let Felt12 = sequence(Felt8, FeltEm, FeltC, FeltG, FeltD);
let Felt16 = repeat(Felt8, 2);
let Felt24 = repeat(Felt8, 3);

// --- bass layers -----------------------------------------------------------
let SubEm = cycle(RWhole, chordNotes("Em9", E1, E2, 2, 0), 96);
let SubC = cycle(RWhole, chordNotes("Cmaj9", C2, C3, 2, 0), 96);
let SubG = cycle(RWhole, chordNotes("G6", G1, G2, 2, 0), 96);
let SubD = cycle(RWhole, chordNotes("D/F#", D2, D3, 2, 0), 96);
let SubAm = cycle(RWhole, chordNotes("Am9", A1, A2, 2, 0), 96);
let SubB = cycle(RWhole, chordNotes("B7b9", B1, B2, 2, 0), 96);
let SubCmaj7 = cycle(RWhole, chordNotes("Cmaj7", C2, C3, 2, 0), 96);
let SubD6 = cycle(RWhole, chordNotes("D6", D2, D3, 2, 0), 96);
let Sub8 = sequence(SubEm, SubC, SubG, SubD, SubAm, SubB, SubCmaj7, SubD6);
let Sub12 = sequence(Sub8, SubEm, SubC, SubG, SubD);
let Sub16 = repeat(Sub8, 2);
let Sub24 = repeat(Sub8, 3);

let GrowlEm = cycle(R8, [E1, E1, B1, E1, G2, E1, B1, D2], 112);
let GrowlC = cycle(R8, [C2, C2, G2, C2, E2, C2, G2, B2], 112);
let GrowlG = cycle(R8, [G1, G1, D2, G1, B2, G1, D2, F#2], 112);
let GrowlD = cycle(R8, [D2, D2, A2, D2, F#2, D2, A2, C3], 112);
let GrowlAm = cycle(R8, [A1, A1, E2, A1, C3, A1, E2, G2], 112);
let GrowlB = cycle(R8, [B1, B1, F#2, B1, D3, B1, F#2, A2], 112);
let GrowlCmaj7 = cycle(R8, [C2, C2, G2, C2, E2, C2, G2, B2], 112);
let GrowlD6 = cycle(R8, [D2, D2, A2, D2, F#2, D2, A2, B2], 112);
let Growl8 = sequence(GrowlEm, GrowlC, GrowlG, GrowlD, GrowlAm, GrowlB, GrowlCmaj7, GrowlD6);
let Growl16 = repeat(Growl8, 2);

let ReeseEm = cycle(RWhole, [E1, B1], 88);
let ReeseC = cycle(RWhole, [C2, G2], 88);
let ReeseG = cycle(RWhole, [G1, D2], 88);
let ReeseD = cycle(RWhole, [D2, A2], 88);
let ReeseAm = cycle(RWhole, [A1, E2], 88);
let ReeseB = cycle(RWhole, [B1, F#2], 88);
let ReeseCmaj7 = cycle(RWhole, [C2, G2], 88);
let ReeseD6 = cycle(RWhole, [D2, A2], 88);
let Reese8 = sequence(ReeseEm, ReeseC, ReeseG, ReeseD, ReeseAm, ReeseB, ReeseCmaj7, ReeseD6);
let Reese8x2 = repeat(Reese8, 2);

let PluckEm = cycle(R16, [E2, E2, B2, E2, G2, E2, B2, D3], 74);
let PluckC = cycle(R16, [C2, C2, G2, C2, E3, C2, G2, B2], 74);
let PluckG = cycle(R16, [G2, G2, D3, G2, B3, G2, D3, F#3], 74);
let PluckD = cycle(R16, [D2, D2, A2, D2, F#3, D2, A2, C3], 74);
let PluckAm = cycle(R16, [A2, A2, E3, A2, C3, A2, E3, G3], 74);
let PluckB = cycle(R16, [B2, B2, F#3, B2, D3, B2, F#3, A3], 74);
let PluckCmaj7 = cycle(R16, [C2, C2, G2, C2, E3, C2, G2, B2], 74);
let PluckD6 = cycle(R16, [D2, D2, A2, D2, F#3, D2, A2, B2], 74);
let Pluck8 = sequence(PluckEm, PluckC, PluckG, PluckD, PluckAm, PluckB, PluckCmaj7, PluckD6);
let Pluck16 = repeat(Pluck8, 2);

// --- harmony: 16-bar 7/8 break ---------------------------------------------
let Pad7C = cycle(R7Long, chordNotes("Cmaj9", C3, C5, 5, 0), 50);
let Pad7Am = cycle(R7Long, chordNotes("Am9", A2, A4, 5, 0), 50);
let Pad7F = cycle(R7Long, chordNotes("Fmaj7", F2, F4, 5, 0), 50);
let Pad7B = cycle(R7Long, chordNotes("B7b9", B2, B4, 5, 0), 50);
let Pad7x16 = sequence(repeat(Pad7C, 4), repeat(Pad7Am, 4),
                       repeat(Pad7F, 4), repeat(Pad7B, 4));
let Choir7C = cycle(R7Long, chordNotes("Cmaj9", C3, C5, 4, 0), 44);
let Choir7Am = cycle(R7Long, chordNotes("Am9", A2, A4, 4, 0), 44);
let Choir7F = cycle(R7Long, chordNotes("Fmaj7", F2, F4, 4, 0), 44);
let Choir7B = cycle(R7Long, chordNotes("B7b9", B2, B4, 4, 0), 44);
let Choir7x16 = sequence(repeat(Choir7C, 4), repeat(Choir7Am, 4),
                         repeat(Choir7F, 4), repeat(Choir7B, 4));

let RPiano7A = rhythm { hit 5/8, hit 2/8 };
let RPiano7B = rhythm { hit 3/8, hit 2/8, hit 2/8 };
let P7C = cycle(RPiano7A, chordNotes("Cmaj9", C3, C6, 6, 0), 60);
let P7Am = cycle(RPiano7A, chordNotes("Am9", A2, A5, 6, 0), 60);
let P7F = cycle(RPiano7A, chordNotes("Fmaj7", F2, F5, 6, 0), 60);
let P7B = cycle(RPiano7A, chordNotes("B7b9", B2, B5, 6, 0), 60);
let Piano7x16 = sequence(repeat(P7C, 4), repeat(P7Am, 4),
                         repeat(P7F, 4), repeat(P7B, 4));
let PH7C = cycle(RPiano7B, chordNotes("Cmaj9", C4, C6, 5, 0), 50);
let PH7Am = cycle(RPiano7B, chordNotes("Am9", A3, A5, 5, 0), 50);
let PH7F = cycle(RPiano7B, chordNotes("Fmaj7", F3, F5, 5, 0), 50);
let PH7B = cycle(RPiano7B, chordNotes("B7b9", B3, B5, 5, 0), 50);
let PianoHigh7x16 = sequence(repeat(PH7C, 4), repeat(PH7Am, 4),
                             repeat(PH7F, 4), repeat(PH7B, 4));
let F7C = cycle(R7, chordNotes("Cmaj9", C3, C5, 4, 0), 66);
let F7Am = cycle(R7, chordNotes("Am9", A2, A4, 4, 0), 66);
let F7F = cycle(R7, chordNotes("Fmaj7", F2, F4, 4, 0), 66);
let F7B = cycle(R7, chordNotes("B7b9", B2, B4, 4, 0), 66);
let Felt7x16 = sequence(repeat(F7C, 4), repeat(F7Am, 4),
                        repeat(F7F, 4), repeat(F7B, 4));
let Bass7C = cycle(R7Bass, chordNotes("Cmaj9", C1, C2, 2, 0), 104);
let Bass7Am = cycle(R7Bass, chordNotes("Am9", A1, A2, 2, 0), 104);
let Bass7F = cycle(R7Bass, chordNotes("Fmaj7", F1, F2, 2, 0), 104);
let Bass7B = cycle(R7Bass, chordNotes("B7b9", B1, B2, 2, 0), 104);
let Bass7x16 = sequence(repeat(Bass7C, 4), repeat(Bass7Am, 4),
                        repeat(Bass7F, 4), repeat(Bass7B, 4));

// --- harmony: F# minor final -----------------------------------------------
let LiftFsm = cycle(RWhole, chordNotes("F#m9", F#3, F#5, 5, 0), 52);
let LiftD = cycle(RWhole, chordNotes("Dmaj9", D3, D5, 5, 0), 52);
let LiftA = cycle(RWhole, chordNotes("A6", A2, A4, 5, 1), 52);
let LiftE = cycle(RWhole, chordNotes("E/G#", E2, E4, 5, 0), 52);
let LiftPad4 = sequence(LiftFsm, LiftD, LiftA, LiftE);
let LiftPad8 = repeat(LiftPad4, 2);
let LiftChoir4 = sequence(
    cycle(RWhole, chordNotes("F#m9", F#3, F#5, 5, 1), 44),
    cycle(RWhole, chordNotes("Dmaj9", D3, D5, 5, 1), 44),
    cycle(RWhole, chordNotes("A6", A2, A4, 5, 0), 44),
    cycle(RWhole, chordNotes("E/G#", E2, E4, 5, 0), 44));
let LiftChoir8 = repeat(LiftChoir4, 2);
let LiftStr4 = sequence(
    cycle(RWhole, chordNotes("F#m9", F#2, F#4, 4, 0), 42),
    cycle(RWhole, chordNotes("Dmaj9", D2, D4, 4, 0), 42),
    cycle(RWhole, chordNotes("A6", A1, A3, 4, 0), 42),
    cycle(RWhole, chordNotes("E/G#", E2, E4, 4, 0), 42));
let LiftStr8 = repeat(LiftStr4, 2);
let LiftBass4 = sequence(
    cycle(R8, chordNotes("F#m9", F#1, F#2, 3, 0), 108),
    cycle(R8, chordNotes("Dmaj9", D1, D2, 3, 0), 108),
    cycle(R8, chordNotes("A6", A1, A2, 3, 0), 108),
    cycle(R8, chordNotes("E/G#", E1, E2, 3, 0), 108));
let LiftBass8 = repeat(LiftBass4, 2);

// --- themes: new material, mixed note lengths ------------------------------
let ThemeAQuestion = notes span 4 bars {
  E5 @ 0 for 3/8 vel 94,
  G5 @ 3/8 for 1/8 vel 88,
  B5 @ 1/2 for 1/4 vel 98,
  A5 @ 3/4 for 1/8 vel 90,
  G5 @ 7/8 for 1/8 vel 88,
  F#5 @ 1 for 1/4 vel 92,
  E5 @ 5/4 for 1/8 vel 88,
  D5 @ 11/8 for 1/8 vel 86,
  B4 @ 3/2 for 1/2 vel 84,
  E5 @ 2 for 1/8 vel 90,
  G5 @ 17/8 for 1/8 vel 92,
  C6 @ 9/4 for 1/4 vel 100,
  B5 @ 5/2 for 1/4 vel 96,
  A5 @ 11/4 for 1/4 vel 92,
  G5 @ 3 for 1/2 vel 90,
  D5 @ 7/2 for 1/4 vel 84,
  B4 @ 15/4 for 1/4 vel 82
};
let ThemeAAnswer = notes span 4 bars {
  E5 @ 0 for 3/8 vel 94,
  A5 @ 3/8 for 1/8 vel 90,
  C6 @ 1/2 for 1/4 vel 100,
  B5 @ 3/4 for 1/8 vel 94,
  A5 @ 7/8 for 1/8 vel 92,
  G5 @ 1 for 1/4 vel 90,
  F#5 @ 5/4 for 1/4 vel 88,
  E5 @ 3/2 for 1/4 vel 90,
  D5 @ 7/4 for 1/4 vel 86,
  E5 @ 2 for 1/8 vel 92,
  F#5 @ 17/8 for 1/8 vel 94,
  G5 @ 9/4 for 1/4 vel 96,
  A5 @ 5/2 for 1/4 vel 98,
  B5 @ 11/4 for 1/4 vel 100,
  E5 @ 3 for 1/2 vel 94,
  G5 @ 7/2 for 1/2 vel 92
};
let ThemeA = sequence(ThemeAQuestion, ThemeAAnswer);

let ThemeBQuestion = notes span 4 bars {
  E5 @ 0 for 1/8 vel 108,
  G5 @ 1/8 for 1/16 vel 98,
  A5 @ 3/16 for 1/16 vel 100,
  B5 @ 1/4 for 1/4 vel 112,
  D6 @ 1/2 for 1/8 vel 108,
  B5 @ 5/8 for 1/8 vel 104,
  A5 @ 3/4 for 1/4 vel 102,
  G5 @ 1 for 1/8 vel 104,
  F#5 @ 9/8 for 1/16 vel 96,
  E5 @ 19/16 for 1/16 vel 98,
  D5 @ 5/4 for 1/4 vel 100,
  E5 @ 3/2 for 1/8 vel 102,
  G5 @ 13/8 for 1/8 vel 104,
  B5 @ 7/4 for 1/4 vel 108,
  C6 @ 2 for 1/8 vel 110,
  B5 @ 17/8 for 1/16 vel 102,
  A5 @ 35/16 for 1/16 vel 100,
  G5 @ 9/4 for 1/4 vel 104,
  E5 @ 5/2 for 1/4 vel 100,
  D5 @ 11/4 for 1/4 vel 98,
  E5 @ 3 for 3/8 vel 106,
  B5 @ 27/8 for 1/8 vel 108,
  D6 @ 7/2 for 1/4 vel 112,
  B5 @ 15/4 for 1/4 vel 104
};
let ThemeBAnswer = notes span 4 bars {
  E5 @ 0 for 1/8 vel 108,
  G5 @ 1/8 for 1/16 vel 98,
  A5 @ 3/16 for 1/16 vel 100,
  C6 @ 1/4 for 1/4 vel 112,
  B5 @ 1/2 for 1/8 vel 106,
  A5 @ 5/8 for 1/8 vel 102,
  G5 @ 3/4 for 1/4 vel 104,
  A5 @ 1 for 1/8 vel 104,
  B5 @ 9/8 for 1/16 vel 100,
  C6 @ 19/16 for 1/16 vel 102,
  D6 @ 5/4 for 1/4 vel 108,
  E6 @ 3/2 for 1/8 vel 112,
  D6 @ 13/8 for 1/8 vel 108,
  B5 @ 7/4 for 1/4 vel 104,
  C6 @ 2 for 1/8 vel 108,
  B5 @ 17/8 for 1/8 vel 104,
  A5 @ 9/4 for 1/4 vel 102,
  G5 @ 5/2 for 1/4 vel 100,
  E5 @ 11/4 for 1/4 vel 98,
  F#5 @ 3 for 3/8 vel 104,
  E5 @ 27/8 for 1/8 vel 100,
  B4 @ 7/2 for 1/2 vel 94
};
let ThemeB = sequence(ThemeBQuestion, ThemeBAnswer);

let ThemeBAlt = notes span 8 bars {
  E5 @ 0 for 5/8 vel 108,
  G5 @ 5/8 for 1/8 vel 100,
  B5 @ 3/4 for 1/4 vel 108,
  A5 @ 1 for 1/4 vel 102,
  G5 @ 5/4 for 1/4 vel 100,
  E5 @ 3/2 for 1/2 vel 104,
  C6 @ 2 for 5/8 vel 112,
  B5 @ 21/8 for 1/8 vel 104,
  A5 @ 11/4 for 1/4 vel 102,
  G5 @ 3 for 1/2 vel 100,
  D5 @ 7/2 for 1/2 vel 96,
  E5 @ 4 for 3/8 vel 104,
  A5 @ 35/8 for 1/8 vel 102,
  C6 @ 9/2 for 1/4 vel 110,
  B5 @ 19/4 for 1/4 vel 104,
  A5 @ 5 for 1/4 vel 102,
  G5 @ 21/4 for 1/4 vel 100,
  F#5 @ 11/2 for 1/2 vel 98,
  E5 @ 6 for 1/4 vel 100,
  G5 @ 25/4 for 1/4 vel 102,
  B5 @ 13/2 for 1/2 vel 108,
  E5 @ 7 for 1 whole vel 100
};

let ThemeC = notes span 7/2 whole {
  E5 @ 0 for 5/8 vel 94,
  D5 @ 5/8 for 2/8 vel 90,
  G5 @ 7/8 for 5/8 vel 96,
  F#5 @ 12/8 for 2/8 vel 92,
  E5 @ 14/8 for 3/8 vel 90,
  D5 @ 17/8 for 2/8 vel 86,
  B4 @ 19/8 for 2/8 vel 84,
  C5 @ 21/8 for 7/8 vel 86
};
let ThemeC2 = notes span 7/2 whole {
  G5 @ 0 for 2/8 vel 90,
  A5 @ 2/8 for 2/8 vel 94,
  B5 @ 4/8 for 3/8 vel 98,
  D6 @ 7/8 for 2/8 vel 100,
  B5 @ 9/8 for 2/8 vel 96,
  A5 @ 11/8 for 3/8 vel 92,
  G5 @ 14/8 for 2/8 vel 90,
  E5 @ 16/8 for 2/8 vel 88,
  D5 @ 18/8 for 3/8 vel 86,
  E5 @ 21/8 for 7/8 vel 88
};
let ThemeCBridge = notes span 7/2 whole {
  B4 @ 0 for 3/8 vel 88,
  E5 @ 3/8 for 2/8 vel 92,
  G5 @ 5/8 for 2/8 vel 96,
  A5 @ 7/8 for 3/8 vel 94,
  G5 @ 10/8 for 2/8 vel 90,
  F#5 @ 12/8 for 2/8 vel 88,
  E5 @ 14/8 for 3/8 vel 88,
  D5 @ 17/8 for 2/8 vel 84,
  B4 @ 19/8 for 2/8 vel 82,
  A4 @ 21/8 for 7/8 vel 80
};

let ThemeD = notes span 8 bars {
  F#5 @ 0 for 1/4 vel 102,
  A5 @ 1/4 for 1/8 vel 98,
  C#6 @ 3/8 for 1/8 vel 104,
  B5 @ 1/2 for 1/2 vel 108,
  A5 @ 1 for 1/4 vel 100,
  G#5 @ 5/4 for 1/4 vel 96,
  F#5 @ 3/2 for 1/2 vel 98,
  E5 @ 2 for 1/8 vel 96,
  F#5 @ 17/8 for 1/8 vel 100,
  G#5 @ 9/4 for 1/4 vel 104,
  A5 @ 5/2 for 1/4 vel 106,
  C#6 @ 11/4 for 1/4 vel 110,
  B5 @ 3 for 1/2 vel 106,
  F#5 @ 7/2 for 1/2 vel 100,
  F#5 @ 4 for 3/8 vel 104,
  A5 @ 35/8 for 1/8 vel 100,
  C#6 @ 9/2 for 1/4 vel 110,
  D6 @ 19/4 for 1/4 vel 112,
  C#6 @ 5 for 1/4 vel 106,
  B5 @ 21/4 for 1/4 vel 102,
  A5 @ 11/2 for 1/2 vel 100,
  G#5 @ 6 for 1/4 vel 96,
  F#5 @ 25/4 for 1/4 vel 94,
  E5 @ 13/2 for 1/2 vel 92,
  F#5 @ 7 for 1 whole vel 100
};

let Counter4 = notes span 4 bars {
  B3 @ 0 for 1/2 vel 62,
  A3 @ 1/2 for 1/2 vel 60,
  G3 @ 1 for 1/2 vel 60,
  D3 @ 3/2 for 1/2 vel 58,
  C3 @ 2 for 1/2 vel 60,
  B2 @ 5/2 for 1/2 vel 58,
  A2 @ 3 for 1 whole vel 58
};
let Counter8 = repeat(Counter4, 2);
let Counter12 = repeat(Counter4, 3);
let Counter16 = repeat(Counter4, 4);
let Counter24 = repeat(Counter4, 6);

// --- drums -----------------------------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 127,
  C2 @ 3/8 for 1/16 vel 110,
  C2 @ 3/4 for 1/16 vel 116,
  C2 @ 7/8 for 1/16 vel 100
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 127,
  C2 @ 1/4 for 1/16 vel 106,
  C2 @ 5/8 for 1/16 vel 114,
  C2 @ 3/4 for 1/16 vel 102
};
let KickFill = notes span 1 bars {
  C2 @ 0 for 1/16 vel 127,
  C2 @ 1/2 for 1/16 vel 116,
  C2 @ 5/8 for 1/16 vel 92,
  C2 @ 3/4 for 1/16 vel 112,
  C2 @ 13/16 for 1/16 vel 100,
  C2 @ 7/8 for 1/16 vel 120
};
let KickC = notes span 1 bars {
  C2 @ 0 for 1/16 vel 116,
  C2 @ 1/2 for 1/16 vel 102
};
let Kick4 = sequence(KickA, KickB, KickA, KickFill);
let Kick8 = repeat(Kick4, 2);
let Kick12 = repeat(Kick4, 3);
let Kick16 = repeat(Kick4, 4);
let Kick24 = repeat(Kick4, 6);
let HalfKick8 = repeat(KickC, 8);

let SnareA = notes span 1 bars {
  D2 @ 1/2 for 1/8 vel 127,
  D2 @ 7/8 for 1/32 vel 48
};
let SnareB = notes span 1 bars {
  D2 @ 1/2 for 1/8 vel 127,
  D2 @ 5/8 for 1/32 vel 54,
  D2 @ 7/8 for 1/32 vel 44
};
let SnareFill = notes span 1 bars {
  D2 @ 1/2 for 1/16 vel 106,
  D2 @ 9/16 for 1/16 vel 110,
  D2 @ 5/8 for 1/16 vel 114,
  D2 @ 11/16 for 1/16 vel 118,
  D2 @ 3/4 for 1/16 vel 120,
  D2 @ 13/16 for 1/16 vel 122,
  D2 @ 7/8 for 1/16 vel 126
};
let Snare4 = sequence(SnareA, SnareB, SnareA, SnareFill);
let Snare8 = repeat(Snare4, 2);
let Snare12 = repeat(Snare4, 3);
let Snare16 = repeat(Snare4, 4);
let Snare24 = repeat(Snare4, 6);

let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 32, F#5 @ 1/16 for 1/16 vel 22,
  F#5 @ 1/8 for 1/16 vel 28, F#5 @ 3/16 for 1/16 vel 20,
  F#5 @ 1/4 for 1/16 vel 32, F#5 @ 5/16 for 1/16 vel 22,
  F#5 @ 3/8 for 1/16 vel 28, F#5 @ 7/16 for 1/16 vel 20,
  F#5 @ 1/2 for 1/16 vel 34, F#5 @ 9/16 for 1/16 vel 22,
  F#5 @ 5/8 for 1/16 vel 28, F#5 @ 11/16 for 1/16 vel 20,
  F#5 @ 3/4 for 1/16 vel 32, F#5 @ 13/16 for 1/16 vel 22,
  F#5 @ 7/8 for 1/16 vel 28, F#5 @ 15/16 for 1/16 vel 20
};
let HatB = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 28, F#5 @ 1/4 for 1/16 vel 22,
  F#5 @ 1/2 for 1/16 vel 30, F#5 @ 3/4 for 1/16 vel 22
};
let Hat4 = sequence(HatA, HatB, HatA, HatB);
let Hat8 = repeat(Hat4, 2);
let Hat12 = repeat(Hat4, 3);
let Hat16 = repeat(Hat4, 4);
let Hat24 = repeat(Hat4, 6);

let OpenA = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 42,
  D6 @ 3/8 for 1/16 vel 40,
  D6 @ 5/8 for 1/16 vel 44,
  D6 @ 7/8 for 1/16 vel 40
};
let Open4 = repeat(OpenA, 4);
let Open8 = repeat(Open4, 2);
let Open12 = repeat(Open4, 3);
let Open16 = repeat(Open4, 4);
let Open24 = repeat(Open4, 6);

let ClapA = notes span 1 bars {
  D3 @ 1/2 for 1/16 vel 86,
  D3 @ 3/4 for 1/16 vel 52
};
let Clap4 = repeat(ClapA, 4);
let Clap8 = repeat(Clap4, 2);
let Clap12 = repeat(Clap4, 3);
let Clap16 = repeat(Clap4, 4);
let Clap24 = repeat(Clap4, 6);

let RideA = notes span 1 bars {
  A5 @ 0 for 1/16 vel 36,
  A5 @ 1/8 for 1/16 vel 30,
  A5 @ 1/4 for 1/16 vel 36,
  A5 @ 3/8 for 1/16 vel 30,
  A5 @ 1/2 for 1/16 vel 38,
  A5 @ 5/8 for 1/16 vel 30,
  A5 @ 3/4 for 1/16 vel 36,
  A5 @ 7/8 for 1/16 vel 30
};
let Ride8 = repeat(RideA, 8);
let Ride16 = repeat(RideA, 16);

let Crash4 = notes span 4 bars { C6 @ 0 for 1/2 vel 72 };
let Crash8 = repeat(Crash4, 2);
let Crash12 = repeat(Crash4, 3);
let Crash16 = repeat(Crash4, 4);

let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 127 };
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

let TomFill = notes span 1 bars {
  A1 @ 1/2 for 1/16 vel 82,
  A1 @ 9/16 for 1/16 vel 86,
  G1 @ 5/8 for 1/16 vel 92,
  G1 @ 11/16 for 1/16 vel 96,
  F1 @ 3/4 for 1/16 vel 102,
  F1 @ 13/16 for 1/16 vel 106,
  E1 @ 7/8 for 1/16 vel 110,
  E1 @ 15/16 for 1/16 vel 116
};
let Tom4 = repeat(TomFill, 4);

let Kick7 = notes span 7/8 whole {
  C2 @ 0 for 1/16 vel 110,
  C2 @ 3/8 for 1/16 vel 94,
  C2 @ 5/8 for 1/16 vel 88
};
let Hat7 = notes span 7/8 whole {
  F#5 @ 0 for 1/16 vel 26,
  F#5 @ 1/8 for 1/16 vel 18,
  F#5 @ 2/8 for 1/16 vel 24,
  F#5 @ 3/8 for 1/16 vel 18,
  F#5 @ 4/8 for 1/16 vel 26,
  F#5 @ 5/8 for 1/16 vel 18,
  F#5 @ 6/8 for 1/16 vel 22
};
let Tom7 = notes span 7/8 whole {
  A1 @ 3/8 for 1/16 vel 74,
  G1 @ 5/8 for 1/16 vel 88
};
let Impact7 = notes span 7/8 whole { C1 @ 0 for 1/2 vel 124 };
let Riser7 = notes span 7/2 whole { C6 @ 0 for 7/2 whole vel 54 };

// --- piano and long spans --------------------------------------------------
let PianoCEm = cycle(RPianoC, chordNotes("Em9", E2, E6, 7, 0), 70);
let PianoCC = cycle(RPianoC, chordNotes("Cmaj9", C3, C6, 7, 1), 70);
let PianoCG = cycle(RPianoC, chordNotes("G6", G2, G6, 7, 1), 70);
let PianoCD = cycle(RPianoC, chordNotes("D/F#", D3, D6, 7, 0), 70);
let PianoCAm = cycle(RPianoC, chordNotes("Am9", A2, A5, 7, 0), 70);
let PianoCB7 = cycle(RPianoC, chordNotes("B7b9", B2, B5, 7, 0), 70);
let PianoCCmaj7 = cycle(RPianoC, chordNotes("Cmaj7", C3, C6, 7, 0), 70);
let PianoCD6 = cycle(RPianoC, chordNotes("D6", D3, D6, 7, 1), 70);
let PianoC8 = sequence(PianoCEm, PianoCC, PianoCG, PianoCD, PianoCAm, PianoCB7, PianoCCmaj7, PianoCD6);
let PianoC24 = repeat(PianoC8, 3);

let PianoHigh12 = sequence(PianoHigh8, PianoHighEm, PianoHighC, PianoHighG, PianoHighD);

let Drone8 = notes span 8 bars {
  E1 @ 0 for 8 bars vel 42,
  B1 @ 0 for 8 bars vel 34
};
let Drone14 = notes span 14 whole {
  C2 @ 0 for 14 whole vel 40,
  G2 @ 0 for 14 whole vel 32
};

let LiftGrowl4 = sequence(
    cycle(R8, [F#1, F#1, C#2, F#1, A2, F#1, C#2, E2], 108),
    cycle(R8, [D1, D1, A1, D1, F#2, D1, A1, C#2], 108),
    cycle(R8, [A1, A1, E2, A1, C#3, A1, E2, G#2], 108),
    cycle(R8, [E1, E1, B1, E1, G#2, E1, B1, D2], 108));
let LiftGrowl8 = repeat(LiftGrowl4, 2);
let FinalDropBass16 = sequence(Growl8, LiftGrowl8);
let FinalPad16 = sequence(Pad8, LiftPad8);
let FinalChoir16 = sequence(Choir8, LiftChoir8);
let FinalStr16 = sequence(Str8, LiftStr8);
let FinalBass16 = sequence(Sub8, LiftBass8);
let FinalLead = sequence(ThemeB, ThemeD);
let FinalLeadOct = transpose(FinalLead, 12 st);
let FinalCounter16 = sequence(Counter8, transpose(Counter8, 2 st));
let OutroPad4 = sequence(PadEm, PadC, PadG, PadEm);
let OutroPad8 = repeat(OutroPad4, 2);
let OutroChoir4 = sequence(ChoirEm, ChoirC, ChoirG, ChoirEm);
let OutroChoir8 = repeat(OutroChoir4, 2);
let OutroBass4 = sequence(SubEm, SubC, SubG, SubEm);
let OutroBass8 = repeat(OutroBass4, 2);
let OutroPiano = sequence(ThemeAQuestion, ThemeAAnswer);

// --- tracks ----------------------------------------------------------------
track Kick { asset = KickSample; role = percussion; gain = -2 dB; insert KickEq; insert KickComp; }
track Snare { asset = SnareSample; role = percussion; gain = -4 dB; insert SnareHp; insert SnareTone; insert SnareBody; insert SnareDrive; insert SnareComp; send 0.12 to PlateBus; send 0.1 to Space; }
track Clap { asset = ClapSample; role = percussion; gain = -11 dB; insert SnareTone; send 0.16 to Space; }
track Hats { asset = HatSample; role = percussion; gain = -15 dB; pan = 0.22; insert HatHp; insert HatTone; }
track Open { asset = OpenHatSample; role = percussion; gain = -19 dB; pan = -0.2; insert HatHp; insert HatTone; }
track Ride { asset = RideSample; role = percussion; gain = -18 dB; pan = 0.18; insert RideHp; send 0.14 to Space; }
track Crash { asset = CrashSample; role = percussion; gain = -16 dB; send 0.32 to Space; }
track Impact { asset = ImpactSample; role = percussion; gain = -4 dB; send 0.22 to Space; }
track Riser { asset = RiserSample; role = texture; gain = -15 dB; insert RiserFilter; send 0.2 to Space; }
track Toms { asset = TomSample; role = percussion; gain = -10 dB; pan = -0.18; insert TomDrive; send 0.16 to Space; }
track Sub { asset = VitalSubInst; role = bass; gain = -3 dB; insert BassComp; sidechain BassComp from Kick; }
track Growl { asset = VitalGrowlInst; role = bass; gain = -7 dB; insert GrowlDrive; insert GrowlFilter; insert BassComp; sidechain BassComp from Kick; }
track Reese { asset = VitalBassInst; role = bass; gain = -10 dB; insert BassDrive; insert BassComp; sidechain BassComp from Kick; }
track Pluck { asset = VitalArpInst; role = bass; gain = -12 dB; insert BassComp; sidechain BassComp from Kick; }
track Piano { asset = ConcertPianoInst; role = melodic; gain = -7 dB; insert PianoHp; insert PianoEq; insert PianoBody; insert PianoChorus; insert PianoFilter; insert PianoThrow; send 0.2 to Space; send 0.16 to PlateBus; }
track PianoHigh { asset = ConcertPianoInst; role = melodic; gain = -13 dB; insert HighHp; insert HighChorus; insert PianoFilter; send 0.2 to Space; send 0.14 to EchoBus; }
track Felt { asset = FeltPianoInst; role = harmony; gain = -12 dB; insert FeltHp; insert FeltChorus; send 0.24 to Space; }
track Strings { asset = StringInst; role = harmony; gain = -10 dB; insert StringHp; insert StringChorus; insert StringWidth; insert StringDuck; sidechain StringDuck from Kick; send 0.3 to Space; }
track Cello { asset = CelloInst; role = harmony; gain = -10 dB; insert StringHp; insert StringChorus; send 0.22 to Space; }
track Violin { asset = ViolinInst; role = melodic; gain = -8 dB; insert StringHp; insert StringChorus; send 0.22 to Space; send 0.12 to PlateBus; }
track Lead { asset = VitalLeadInst; role = melodic; gain = -6 dB; insert LeadDrive; insert LeadFilter; insert LeadWidth; insert LeadThrow; send 0.22 to EchoBus; send 0.16 to Space; }
track Lead2 { asset = VitalLead2Inst; role = melodic; gain = -9 dB; insert LeadDrive; insert LeadFilter; send 0.16 to EchoBus; send 0.14 to Space; }
track LeadOct { asset = WideSawInst; role = harmony; gain = -15 dB; insert PianoChorus; send 0.18 to Space; }
track Arp { asset = VitalArpInst; role = melodic; gain = -13 dB; insert ArpFlanger; send 0.2 to EchoBus; }
track Pad { asset = VitalPadInst; role = harmony; gain = -11 dB; insert PadPhaser; insert PadWidth; insert PadDuck; sidechain PadDuck from Kick; send 0.34 to Space; }
track Choir { asset = VitalChoirInst; role = harmony; gain = -12 dB; insert StringWidth; send 0.38 to Space; }
track Halo { asset = VitalBellInst; role = melodic; gain = -11 dB; send 0.22 to EchoBus; send 0.3 to Space; }
track Nocturne { asset = VitalDarkInst; role = texture; gain = -14 dB; insert PadWidth; send 0.45 to Space; }

// --- sections --------------------------------------------------------------
section Intro(8 bars) {
  clip Pad "Intro Pad" { play Pad8; }
  clip Nocturne "Intro Drone" { play Drone8; }
  clip Felt "Intro Felt" at 4 bars { play ThemeAQuestion; }
  clip Halo "Intro Halo" at 4 bars { play ThemeAQuestion; }
  clip Kick "Intro Kick" at 4 bars { play Kick4; }
  clip Hats "Intro Hats" at 4 bars { play Hat4; }
  clip Riser "Intro Riser" at 6 bars { play Riser2; }
  clip Impact "Intro Impact" at 7 bars { play Impact1; }
}

section VerseA(16 bars) {
  clip Pad "VerseA Pad" { play Pad16; }
  clip Choir "VerseA Choir" { play Choir16; }
  clip Strings "VerseA Strings" { play Str16; }
  clip Arp "VerseA Arp" { play Arp16; }
  clip Felt "VerseA Felt" { play Felt16; }
  clip Piano "VerseA Piano" { play PianoA16; }
  clip PianoHigh "VerseA Piano High" { play PianoHigh16; }
  clip Violin "VerseA Q" { play ThemeAQuestion; }
  clip Violin "VerseA A" at 4 bars { play ThemeAAnswer; }
  clip Violin "VerseA Q2" at 8 bars { play ThemeAQuestion; }
  clip Violin "VerseA A2" at 12 bars { play ThemeAAnswer; }
  clip Cello "VerseA Cello" { play Counter16; }
  clip Sub "VerseA Sub" { play Sub16; }
  clip Pluck "VerseA Pluck" at 8 bars { play Pluck8; }
  clip Kick "VerseA Kick" { play Kick16; }
  clip Snare "VerseA Snare" { play Snare16; }
  clip Hats "VerseA Hats" { play Hat16; }
  clip Open "VerseA Open" at 8 bars { play Open8; }
  clip Halo "VerseA Halo" { play ThemeAQuestion; }
}

section VerseB(12 bars) {
  clip Pad "VerseB Pad" { play Pad12; }
  clip Choir "VerseB Choir" { play Choir12; }
  clip Strings "VerseB Strings" { play Str12; }
  clip Arp "VerseB Arp" { play Arp12; }
  clip Felt "VerseB Felt" { play Felt12; }
  clip Piano "VerseB Piano" { play PianoB12; }
  clip PianoHigh "VerseB Piano High" { play PianoHigh12; }
  clip Lead "VerseB Lead" { play ThemeA; }
  clip Lead2 "VerseB Answer" at 8 bars { play ThemeAAnswer; }
  clip Cello "VerseB Cello" { play Counter12; }
  clip Sub "VerseB Sub" { play Sub12; }
  clip Kick "VerseB Kick" { play Kick12; }
  clip Snare "VerseB Snare" { play Snare12; }
  clip Hats "VerseB Hats" { play Hat12; }
  clip Open "VerseB Open" { play Open12; }
  clip Clap "VerseB Clap" { play Clap12; }
  clip Toms "VerseB Toms" at 8 bars { play Tom4; }
  clip Crash "VerseB Crash" { play Crash8; }
  clip Riser "VerseB Riser" at 8 bars { play Riser4; }
  clip Halo "VerseB Halo" at 8 bars { play ThemeBQuestion; }
}

section PreLift(8 bars) {
  clip Pad "PreLift Pad" { play Pad8; }
  clip Choir "PreLift Choir" { play Choir8; }
  clip Strings "PreLift Strings" { play Str8; }
  clip Arp "PreLift Arp" { play Arp8; }
  clip Felt "PreLift Felt" { play Felt8; }
  clip Piano "PreLift Piano" { play PianoB8; }
  clip PianoHigh "PreLift Piano High" { play PianoHigh8; }
  clip Sub "PreLift Sub" { play Sub8; }
  clip Lead "PreLift Lead" at 4 bars { play ThemeBQuestion; }
  clip Kick "PreLift Kick" { play Kick8; }
  clip Snare "PreLift Snare" { play Snare8; }
  clip Hats "PreLift Hats" { play Hat8; }
  clip Open "PreLift Open" { play Open8; }
  clip Clap "PreLift Clap" { play Clap8; }
  clip Toms "PreLift Toms" at 4 bars { play Tom4; }
  clip Riser "PreLift Riser" at 4 bars { play Riser4; }
  clip Impact "PreLift Impact" at 7 bars { play Impact1; }
}

section Drop(24 bars) {
  clip Impact "Drop Impact" { play Impact1; }
  clip Crash "Drop Crash A" { play Crash4; }
  clip Crash "Drop Crash B" at 8 bars { play Crash4; }
  clip Crash "Drop Crash C" at 16 bars { play Crash4; }
  clip Lead "Drop Q" { play ThemeBQuestion; }
  clip Lead "Drop A" at 4 bars { play ThemeBAnswer; }
  clip Lead "Drop Alt" at 8 bars { play ThemeBAlt; }
  clip Lead "Drop Full" at 16 bars { play ThemeB; }
  clip Lead2 "Drop Double A" at 8 bars { play ThemeBAnswer; }
  clip Lead2 "Drop Double B" at 16 bars { play ThemeBQuestion; }
  clip LeadOct "Drop Octave" at 16 bars { play transpose(ThemeB, 12 st); }
  clip Sub "Drop Sub" { play Sub24; }
  clip Growl "Drop Growl" at 8 bars { play Growl16; }
  clip Reese "Drop Reese" at 16 bars { play Reese8; }
  clip Pluck "Drop Pluck" { play Pluck16; }
  clip Piano "Drop Piano" { play PianoC24; }
  clip PianoHigh "Drop Piano High" at 8 bars { play PianoHigh16; }
  clip Felt "Drop Felt" at 16 bars { play Felt8; }
  clip Pad "Drop Pad" at 8 bars { play Pad16; }
  clip Strings "Drop Strings" at 8 bars { play Str16; }
  clip Choir "Drop Choir" at 16 bars { play Choir8; }
  clip Cello "Drop Cello" { play Counter24; }
  clip Kick "Drop Kick" { play Kick24; }
  clip Snare "Drop Snare" { play Snare24; }
  clip Snare "Drop Fill A" at 7 bars { play SnareFill; }
  clip Snare "Drop Fill B" at 15 bars { play SnareFill; }
  clip Clap "Drop Clap" { play Clap24; }
  clip Hats "Drop Hats" { play Hat24; }
  clip Open "Drop Open" { play Open24; }
  clip Ride "Drop Ride" at 16 bars { play Ride8; }
  clip Toms "Drop Toms" at 20 bars { play Tom4; }
  clip Riser "Drop Riser" at 20 bars { play Riser4; }
  clip Halo "Drop Halo" at 16 bars { play ThemeBQuestion; }
}

section Break(16 bars) meter 7/8 grouping 2+2+3 {
  clip Pad "Break Pad" { play Pad7x16; }
  clip Choir "Break Choir" { play Choir7x16; }
  clip Piano "Break Piano" { play Piano7x16; }
  clip PianoHigh "Break Piano High" { play PianoHigh7x16; }
  clip Felt "Break Felt" { play Felt7x16; }
  clip Sub "Break Sub" { play Bass7x16; }
  clip Nocturne "Break Drone" { play Drone14; }
  clip Kick "Break Kick" { play repeat(Kick7, 16); }
  clip Hats "Break Hats" { play repeat(Hat7, 16); }
  clip Toms "Break Toms" { play repeat(Tom7, 16); }
  clip Violin "Break Violin A" { play ThemeC; }
  clip Choir "Break Choir B" at 4 bars { play ThemeC2; }
  clip Halo "Break Halo" at 8 bars { play ThemeCBridge; }
  clip Violin "Break Violin B" at 12 bars { play ThemeC2; }
  clip Impact "Break Impact A" { play Impact7; }
  clip Impact "Break Impact B" at 8 bars { play Impact7; }
  clip Riser "Break Riser" at 12 bars { play Riser7; }
}

section Bridge(8 bars) {
  clip Pad "Bridge Pad" { play Pad8; }
  clip Choir "Bridge Choir" { play Choir8; }
  clip Strings "Bridge Strings" { play Str8; }
  clip Piano "Bridge Piano" { play PianoB8; }
  clip PianoHigh "Bridge Piano High" { play PianoHigh8; }
  clip Felt "Bridge Felt" { play Felt8; }
  clip Violin "Bridge Violin" at 4 bars { play ThemeAQuestion; }
  clip Cello "Bridge Cello" { play Counter8; }
  clip Sub "Bridge Sub" { play Sub8; }
  clip Kick "Bridge Kick" { play HalfKick8; }
  clip Hats "Bridge Hats" { play Hat8; }
  clip Lead "Bridge Lead" at 4 bars { play ThemeBQuestion; }
  clip Halo "Bridge Halo" { play ThemeAQuestion; }
  clip Crash "Bridge Crash" { play Crash4; }
  clip Riser "Bridge Riser" at 4 bars { play Riser4; }
}

section Build(8 bars) {
  clip Pad "Build Pad" { play Pad8; }
  clip Choir "Build Choir" { play Choir8; }
  clip Strings "Build Strings" { play Str8; }
  clip Arp "Build Arp" { play Arp8; }
  clip Piano "Build Piano" { play PianoB8; }
  clip PianoHigh "Build Piano High" { play PianoHigh8; }
  clip Felt "Build Felt" { play Felt8; }
  clip Sub "Build Sub" { play Sub8; }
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
  clip Crash "Drop2 Crash A" { play Crash4; }
  clip Crash "Drop2 Crash B" at 8 bars { play Crash4; }
  clip Crash "Drop2 Crash C" at 16 bars { play Crash4; }
  clip Lead "Drop2 Alt" { play ThemeBAlt; }
  clip Lead "Drop2 Full" at 8 bars { play ThemeB; }
  clip Lead "Drop2 Return" at 16 bars { play ThemeBAlt; }
  clip Lead2 "Drop2 Answer A" at 8 bars { play ThemeB; }
  clip Lead2 "Drop2 Answer B" at 16 bars { play ThemeBAlt; }
  clip LeadOct "Drop2 Octave" at 16 bars { play transpose(ThemeBAlt, 12 st); }
  clip Sub "Drop2 Sub" { play Sub24; }
  clip Growl "Drop2 Growl" { play Growl16; }
  clip Reese "Drop2 Reese" at 8 bars { play Reese8x2; }
  clip Pluck "Drop2 Pluck" at 16 bars { play Pluck8; }
  clip Piano "Drop2 Piano" { play PianoC24; }
  clip PianoHigh "Drop2 Piano High" at 8 bars { play PianoHigh16; }
  clip Felt "Drop2 Felt" at 8 bars { play Felt16; }
  clip Pad "Drop2 Pad" { play Pad24; }
  clip Strings "Drop2 Strings" { play Str24; }
  clip Choir "Drop2 Choir" at 8 bars { play Choir16; }
  clip Cello "Drop2 Cello" { play Counter24; }
  clip Kick "Drop2 Kick" { play Kick24; }
  clip Snare "Drop2 Snare" { play Snare24; }
  clip Snare "Drop2 Fill A" at 7 bars { play SnareFill; }
  clip Snare "Drop2 Fill B" at 15 bars { play SnareFill; }
  clip Clap "Drop2 Clap" { play Clap24; }
  clip Hats "Drop2 Hats" { play Hat24; }
  clip Open "Drop2 Open" { play Open24; }
  clip Ride "Drop2 Ride" at 8 bars { play Ride16; }
  clip Toms "Drop2 Toms" at 20 bars { play Tom4; }
  clip Riser "Drop2 Riser" at 20 bars { play Riser4; }
}

section Final(16 bars) {
  clip Impact "Final Impact A" { play Impact1; }
  clip Impact "Final Impact B" at 8 bars { play Impact1; }
  clip Crash "Final Crash A" { play Crash4; }
  clip Crash "Final Crash B" at 8 bars { play Crash4; }
  clip Ride "Final Ride" { play Ride16; }
  clip Pad "Final Pad" { play FinalPad16; }
  clip Choir "Final Choir" { play FinalChoir16; }
  clip Strings "Final Strings" { play FinalStr16; }
  clip Lead "Final Lead" { play FinalLead; }
  clip Lead2 "Final Answer" at 8 bars { play ThemeD; }
  clip LeadOct "Final Octave" { play FinalLeadOct; }
  clip Cello "Final Cello" { play FinalCounter16; }
  clip Sub "Final Sub" { play FinalBass16; }
  clip Growl "Final Growl" { play FinalDropBass16; }
  clip Piano "Final Piano" { play PianoB16; }
  clip PianoHigh "Final Piano High" { play PianoHigh16; }
  clip Felt "Final Felt" { play Felt16; }
  clip Kick "Final Kick" { play Kick16; }
  clip Snare "Final Snare" { play Snare16; }
  clip Clap "Final Clap" { play Clap16; }
  clip Hats "Final Hats" { play Hat16; }
  clip Open "Final Open" { play Open16; }
}

section Outro(8 bars) {
  clip Pad "Outro Pad" { play OutroPad8; }
  clip Choir "Outro Choir" { play OutroChoir8; }
  clip Piano "Outro Piano" { play OutroPiano; }
  clip PianoHigh "Outro Piano High" { play PianoHigh8; }
  clip Felt "Outro Felt" { play Felt8; }
  clip Violin "Outro Violin" { play ThemeA; }
  clip Halo "Outro Halo" { play ThemeAQuestion; }
  clip Cello "Outro Cello" { play Counter8; }
  clip Sub "Outro Sub" { play OutroBass8; }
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
  insert MasterTone;
  insert MasterWarmth;
  insert MasterComp;
  insert MasterWidth;
  insert MasterLimit;
  gain = 1.0 dB;
}

// --- automation ------------------------------------------------------------
curve MasterArc on musical for 146 whole = keyframes {
  0: 0.58 linear,
  8: 0.72 linear,
  24: 0.82 linear,
  36: 0.94 linear,
  44: 1.0 linear,
  60: 0.95 linear,
  68: 0.8 linear,
  82: 0.64 linear,
  90: 0.82 linear,
  98: 1.0 linear,
  122: 1.0 linear,
  138: 0.95 linear,
  146: 0.0 smoothstep
};
curve LeadSweep on musical for 146 whole = keyframes {
  0: 1000 linear,
  24: 2400 smoothstep,
  36: 5200 smoothstep,
  44: 15000 smoothstep,
  60: 10000 linear,
  68: 3400 smoothstep,
  82: 1400 smoothstep,
  90: 3200 smoothstep,
  98: 16000 smoothstep,
  122: 12000 linear,
  130: 14000 smoothstep,
  138: 3600 smoothstep,
  146: 1000 smoothstep
};
curve PianoSweep on musical for 146 whole = keyframes {
  0: 12000 linear,
  44: 12000 linear,
  68: 7000 smoothstep,
  82: 4800 smoothstep,
  98: 12000 smoothstep,
  122: 10000 linear,
  138: 6000 smoothstep,
  146: 6000 linear
};
curve GrowlSweep on musical for 146 whole = keyframes {
  0: 500 linear,
  52: 500 linear,
  56: 1400 smoothstep,
  60: 700 smoothstep,
  68: 400 smoothstep,
  98: 600 linear,
  106: 1800 smoothstep,
  114: 900 smoothstep,
  122: 500 smoothstep,
  146: 500 linear
};
curve LeadThrowCurve on musical for 146 whole = keyframes {
  0: 0.03 linear,
  44: 0.04 linear,
  47: 0.32 smoothstep,
  48: 0.06 smoothstep,
  51: 0.3 smoothstep,
  52: 0.06 smoothstep,
  55: 0.32 smoothstep,
  56: 0.06 smoothstep,
  59: 0.3 smoothstep,
  60: 0.06 smoothstep,
  67: 0.4 smoothstep,
  68: 0.05 smoothstep,
  98: 0.04 linear,
  101: 0.32 smoothstep,
  102: 0.06 smoothstep,
  105: 0.3 smoothstep,
  106: 0.06 smoothstep,
  113: 0.36 smoothstep,
  114: 0.05 smoothstep,
  121: 0.4 smoothstep,
  122: 0.05 smoothstep,
  146: 0.03 linear
};
curve PadPhaserArc on musical for 146 whole = keyframes {
  0: 0.1 linear,
  36: 0.26 linear,
  44: 0.36 linear,
  68: 0.18 linear,
  82: 0.14 linear,
  98: 0.4 linear,
  122: 0.3 linear,
  138: 0.16 linear,
  146: 0.1 linear
};
curve RiserSweep on musical for 146 whole = keyframes {
  0: 400 linear,
  6: 400 linear,
  8: 9000 smoothstep,
  12: 400 smoothstep,
  32: 400 linear,
  36: 12000 smoothstep,
  40: 400 smoothstep,
  44: 15000 smoothstep,
  64: 400 smoothstep,
  68: 11000 smoothstep,
  78: 400 smoothstep,
  82: 12000 smoothstep,
  92: 400 smoothstep,
  98: 15000 smoothstep,
  118: 400 smoothstep,
  122: 15000 smoothstep,
  142: 400 smoothstep,
  146: 400 linear
};

automation master.volume = MasterArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Lead2.LeadFilter.frequency = LeadSweep;
automation Piano.PianoFilter.frequency = PianoSweep;
automation PianoHigh.PianoFilter.frequency = PianoSweep;
automation Growl.GrowlFilter.frequency = GrowlSweep;
automation Lead.LeadThrow.mix = LeadThrowCurve;
automation Pad.PadPhaser.mix = PadPhaserArc;
automation Riser.RiserFilter.frequency = RiserSweep;

export wav("refract.wav");
