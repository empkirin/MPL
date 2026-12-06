// FAULTLINE - 150 BPM, F minor, half-time bass music.
//
// Written with the `virtual-riot-production` skill:
//   SEED      "clean but cracking" = stable Fm9 harmony + steady pulse +
//             a bass line that slowly distorts + sudden holes.
//   HOOK      Q + A, 4 bars. Fingerprint = 3+3+2 / 3+4 sixteenth cell,
//             a leap up (5th/6th) then a step-down sigh, 1/16 rest at bar end.
//   CONTRAST  Drop = hook + groove + space. 7/8 "Switch" is the fault line.
//   FORM      95 whole notes = 152.0 s at 150 BPM.
//
// Section map (whole-note start):
//   0  Intro 8 | 8 Build1 8 | 16 Drop1 16 | 32 Break 8 | 40 Build2 8
//   48 Drop2 16 | 64 Switch 7 (8 bars of 7/8) | 71 Drop3 16 | 87 Outro 8

import "std/harmony.mpl";

project Faultline {
  tempo = 150 bpm;
  meter = 4/4;
  key = F minor;
}

// --- assets ----------------------------------------------------------------
asset LeadInst   = instrument("VitalSeraph");
asset DoubleInst = instrument("VitalEmber");
asset OctInst    = instrument("VitalPrism");
asset ColourInst = instrument("VitalPrism");
asset ArpInst    = instrument("VitalCrystal");
asset PadInst    = instrument("VitalAurora");
asset ChoirInst  = instrument("VitalChoir");
asset BellInst   = instrument("VitalHalo");
asset SubInst    = instrument("VitalAbyss");
asset GrowlInst  = instrument("VitalMaw");
asset ReeseInst  = instrument("VitalRift");
asset StabInst   = instrument("WideSaw");
asset PianoInst  = instrument("ConcertPiano");
asset FeltInst   = instrument("FeltPiano");
asset StringInst = instrument("StringEnsemble");
asset CelloInst  = instrument("Cello");

asset KickSample    = sample("DubstepKick");
asset SnareSample   = sample("DubstepSnareClean");
asset ClapSample    = sample("ClapDesign");
asset HatSample     = sample("HatDesign");
asset OpenHatSample = sample("OpenHat");
asset RideSample    = sample("RideCymbal");
asset CrashSample   = sample("CrashCymbal");
asset TomSample     = sample("TomDesign");
asset ImpactSample  = sample("ImpactHit");
asset RiserSample   = sample("RiserDrums");

// --- processors ------------------------------------------------------------
processor LeadDrive  = drive { drive = 4.5 dB; tone = 0.55; mix = 0.55; };
processor LeadFilter = biquad { mode = lowpass; frequency = 9000 Hz; q = 0.9; };
processor LeadWidth  = stereowidth { width = 1.22; mono = 0.1; };
processor DoubleHp   = biquad { mode = highpass; frequency = 260 Hz; q = 0.7; };
processor OctDrive   = drive { drive = 3 dB; tone = 0.7; mix = 0.4; };
processor ColourEq   = biquad { mode = peaking; frequency = 1750 Hz; q = 6.5; gain = 6.5 dB; };
processor ColourDrive= drive { drive = 6 dB; tone = 0.6; mix = 0.5; };
processor ColourHp   = biquad { mode = highpass; frequency = 180 Hz; q = 0.7; };
processor ArpHp      = biquad { mode = highpass; frequency = 320 Hz; q = 0.7; };
processor ArpFlange  = flanger { rate = 0.21 Hz; depth = 0.66; feedback = 0.4; mix = 0.26; };
processor PadHp      = biquad { mode = highpass; frequency = 140 Hz; q = 0.7; };
processor PadFilter  = biquad { mode = lowpass; frequency = 6000 Hz; q = 0.6; };
processor PadPhaser  = phaser { rate = 0.12 Hz; depth = 0.75; feedback = 0.38; mix = 0.28; };
processor PadWidth   = stereowidth { width = 1.38; mono = 0.18; };
processor ChoirHp    = biquad { mode = highpass; frequency = 220 Hz; q = 0.7; };
processor ChoirWidth = stereowidth { width = 1.3; mono = 0.14; };
processor StrHp      = biquad { mode = highpass; frequency = 110 Hz; q = 0.7; };
processor StrChorus  = chorus { rate = 0.2 Hz; depth = 0.36; mix = 0.24; };
processor StrWidth   = stereowidth { width = 1.32; mono = 0.12; };
processor PianoHp    = biquad { mode = highpass; frequency = 85 Hz; q = 0.7; };
processor PianoEq    = biquad { mode = peaking; frequency = 3100 Hz; q = 0.8; gain = 2.0 dB; };
processor PianoFilter= biquad { mode = lowpass; frequency = 12000 Hz; q = 0.6; };
processor BellHp     = biquad { mode = highpass; frequency = 900 Hz; q = 0.7; };
processor BellWidth  = stereowidth { width = 1.4; mono = 0.08; };
processor SubDrive   = drive { drive = 3 dB; tone = 0.3; mix = 0.3; };
processor SubComp    = compressor { threshold = -20 dB; ratio = 5; attack = 6 ms; release = 90 ms; makeup = 2 dB; };
processor SubMono    = stereowidth { width = 0.1; mono = 1.0; };
processor GrowlDrive = drive { drive = 9 dB; tone = 0.42; mix = 0.65; };
processor GrowlFilter= biquad { mode = lowpass; frequency = 1600 Hz; q = 1.1; };
processor ReeseComp  = compressor { threshold = -18 dB; ratio = 3.5; attack = 5 ms; release = 90 ms; makeup = 2.5 dB; };
processor GrowlComp  = compressor { threshold = -18 dB; ratio = 4; attack = 5 ms; release = 80 ms; makeup = 3 dB; };
processor GunFilter  = biquad { mode = lowpass; frequency = 2600 Hz; q = 1.4; };
processor GunDrive   = drive { drive = 7 dB; tone = 0.5; mix = 0.55; };
processor ReeseDrive = drive { drive = 5 dB; tone = 0.35; mix = 0.5; };
processor ReeseWidth = stereowidth { width = 1.25; mono = 0.35; };
processor KickEq     = biquad { mode = lowshelf; frequency = 68 Hz; q = 0.7; gain = 4.5 dB; };
processor KickComp   = compressor { threshold = -15 dB; ratio = 4.5; attack = 2 ms; release = 60 ms; makeup = 3 dB; };
processor SnareHp    = biquad { mode = highpass; frequency = 820 Hz; q = 0.75; };
processor SnareComp  = compressor { threshold = -18 dB; ratio = 3.5; attack = 3 ms; release = 70 ms; makeup = 2.5 dB; };
processor HatHp      = biquad { mode = highpass; frequency = 6200 Hz; q = 0.7; };
processor ClapHp     = biquad { mode = highpass; frequency = 700 Hz; q = 0.7; };
processor RideHp     = biquad { mode = highpass; frequency = 3800 Hz; q = 0.65; };
processor TomDrive   = drive { drive = 4 dB; tone = 0.55; mix = 0.4; };
processor RiserFilter= biquad { mode = highpass; frequency = 700 Hz; q = 1.2; };
processor Hall       = reverb { room = 0.84; damping = 0.32; mix = 0.7; };
processor Echo       = pingpong { time = 300 ms; feedback = 0.44; mix = 0.3; };
processor MasterGlue = compressor { threshold = -24 dB; ratio = 3.2; attack = 12 ms; release = 180 ms; makeup = 9 dB; };
processor MasterTone = biquad { mode = highshelf; frequency = 8500 Hz; q = 0.7; gain = 1.0 dB; };
processor MasterWarm = biquad { mode = lowshelf; frequency = 190 Hz; q = 0.7; gain = 0.6 dB; };
processor MasterWidth= stereowidth { width = 1.12; mono = 0.1; };
processor MasterLimit= limiter { ceiling = -9.7 dB; attack = 4 ms; release = 90 ms; };

bus Space { insert Hall; gain = -9 dB; }
bus EchoBus { insert Echo; gain = -8 dB; }

// --- rhythm cells ----------------------------------------------------------
let RWhole = rhythm { hit 1 whole };
let R8  = rhythm { hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8 };
let R16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16
};
let RStab = rhythm { rest 1/8, hit 1/8, rest 1/8, hit 1/8, rest 1/8, hit 1/8, rest 1/8, hit 1/8 };
let R7  = rhythm { hit 7/8 };
let R7x2= rhythm { hit 7/4 whole };

// --- harmony: F minor 8-bar cycle -----------------------------------------
// Fm9 | Dbmaj9 | Ab6 | Eb/G | Bbm9 | Gbmaj7 | Dbmaj7 | C7b9
let PadFm  = cycle(RWhole, chordNotes("Fm9", F3, F5, 5, 0), 54);
let PadDb  = cycle(RWhole, chordNotes("Dbmaj9", Db3, Db5, 5, 0), 54);
let PadAb  = cycle(RWhole, chordNotes("Ab6", Ab3, Ab5, 5, 1), 52);
let PadEb  = cycle(RWhole, chordNotes("Eb/G", Eb3, Eb5, 5, 0), 54);
let PadBbm = cycle(RWhole, chordNotes("Bbm9", Bb2, Bb4, 5, 0), 54);
let PadGb  = cycle(RWhole, chordNotes("Gbmaj7", Gb2, Gb4, 5, 0), 54);
let PadDb7 = cycle(RWhole, chordNotes("Dbmaj7", Db3, Db5, 5, 1), 54);
let PadC7  = cycle(RWhole, chordNotes("C7b9", C3, C5, 5, 0), 54);
let Pad8   = sequence(PadFm, PadDb, PadAb, PadEb, PadBbm, PadGb, PadDb7, PadC7);
let Pad4   = sequence(PadFm, PadDb, PadAb, PadEb);
let Pad16  = repeat(Pad8, 2);
let Pad48  = repeat(Pad8, 6);

let ChoirFm = cycle(RWhole, chordNotes("Fm9", F4, F5, 4, 0), 44);
let ChoirDb = cycle(RWhole, chordNotes("Dbmaj9", Db4, Db5, 4, 0), 44);
let ChoirAb = cycle(RWhole, chordNotes("Ab6", Ab4, Ab5, 4, 1), 42);
let ChoirEb = cycle(RWhole, chordNotes("Eb/G", Eb4, Eb5, 4, 0), 44);
let ChoirBbm= cycle(RWhole, chordNotes("Bbm9", Bb3, Bb4, 4, 0), 44);
let ChoirGb = cycle(RWhole, chordNotes("Gbmaj7", Gb3, Gb4, 4, 0), 44);
let ChoirDb7= cycle(RWhole, chordNotes("Dbmaj7", Db4, Db5, 4, 1), 44);
let ChoirC7 = cycle(RWhole, chordNotes("C7b9", C4, C5, 4, 0), 44);
let Choir8  = sequence(ChoirFm, ChoirDb, ChoirAb, ChoirEb, ChoirBbm, ChoirGb, ChoirDb7, ChoirC7);

let StrFm  = cycle(RWhole, chordNotes("Fm9", F2, F4, 4, 0), 46);
let StrDb  = cycle(RWhole, chordNotes("Dbmaj9", Db2, Db4, 4, 0), 46);
let StrAb  = cycle(RWhole, chordNotes("Ab6", Ab2, Ab4, 4, 1), 44);
let StrEb  = cycle(RWhole, chordNotes("Eb/G", Eb2, Eb4, 4, 0), 46);
let StrBbm = cycle(RWhole, chordNotes("Bbm9", Bb1, Bb3, 4, 0), 46);
let StrGb  = cycle(RWhole, chordNotes("Gbmaj7", Gb1, Gb3, 4, 0), 46);
let StrDb7 = cycle(RWhole, chordNotes("Dbmaj7", Db2, Db4, 4, 1), 46);
let StrC7  = cycle(RWhole, chordNotes("C7b9", C2, C4, 4, 0), 46);
let Str8   = sequence(StrFm, StrDb, StrAb, StrEb, StrBbm, StrGb, StrDb7, StrC7);

// --- harmony: G minor lift (Drop3 bars 8-15) -------------------------------
// Gm9 | Ebmaj9 | Bb6 | F/A | Cm9 | Abmaj7 | Ebmaj7 | D7b9
let LiftGm  = cycle(RWhole, chordNotes("Gm9", G3, G5, 5, 0), 56);
let LiftEb  = cycle(RWhole, chordNotes("Ebmaj9", Eb3, Eb5, 5, 0), 56);
let LiftBb  = cycle(RWhole, chordNotes("Bb6", Bb3, Bb5, 5, 1), 54);
let LiftF   = cycle(RWhole, chordNotes("F/A", F3, F5, 5, 0), 56);
let LiftCm  = cycle(RWhole, chordNotes("Cm9", C3, C5, 5, 0), 56);
let LiftAb  = cycle(RWhole, chordNotes("Abmaj7", Ab2, Ab4, 5, 0), 56);
let LiftEb7 = cycle(RWhole, chordNotes("Ebmaj7", Eb3, Eb5, 5, 1), 56);
let LiftD7  = cycle(RWhole, chordNotes("D7b9", D3, D5, 5, 0), 56);
let LiftPad8= sequence(LiftGm, LiftEb, LiftBb, LiftF, LiftCm, LiftAb, LiftEb7, LiftD7);

let LiftChGm  = cycle(RWhole, chordNotes("Gm9", G4, G5, 4, 0), 44);
let LiftChEb  = cycle(RWhole, chordNotes("Ebmaj9", Eb4, Eb5, 4, 0), 44);
let LiftChBb  = cycle(RWhole, chordNotes("Bb6", Bb4, Bb5, 4, 1), 42);
let LiftChF   = cycle(RWhole, chordNotes("F/A", F4, F5, 4, 0), 44);
let LiftChCm  = cycle(RWhole, chordNotes("Cm9", C4, C5, 4, 0), 44);
let LiftChAb  = cycle(RWhole, chordNotes("Abmaj7", Ab3, Ab4, 4, 0), 44);
let LiftChEb7 = cycle(RWhole, chordNotes("Ebmaj7", Eb4, Eb5, 4, 1), 44);
let LiftChD7  = cycle(RWhole, chordNotes("D7b9", D4, D5, 4, 0), 44);
let LiftChoir8= sequence(LiftChGm, LiftChEb, LiftChBb, LiftChF, LiftChCm, LiftChAb, LiftChEb7, LiftChD7);

let LiftStrGm  = cycle(RWhole, chordNotes("Gm9", G2, G4, 4, 0), 46);
let LiftStrEb  = cycle(RWhole, chordNotes("Ebmaj9", Eb2, Eb4, 4, 0), 46);
let LiftStrBb  = cycle(RWhole, chordNotes("Bb6", Bb2, Bb4, 4, 1), 44);
let LiftStrF   = cycle(RWhole, chordNotes("F/A", F2, F4, 4, 0), 46);
let LiftStrCm  = cycle(RWhole, chordNotes("Cm9", C2, C4, 4, 0), 46);
let LiftStrAb  = cycle(RWhole, chordNotes("Abmaj7", Ab1, Ab3, 4, 0), 46);
let LiftStrEb7 = cycle(RWhole, chordNotes("Ebmaj7", Eb2, Eb4, 4, 1), 46);
let LiftStrD7  = cycle(RWhole, chordNotes("D7b9", D2, D4, 4, 0), 46);
let LiftStr8   = sequence(LiftStrGm, LiftStrEb, LiftStrBb, LiftStrF, LiftStrCm, LiftStrAb, LiftStrEb7, LiftStrD7);

// --- hook ------------------------------------------------------------------
// Fingerprint: 3+3+2 then 3+4 sixteenths, 1/16 rest at the bar end.
let ThemeQ = notes span 2 bars {
  C5  @ 0    for 3/16 vel 104,
  Ab5 @ 3/16 for 3/16 vel 118,
  F5  @ 6/16 for 2/16 vel 100,
  Eb5 @ 8/16 for 3/16 vel 96,
  F5  @ 11/16 for 4/16 vel 92,
  Db5 @ 1    for 3/16 vel 100,
  Ab5 @ 19/16 for 3/16 vel 112,
  F5  @ 22/16 for 2/16 vel 98,
  Db5 @ 24/16 for 3/16 vel 94,
  Eb5 @ 27/16 for 4/16 vel 90
};
let ThemeA = notes span 2 bars {
  C6  @ 0    for 3/16 vel 110,
  Ab5 @ 3/16 for 3/16 vel 104,
  Eb5 @ 6/16 for 2/16 vel 98,
  F5  @ 8/16 for 3/16 vel 100,
  Ab5 @ 11/16 for 4/16 vel 96,
  Bb5 @ 1    for 3/16 vel 108,
  G5  @ 19/16 for 3/16 vel 102,
  Eb5 @ 22/16 for 2/16 vel 96,
  F5  @ 24/16 for 5/16 vel 98,
  Ab5 @ 29/16 for 2/16 vel 92
};
let Theme = sequence(ThemeQ, ThemeA);

let ThemeA2 = notes span 2 bars {
  C6  @ 0    for 3/16 vel 110,
  Ab5 @ 3/16 for 3/16 vel 104,
  Eb5 @ 6/16 for 2/16 vel 98,
  F5  @ 8/16 for 3/16 vel 100,
  Ab5 @ 11/16 for 4/16 vel 96,
  Bb5 @ 1    for 3/16 vel 108,
  G5  @ 19/16 for 3/16 vel 102,
  Eb5 @ 22/16 for 2/16 vel 96,
  F5  @ 24/16 for 3/16 vel 100,
  G5  @ 27/16 for 2/16 vel 104,
  Bb5 @ 29/16 for 3/16 vel 110
};
let ThemeVar = sequence(ThemeQ, ThemeA2);

let ThemeLift  = transpose(Theme, 2 st);
let ThemeALift = transpose(ThemeA, 2 st);
let ThemeDbl   = stretch(Theme, 1/2);
let ThemeDblLift = transpose(ThemeDbl, 2 st);
let ThemeHalf  = stretch(Theme, 2);

// 7/8 counter-theme: same 3+3+2 cell, minor second, unresolved Gb.
let ThemeC = notes span 7/4 whole {
  C5  @ 0     for 3/16 vel 108,
  Db5 @ 3/16  for 3/16 vel 114,
  C5  @ 6/16  for 2/16 vel 100,
  Ab4 @ 8/16  for 6/16 vel 96,
  C5  @ 14/16 for 3/16 vel 108,
  Db5 @ 17/16 for 3/16 vel 114,
  C5  @ 20/16 for 2/16 vel 100,
  Gb5 @ 22/16 for 6/16 vel 104
};

// --- drum material ---------------------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0    for 1/16 vel 127,
  C2 @ 3/16 for 1/16 vel 92,
  C2 @ 8/16 for 1/16 vel 118,
  C2 @ 11/16 for 1/16 vel 100
};
let KickB = notes span 1 bars {
  C2 @ 0    for 1/16 vel 126,
  C2 @ 3/16 for 1/16 vel 90,
  C2 @ 6/16 for 1/16 vel 96,
  C2 @ 8/16 for 1/16 vel 118,
  C2 @ 14/16 for 1/16 vel 104
};
let KickRoll = notes span 1 bars {
  C2 @ 0    for 1/16 vel 127,
  C2 @ 3/16 for 1/16 vel 94,
  C2 @ 6/16 for 1/16 vel 100,
  C2 @ 8/16 for 1/16 vel 118,
  C2 @ 10/16 for 1/16 vel 96,
  C2 @ 12/16 for 1/16 vel 108,
  C2 @ 14/16 for 1/16 vel 112
};
let KickHole = notes span 1 bars {
  C2 @ 0    for 1/16 vel 127,
  C2 @ 3/16 for 1/16 vel 92,
  C2 @ 6/16 for 1/16 vel 98,
  C2 @ 8/16 for 1/16 vel 118,
  C2 @ 11/16 for 1/16 vel 104
};
let Kick8 = sequence(KickA, KickB, KickA, KickB, KickA, KickB, KickA, KickRoll);
let Kick16 = repeat(Kick8, 2);
let KickBuild8 = sequence(KickA, KickA, KickB, KickA, KickA, KickB, KickA, KickHole);

let SnareA = notes span 1 bars {
  D2 @ 8/16  for 1/16 vel 126,
  D2 @ 15/16 for 1/16 vel 46
};
let SnareB = notes span 1 bars {
  D2 @ 7/16  for 1/16 vel 42,
  D2 @ 8/16  for 1/16 vel 126,
  D2 @ 15/16 for 1/16 vel 52
};
let SnareRoll = notes span 1 bars {
  D2 @ 0     for 1/16 vel 44,
  D2 @ 1/16  for 1/16 vel 48,
  D2 @ 2/16  for 1/16 vel 52,
  D2 @ 3/16  for 1/16 vel 56,
  D2 @ 4/16  for 1/16 vel 62,
  D2 @ 5/16  for 1/16 vel 66,
  D2 @ 6/16  for 1/16 vel 72,
  D2 @ 7/16  for 1/16 vel 78,
  D2 @ 8/16  for 1/16 vel 84,
  D2 @ 9/16  for 1/16 vel 90,
  D2 @ 10/16 for 1/16 vel 96,
  D2 @ 11/16 for 1/16 vel 102,
  D2 @ 12/16 for 1/16 vel 108,
  D2 @ 13/16 for 1/16 vel 114,
  D2 @ 14/16 for 1/16 vel 118,
  D2 @ 15/16 for 1/16 vel 124
};
let Snare8 = sequence(SnareA, SnareB, SnareA, SnareB, SnareA, SnareB, SnareA, SnareRoll);
let Snare16 = repeat(Snare8, 2);
let SnareBuild8 = sequence(SnareA, SnareB, SnareA, SnareB, SnareA, SnareB, SnareRoll, SnareRoll);

let Hat16A = notes span 1 bars {
  F#5 @ 0     for 1/16 vel 44, F#5 @ 1/16  for 1/16 vel 24,
  F#5 @ 2/16  for 1/16 vel 32, F#5 @ 3/16  for 1/16 vel 24,
  F#5 @ 4/16  for 1/16 vel 42, F#5 @ 5/16  for 1/16 vel 24,
  F#5 @ 6/16  for 1/16 vel 32, F#5 @ 7/16  for 1/16 vel 24,
  F#5 @ 8/16  for 1/16 vel 46, F#5 @ 9/16  for 1/16 vel 24,
  F#5 @ 10/16 for 1/16 vel 32, F#5 @ 11/16 for 1/16 vel 24,
  F#5 @ 12/16 for 1/16 vel 42, F#5 @ 13/16 for 1/16 vel 26,
  F#5 @ 14/16 for 1/16 vel 34, F#5 @ 15/16 for 1/16 vel 24
};
let Hat16B = notes span 1 bars {
  F#5 @ 0     for 1/16 vel 40, F#5 @ 1/16  for 1/16 vel 22,
  F#5 @ 2/16  for 1/16 vel 30, F#5 @ 3/16  for 1/16 vel 22,
  F#5 @ 5/16  for 1/16 vel 28, F#5 @ 7/16  for 1/16 vel 22,
  F#5 @ 8/16  for 1/16 vel 42, F#5 @ 9/16  for 1/16 vel 22,
  F#5 @ 10/16 for 1/16 vel 30, F#5 @ 11/16 for 1/16 vel 22,
  F#5 @ 13/16 for 1/16 vel 28, F#5 @ 14/16 for 1/16 vel 32
};
let Hat8A = notes span 1 bars {
  F#5 @ 0     for 1/16 vel 40, F#5 @ 2/16 for 1/16 vel 24,
  F#5 @ 4/16  for 1/16 vel 36, F#5 @ 6/16 for 1/16 vel 24,
  F#5 @ 8/16  for 1/16 vel 42, F#5 @ 10/16 for 1/16 vel 24,
  F#5 @ 12/16 for 1/16 vel 36, F#5 @ 14/16 for 1/16 vel 24
};
let Hat8 = sequence(Hat16A, Hat16B, Hat16A, Hat16B, Hat16A, Hat16B, Hat16A, Hat16B);
let Hat16 = repeat(Hat8, 2);
let HatBuild8 = sequence(Hat8A, Hat8A, Hat16A, Hat16B, Hat16A, Hat16B, Hat16A, Hat16B);

let Open1 = notes span 1 bars {
  D6 @ 6/16  for 1/16 vel 52,
  D6 @ 14/16 for 1/16 vel 46
};
let Clap1 = notes span 1 bars {
  D3 @ 8/16 for 1/16 vel 88
};
let Ride1 = notes span 1 bars {
  A5 @ 0 for 1/16 vel 36, A5 @ 2/16 for 1/16 vel 28,
  A5 @ 4/16 for 1/16 vel 38, A5 @ 6/16 for 1/16 vel 28,
  A5 @ 8/16 for 1/16 vel 40, A5 @ 10/16 for 1/16 vel 28,
  A5 @ 12/16 for 1/16 vel 38, A5 @ 14/16 for 1/16 vel 28
};
let Crash1 = notes span 1 bars { C6 @ 0 for 1/2 vel 62 };
let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 124 };
let Riser2 = notes span 2 bars { C6 @ 0 for 2 bars vel 52 };
let Riser3 = notes span 3 bars { C6 @ 0 for 3 bars vel 54 };
let Bell1 = notes span 1 bars { Eb6 @ 0 for 1/4 vel 56 };
let BellIntro = notes span 2 bars {
  Eb6 @ 0    for 1/4 vel 58,
  Db6 @ 5/4  for 1/2 vel 50
};
let BellOutro = notes span 2 bars {
  Ab5 @ 0   for 1/2 vel 54,
  F5  @ 1   for 1/2 vel 48
};
let TomFill = notes span 1 bars {
  A1 @ 12/16 for 1/16 vel 92,
  G1 @ 13/16 for 1/16 vel 100,
  F1 @ 14/16 for 1/16 vel 108,
  E1 @ 15/16 for 1/16 vel 116
};
let Tom2 = repeat(TomFill, 2);

// --- 7/8 material ----------------------------------------------------------
let Kick7 = notes span 7/8 whole {
  C2 @ 0     for 1/16 vel 124,
  C2 @ 6/16  for 1/16 vel 96,
  C2 @ 10/16 for 1/16 vel 108
};
let Snare7 = notes span 7/8 whole {
  D2 @ 8/16  for 1/16 vel 122,
  D2 @ 13/16 for 1/16 vel 44
};
let Hat7 = notes span 7/8 whole {
  F#5 @ 0 for 1/16 vel 40,
  F#5 @ 2/16 for 1/16 vel 26,
  F#5 @ 4/16 for 1/16 vel 36,
  F#5 @ 6/16 for 1/16 vel 30,
  F#5 @ 8/16 for 1/16 vel 42,
  F#5 @ 10/16 for 1/16 vel 26,
  F#5 @ 12/16 for 1/16 vel 36
};
let Tom7 = notes span 7/8 whole {
  A1 @ 10/16 for 1/16 vel 96,
  G1 @ 11/16 for 1/16 vel 102,
  F1 @ 12/16 for 1/16 vel 110,
  E1 @ 13/16 for 1/16 vel 118
};
let Crash7 = notes span 7/8 whole { C6 @ 0 for 1/4 vel 66 };
let Riser7 = notes span 7/4 whole { C6 @ 0 for 7/4 whole vel 52 };

// --- bass material ---------------------------------------------------------
let SubF  = notes span 1 bars { F1  @ 0 for 1/2 vel 112, F1  @ 1/2 for 1/2 vel 104 };
let SubDb = notes span 1 bars { Db2 @ 0 for 1/2 vel 110, Db2 @ 1/2 for 1/2 vel 102 };
let SubAb = notes span 1 bars { Ab1 @ 0 for 1/2 vel 110, Ab1 @ 1/2 for 1/2 vel 102 };
let SubEb = notes span 1 bars { Eb2 @ 0 for 1/2 vel 110, Eb2 @ 1/2 for 1/2 vel 102 };
let SubBbm= notes span 1 bars { Bb1 @ 0 for 1/2 vel 110, Bb1 @ 1/2 for 1/2 vel 102 };
let SubGb = notes span 1 bars { Gb2 @ 0 for 1/2 vel 108, Gb2 @ 1/2 for 1/2 vel 100 };
let Sub4  = sequence(SubF, SubDb, SubAb, SubEb);
let Sub8  = sequence(SubF, SubDb, SubAb, SubEb, SubBbm, SubGb, SubDb, SubEb);

let SubLiftG  = notes span 1 bars { G1  @ 0 for 1/2 vel 112, G1  @ 1/2 for 1/2 vel 104 };
let SubLiftEb = notes span 1 bars { Eb2 @ 0 for 1/2 vel 110, Eb2 @ 1/2 for 1/2 vel 102 };
let SubLiftBb = notes span 1 bars { Bb1 @ 0 for 1/2 vel 110, Bb1 @ 1/2 for 1/2 vel 102 };
let SubLiftF  = notes span 1 bars { F2  @ 0 for 1/2 vel 110, F2  @ 1/2 for 1/2 vel 102 };
let SubLiftC  = notes span 1 bars { C2  @ 0 for 1/2 vel 110, C2  @ 1/2 for 1/2 vel 102 };
let SubLiftAb = notes span 1 bars { Ab1 @ 0 for 1/2 vel 108, Ab1 @ 1/2 for 1/2 vel 100 };
let SubLift8  = sequence(SubLiftG, SubLiftEb, SubLiftBb, SubLiftF,
                         SubLiftC, SubLiftAb, SubLiftEb, SubLiftF);

let GrowlF = notes span 1 bars {
  F2  @ 0     for 1/16 vel 118,
  F2  @ 1/16  for 1/16 vel 96,
  Gb2 @ 2/16  for 1/16 vel 110,
  F2  @ 3/16  for 1/16 vel 100,
  Ab2 @ 4/16  for 1/8  vel 106,
  F2  @ 6/16  for 1/16 vel 92,
  Eb2 @ 8/16  for 1/8  vel 108,
  Db2 @ 10/16 for 1/16 vel 98,
  F2  @ 12/16 for 1/4  vel 110
};
let GrowlDb = notes span 1 bars {
  Db2 @ 0     for 1/16 vel 116,
  Db2 @ 1/16  for 1/16 vel 96,
  D2  @ 2/16  for 1/16 vel 108,
  Db2 @ 3/16  for 1/16 vel 100,
  F2  @ 4/16  for 1/8  vel 104,
  Db2 @ 6/16  for 1/16 vel 92,
  Ab1 @ 8/16  for 1/8  vel 106,
  Bb1 @ 10/16 for 1/16 vel 98,
  Db2 @ 12/16 for 1/4  vel 108
};
let GrowlAb = notes span 1 bars {
  Ab2 @ 0     for 1/16 vel 116,
  Ab2 @ 1/16  for 1/16 vel 96,
  A2  @ 2/16  for 1/16 vel 108,
  Ab2 @ 3/16  for 1/16 vel 100,
  C3  @ 4/16  for 1/8  vel 104,
  Ab2 @ 6/16  for 1/16 vel 92,
  Eb2 @ 8/16  for 1/8  vel 106,
  F2  @ 10/16 for 1/16 vel 98,
  Ab2 @ 12/16 for 1/4  vel 108
};
let GrowlEb = notes span 1 bars {
  Eb2 @ 0     for 1/16 vel 116,
  Eb2 @ 1/16  for 1/16 vel 96,
  E2  @ 2/16  for 1/16 vel 108,
  Eb2 @ 3/16  for 1/16 vel 100,
  G2  @ 4/16  for 1/8  vel 104,
  Eb2 @ 6/16  for 1/16 vel 92,
  Bb1 @ 8/16  for 1/8  vel 106,
  C2  @ 10/16 for 1/16 vel 98,
  Eb2 @ 12/16 for 1/4  vel 108
};
let Growl4 = sequence(GrowlF, GrowlDb, GrowlAb, GrowlEb);
let Growl8 = sequence(GrowlF, GrowlDb, GrowlAb, GrowlEb, GrowlF, GrowlDb, GrowlAb, GrowlEb);

let GrowlLiftG = notes span 1 bars {
  G2  @ 0     for 1/16 vel 118,
  G2  @ 1/16  for 1/16 vel 96,
  Ab2 @ 2/16  for 1/16 vel 110,
  G2  @ 3/16  for 1/16 vel 100,
  Bb2 @ 4/16  for 1/8  vel 106,
  G2  @ 6/16  for 1/16 vel 92,
  F2  @ 8/16  for 1/8  vel 108,
  Eb2 @ 10/16 for 1/16 vel 98,
  G2  @ 12/16 for 1/4  vel 110
};
let GrowlLiftEb = notes span 1 bars {
  Eb2 @ 0     for 1/16 vel 116,
  Eb2 @ 1/16  for 1/16 vel 96,
  E2  @ 2/16  for 1/16 vel 108,
  Eb2 @ 3/16  for 1/16 vel 100,
  G2  @ 4/16  for 1/8  vel 104,
  Eb2 @ 6/16  for 1/16 vel 92,
  Bb1 @ 8/16  for 1/8  vel 106,
  C2  @ 10/16 for 1/16 vel 98,
  Eb2 @ 12/16 for 1/4  vel 108
};
let GrowlLiftBb = notes span 1 bars {
  Bb2 @ 0     for 1/16 vel 116,
  Bb2 @ 1/16  for 1/16 vel 96,
  B2  @ 2/16  for 1/16 vel 108,
  Bb2 @ 3/16  for 1/16 vel 100,
  D3  @ 4/16  for 1/8  vel 104,
  Bb2 @ 6/16  for 1/16 vel 92,
  F2  @ 8/16  for 1/8  vel 106,
  G2  @ 10/16 for 1/16 vel 98,
  Bb2 @ 12/16 for 1/4  vel 108
};
let GrowlLiftF = notes span 1 bars {
  F2  @ 0     for 1/16 vel 116,
  F2  @ 1/16  for 1/16 vel 96,
  Gb2 @ 2/16  for 1/16 vel 108,
  F2  @ 3/16  for 1/16 vel 100,
  Ab2 @ 4/16  for 1/8  vel 104,
  F2  @ 6/16  for 1/16 vel 92,
  C2  @ 8/16  for 1/8  vel 106,
  D2  @ 10/16 for 1/16 vel 98,
  F2  @ 12/16 for 1/4  vel 108
};
let GrowlLift4 = sequence(GrowlLiftG, GrowlLiftEb, GrowlLiftBb, GrowlLiftF);

let Gun1 = cycle(R16, [F2, F2, F2, F2, F2, Gb2, F2, F2,
                       F2, F2, Ab2, F2, F2, F2, Gb2, F2], 110);
let GunLift = cycle(R16, [G2, G2, G2, G2, G2, Ab2, G2, G2,
                          G2, G2, Bb2, G2, G2, G2, Ab2, G2], 110);

let ColourF = cycle(R16, [F2, Ab2, C3, Eb3, F3, Eb3, C3, Ab2,
                          F2, Ab2, C3, Eb3, Ab3, Eb3, C3, Ab2], 92);
let ColourDb= cycle(R16, [Db3, F3, Ab3, C4, Db4, C4, Ab3, F3,
                          Db3, F3, Ab3, C4, F4, C4, Ab3, F3], 92);
let ColourAb= cycle(R16, [Ab2, C3, Eb3, G3, Ab3, G3, Eb3, C3,
                          Ab2, C3, Eb3, G3, C4, G3, Eb3, C3], 92);
let ColourEb= cycle(R16, [Eb2, G2, Bb2, D3, Eb3, D3, Bb2, G2,
                          Eb2, G2, Bb2, D3, G3, D3, Bb2, G2], 92);
let Colour4 = sequence(ColourF, ColourDb, ColourAb, ColourEb);

let ReeseF = notes span 1 bars { F2 @ 0 for 1 bars vel 86 };
let ReeseDb= notes span 1 bars { Db3 @ 0 for 1 bars vel 84 };
let ReeseAb= notes span 1 bars { Ab2 @ 0 for 1 bars vel 86 };
let ReeseEb= notes span 1 bars { Eb3 @ 0 for 1 bars vel 84 };
let Reese4 = sequence(ReeseF, ReeseDb, ReeseAb, ReeseEb);

let StabF = cycle(RStab, chordNotes("Fm9", F3, F4, 4, 0), 82);
let StabDb= cycle(RStab, chordNotes("Dbmaj9", Db3, Db4, 4, 0), 82);
let StabAb= cycle(RStab, chordNotes("Ab6", Ab3, Ab4, 4, 1), 80);
let StabEb= cycle(RStab, chordNotes("Eb/G", Eb3, Eb4, 4, 0), 82);
let StabBbm=cycle(RStab, chordNotes("Bbm9", Bb2, Bb3, 4, 0), 82);
let StabGb= cycle(RStab, chordNotes("Gbmaj7", Gb2, Gb3, 4, 0), 82);
let StabDb7=cycle(RStab, chordNotes("Dbmaj7", Db3, Db4, 4, 1), 82);
let StabC7 =cycle(RStab, chordNotes("C7b9", C3, C4, 4, 0), 82);
let Stab8 = sequence(StabF, StabDb, StabAb, StabEb, StabBbm, StabGb, StabDb7, StabC7);

let ArpF = cycle(R16, [F4, Ab4, C5, Eb5, F5, Eb5, C5, Ab4,
                       F4, Ab4, C5, Eb5, Ab5, Eb5, C5, Ab4], 72);
let ArpDb= cycle(R16, [Db4, F4, Ab4, C5, Db5, C5, Ab4, F4,
                       Db4, F4, Ab4, C5, F5, C5, Ab4, F4], 72);
let ArpAb= cycle(R16, [Ab4, C5, Eb5, G5, Ab5, G5, Eb5, C5,
                       Ab4, C5, Eb5, G5, C6, G5, Eb5, C5], 72);
let ArpEb= cycle(R16, [Eb4, G4, Bb4, D5, Eb5, D5, Bb4, G4,
                       Eb4, G4, Bb4, D5, G5, D5, Bb4, G4], 72);
let Arp4 = sequence(ArpF, ArpDb, ArpAb, ArpEb);

// 7/8 bass and pad material
let Growl7F = notes span 7/8 whole {
  F2  @ 0     for 1/16 vel 116,
  F2  @ 2/16  for 1/16 vel 96,
  Gb2 @ 3/16  for 1/16 vel 108,
  F2  @ 6/16  for 1/16 vel 100,
  Ab2 @ 8/16  for 1/16 vel 110,
  F2  @ 10/16 for 1/16 vel 94,
  Eb2 @ 12/16 for 1/8  vel 104
};
let Growl7Gb = notes span 7/8 whole {
  Gb2 @ 0     for 1/16 vel 114,
  Gb2 @ 2/16  for 1/16 vel 96,
  G2  @ 3/16  for 1/16 vel 106,
  Gb2 @ 6/16  for 1/16 vel 100,
  Bb2 @ 8/16  for 1/16 vel 108,
  Gb2 @ 10/16 for 1/16 vel 94,
  Db2 @ 12/16 for 1/8  vel 102
};
let Growl7Bbm = notes span 7/8 whole {
  Bb2 @ 0     for 1/16 vel 114,
  Bb2 @ 2/16  for 1/16 vel 96,
  B2  @ 3/16  for 1/16 vel 106,
  Bb2 @ 6/16  for 1/16 vel 100,
  Db3 @ 8/16  for 1/16 vel 108,
  Bb2 @ 10/16 for 1/16 vel 94,
  F2  @ 12/16 for 1/8  vel 102
};
let Growl7C = notes span 7/8 whole {
  C3  @ 0     for 1/16 vel 114,
  C3  @ 2/16  for 1/16 vel 96,
  Db3 @ 3/16  for 1/16 vel 106,
  C3  @ 6/16  for 1/16 vel 100,
  Eb3 @ 8/16  for 1/16 vel 108,
  C3  @ 10/16 for 1/16 vel 94,
  G2  @ 12/16 for 1/8  vel 102
};
let Growl7x8 = sequence(Growl7F, Growl7F, Growl7Gb, Growl7Gb,
                        Growl7Bbm, Growl7Bbm, Growl7C, Growl7C);

let Sub7F  = notes span 7/8 whole { F1  @ 0 for 7/8 whole vel 112 };
let Sub7Gb = notes span 7/8 whole { Gb1 @ 0 for 7/8 whole vel 110 };
let Sub7Bb = notes span 7/8 whole { Bb1 @ 0 for 7/8 whole vel 110 };
let Sub7C  = notes span 7/8 whole { C2  @ 0 for 7/8 whole vel 108 };
let Sub7x8 = sequence(Sub7F, Sub7F, Sub7Gb, Sub7Gb, Sub7Bb, Sub7Bb, Sub7C, Sub7C);

let Pad7Fm = cycle(R7, chordNotes("Fm9", F3, F5, 5, 0), 52);
let Pad7Gb = cycle(R7, chordNotes("Gbmaj7", Gb2, Gb4, 5, 0), 52);
let Pad7Bbm= cycle(R7, chordNotes("Bbm9", Bb2, Bb4, 5, 0), 52);
let Pad7C7 = cycle(R7, chordNotes("C7b9", C3, C5, 5, 0), 52);
let Pad7x8 = sequence(Pad7Fm, Pad7Fm, Pad7Gb, Pad7Gb, Pad7Bbm, Pad7Bbm, Pad7C7, Pad7C7);

let Choir7Fm = cycle(R7, chordNotes("Fm9", F4, F5, 4, 0), 42);
let Choir7Gb = cycle(R7, chordNotes("Gbmaj7", Gb3, Gb4, 4, 0), 42);
let Choir7Bbm= cycle(R7, chordNotes("Bbm9", Bb3, Bb4, 4, 0), 42);
let Choir7C7 = cycle(R7, chordNotes("C7b9", C4, C5, 4, 0), 42);
let Choir7x8 = sequence(Choir7Fm, Choir7Fm, Choir7Gb, Choir7Gb,
                        Choir7Bbm, Choir7Bbm, Choir7C7, Choir7C7);

// --- fills, counters, outro material ---------------------------------------
let Counter4 = notes span 4 bars {
  Ab3 @ 0   for 1/2 vel 64,
  G3  @ 1/2 for 1/2 vel 62,
  F3  @ 1   for 1/2 vel 62,
  Eb3 @ 3/2 for 1/2 vel 60,
  Db3 @ 2   for 1/2 vel 62,
  C3  @ 5/2 for 1/2 vel 60,
  Db3 @ 3   for 1/2 vel 62,
  Eb3 @ 7/2 for 1/2 vel 64
};
let Counter8 = repeat(Counter4, 2);
let CounterLift4 = transpose(Counter4, 2 st);

let OutroChord = notes span 4 bars {
  F3  @ 0 for 4 bars vel 54,
  Ab3 @ 0 for 4 bars vel 50,
  C4  @ 0 for 4 bars vel 48,
  Eb4 @ 0 for 4 bars vel 44,
  G4  @ 0 for 4 bars vel 40
};

let Arp32 = cycle(subdivide(R16, 2),
                  [F4, Ab4, C5, Eb5, F5, Eb5, C5, Ab4,
                   F4, Ab4, C5, Eb5, Ab5, Eb5, C5, Ab4], 70);
let Heart8 = notes span 8 bars {
  C2 @ 0   for 1/16 vel 58,
  C2 @ 2   for 1/16 vel 56,
  C2 @ 4   for 1/16 vel 58,
  C2 @ 6   for 1/16 vel 56
};
let Drone8 = notes span 8 bars {
  F1  @ 0 for 2 bars vel 54,
  Ab1 @ 2 for 2 bars vel 52,
  Db2 @ 4 for 2 bars vel 52,
  C2  @ 6 for 2 bars vel 50
};
let Drone4 = notes span 4 bars {
  F1 @ 0 for 2 bars vel 52,
  Ab1 @ 2 for 2 bars vel 50
};

// --- tracks ----------------------------------------------------------------
// Kick is declared first because Sub/Growl/Gun/Reese sidechain from it.
track Kick   { asset = KickSample;    role = percussion; gain = -3 dB;  insert KickEq; insert KickComp; }
track Lead   { asset = LeadInst;   role = melodic; gain = -5 dB; insert LeadDrive; insert LeadFilter; insert LeadWidth; send 0.22 to EchoBus; send 0.17 to Space; }
track Lead2  { asset = DoubleInst; role = melodic; gain = -9 dB; insert DoubleHp; insert LeadDrive; send 0.18 to EchoBus; send 0.15 to Space; }
track LeadOct{ asset = OctInst;    role = harmony; gain = -13 dB; insert OctDrive; insert LeadWidth; send 0.2 to Space; }
track Colour { asset = ColourInst; role = bass;     gain = -8 dB;  insert ColourHp; insert ColourEq; insert ColourDrive; send 0.16 to EchoBus; }
track Arp    { asset = ArpInst;    role = melodic; gain = -8 dB; insert ArpHp; insert ArpFlange; send 0.24 to EchoBus; send 0.2 to Space; }
track Pad    { asset = PadInst;    role = harmony; gain = -12 dB; insert PadHp; insert PadFilter; insert PadPhaser; insert PadWidth; send 0.34 to Space; }
track Choir  { asset = ChoirInst;  role = harmony; gain = -10 dB; insert ChoirHp; insert ChoirWidth; send 0.4 to Space; }
track Bell   { asset = BellInst;   role = melodic; gain = -12 dB; insert BellHp; insert BellWidth; send 0.3 to EchoBus; send 0.3 to Space; }
track Strings{ asset = StringInst; role = harmony; gain = -10 dB; insert StrHp; insert StrChorus; insert StrWidth; send 0.3 to Space; }
track Cello  { asset = CelloInst;  role = harmony; gain = -12 dB; insert StrHp; insert StrChorus; send 0.26 to Space; }
track Drone  { asset = PadInst;    role = texture; gain = -14 dB; insert PadHp; insert PadFilter; send 0.3 to Space; }
track Piano  { asset = PianoInst;  role = melodic; gain = -8 dB;  insert PianoHp; insert PianoEq; insert PianoFilter; send 0.24 to Space; }
track Felt   { asset = FeltInst;   role = harmony; gain = -11 dB; insert PianoHp; insert PianoFilter; send 0.3 to Space; }
track Stab   { asset = StabInst;   role = harmony; gain = -8 dB; insert DoubleHp; insert LeadWidth; send 0.2 to Space; }

track Sub    { asset = SubInst;    role = bass; gain = -7 dB; insert SubDrive; insert SubMono; insert SubComp; sidechain SubComp from Kick; }
track Growl  { asset = GrowlInst;  role = bass; gain = -8 dB; insert GrowlDrive; insert GrowlFilter; insert GrowlComp; sidechain GrowlComp from Kick; }
track Gun    { asset = GrowlInst;  role = bass; gain = -11 dB; insert GunDrive; insert GunFilter; insert GrowlComp; sidechain GrowlComp from Kick; }
track Reese  { asset = ReeseInst;  role = bass; gain = -13 dB; insert ReeseDrive; insert ReeseWidth; insert ReeseComp; sidechain ReeseComp from Kick; }

track Snare  { asset = SnareSample;   role = percussion; gain = -4 dB;  insert SnareHp; insert SnareComp; send 0.16 to Space; }
track Clap   { asset = ClapSample;    role = percussion; gain = -10 dB; insert ClapHp; send 0.2 to Space; }
track Hats   { asset = HatSample;     role = percussion; gain = -12 dB; pan = 0.2;  insert HatHp; }
track Open   { asset = OpenHatSample; role = percussion; gain = -15 dB; pan = -0.22; insert HatHp; }
track Ride   { asset = RideSample;    role = percussion; gain = -15 dB; pan = 0.16; insert RideHp; send 0.14 to Space; }
track Crash  { asset = CrashSample;   role = percussion; gain = -14 dB; send 0.3 to Space; }
track Tom    { asset = TomSample;     role = percussion; gain = -11 dB; pan = -0.16; insert TomDrive; send 0.18 to Space; }
track Impact { asset = ImpactSample;  role = percussion; gain = -6 dB;  send 0.22 to Space; }
track Riser  { asset = RiserSample;   role = texture; gain = -17 dB; insert RiserFilter; send 0.2 to Space; }

// --- sections --------------------------------------------------------------

// 0-8: fragmented memory. No drums until bar 4; the melody arrives at bar 4.
section Intro(8 bars) {
  clip Pad    "I Pad"   { play Pad8; }
  clip Drone  "I Drone" { play Drone8; }
  clip Bell   "I Bell"  at 2 bars { play BellIntro; }
  clip Sub    "I Sub"   at 4 bars { play Sub4; }
  clip Felt   "I Felt"  at 4 bars { play ThemeQ; }
  clip Choir  "I Choir" at 4 bars { play sequence(ChoirFm, ChoirDb, ChoirAb, ChoirEb); }
  clip Hats   "I Hats"  at 4 bars { play repeat(Hat8A, 4); }
  clip Riser  "I Riser" at 6 bars { play Riser2; }
}

// 8-16: pulse build. Layers enter every 2 bars; the last beat is a hole.
section Build1(8 bars) {
  clip Kick   "B1 Kick"   { play KickBuild8; }
  clip Snare  "B1 Snare"  { play SnareBuild8; }
  clip Clap   "B1 Clap"   { play repeat(Clap1, 6); }
  clip Hats   "B1 Hats"   { play HatBuild8; }
  clip Open   "B1 Open"   at 2 bars { play repeat(Open1, 4); }
  clip Sub    "B1 Sub"    { play transpose(sequence(SubF, SubDb, SubAb, SubEb, SubBbm, SubGb, SubDb), 12 st); }
  clip Growl  "B1 Growl"  at 4 bars { play Growl4; }
  clip Stab   "B1 Stab"   { play Stab8; }
  clip Arp    "B1 Arp"    at 2 bars { play sequence(Arp4, ArpF, ArpDb); }
  clip Pad    "B1 Pad"    { play sequence(PadFm, PadDb, PadAb, PadEb, PadBbm, PadGb); }
  clip Choir  "B1 Choir"  at 2 bars { play sequence(ChoirFm, ChoirDb, ChoirAb, ChoirEb); }
  clip Riser  "B1 Riser"  at 6 bars { play Riser2; }
  clip Crash  "B1 Crash"  { play Crash1; }
}

// 16-32: drop 1. Two 8-bar phases: hook + growl, then machine gun + colour.
section Drop1(16 bars) {
  clip Impact "D1 Impact" { play Impact1; }
  clip Crash  "D1 Crash A" { play Crash1; }
  clip Crash  "D1 Crash B" at 8 bars { play Crash1; }
  clip Lead   "D1 Theme 1" { play Theme; }
  clip Lead   "D1 Theme 2" at 4 bars { play ThemeVar; }
  clip Lead   "D1 Q"       at 10 bars { play ThemeQ; }
  clip Lead   "D1 Tail"    at 12 bars { play sequence(ThemeA, ThemeDbl); }
  clip Sub    "D1 Sub"     { play repeat(Sub4, 4); }
  clip Growl  "D1 Growl A" { play Growl4; }
  clip Growl  "D1 Growl B" at 4 bars { play Growl4; }
  clip Gun    "D1 Gun"     at 8 bars { play repeat(Gun1, 2); }
  clip Growl  "D1 Growl C" at 10 bars { play Growl4; }
  clip Growl  "D1 Growl D" at 14 bars { play sequence(GrowlF, GrowlDb); }
  clip Colour "D1 Colour"  at 8 bars { play repeat(Colour4, 2); }
  clip Pad    "D1 Pad"     at 8 bars { play Pad8; }
  clip Strings "D1 Strings" at 12 bars { play sequence(StrFm, StrDb, StrAb, StrEb); }
  clip Bell   "D1 Bell A"  at 7 bars { play Bell1; }
  clip Bell   "D1 Bell B"  at 15 bars { play Bell1; }
  clip Kick   "D1 Kick"    { play Kick16; }
  clip Snare  "D1 Snare"   { play Snare16; }
  clip Clap   "D1 Clap"    { play repeat(Clap1, 16); }
  clip Hats   "D1 Hats"    { play Hat16; }
  clip Open   "D1 Open"    { play repeat(Open1, 16); }
  clip Tom    "D1 Tom"     at 14 bars { play Tom2; }
}

// 32-40: break. Lead out, piano + choir + strings carry the hook.
section Break(8 bars) {
  clip Piano  "Br Piano"  { play Theme; }
  clip Felt   "Br Felt"   at 4 bars { play ThemeQ; }
  clip Choir  "Br Choir"  { play Choir8; }
  clip Choir  "Br Melody" at 6 bars { play ThemeQ; }
  clip Strings "Br Strings" { play Str8; }
  clip Cello  "Br Cello"  { play Counter8; }
  clip Sub    "Br Sub"    { play Sub8; }
  clip Drone  "Br Drone"  { play Drone8; }
  clip Kick   "Br Heart"  { play Heart8; }
  clip Bell   "Br Bell A" at 4 bars { play Bell1; }
  clip Bell   "Br Bell B" at 6 bars { play Bell1; }
  clip Riser  "Br Riser"  at 6 bars { play Riser2; }
}

// 40-48: second build. Arp accelerates 1/16 -> 1/32, then a 2-bar hole.
section Build2(8 bars) {
  clip Kick   "B2 Kick"   { play KickBuild8; }
  clip Snare  "B2 Snare"  { play SnareBuild8; }
  clip Clap   "B2 Clap"   { play repeat(Clap1, 6); }
  clip Hats   "B2 Hats"   { play HatBuild8; }
  clip Open   "B2 Open"   at 2 bars { play repeat(Open1, 4); }
  clip Sub    "B2 Sub"    { play transpose(sequence(SubF, SubDb, SubAb, SubEb, SubBbm, SubGb, SubDb), 12 st); }
  clip Growl  "B2 Growl"  at 4 bars { play Growl4; }
  clip Stab   "B2 Stab"   { play Stab8; }
  clip Arp    "B2 Arp"    { play sequence(Arp4, ArpF, ArpDb); }
  clip Arp    "B2 Arp32"  at 4 bars { play repeat(Arp32, 2); }
  clip Pad    "B2 Pad"    { play sequence(PadFm, PadDb, PadAb, PadEb, PadBbm, PadGb); }
  clip Choir  "B2 Choir"  at 2 bars { play sequence(ChoirFm, ChoirDb, ChoirAb, ChoirEb); }
  clip Riser  "B2 Riser"  at 6 bars { play Riser2; }
  clip Crash  "B2 Crash"  { play Crash1; }
}

// 48-64: drop 2. Bigger orchestration, same hook, new bass phase.
section Drop2(16 bars) {
  clip Impact "D2 Impact" { play Impact1; }
  clip Crash  "D2 Crash A" { play Crash1; }
  clip Crash  "D2 Crash B" at 8 bars { play Crash1; }
  clip Lead   "D2 Theme 1" { play Theme; }
  clip Lead   "D2 Theme 2" at 4 bars { play ThemeVar; }
  clip Lead   "D2 Q"       at 10 bars { play ThemeQ; }
  clip Lead   "D2 A"       at 12 bars { play ThemeA; }
  clip Lead   "D2 Dbl"     at 14 bars { play ThemeDbl; }
  clip Lead2  "D2 Double 1" { play Theme; }
  clip Lead2  "D2 Double 2" at 4 bars { play ThemeVar; }
  clip Lead2  "D2 Double 3" at 12 bars { play ThemeA; }
  clip Lead2  "D2 Double 4" at 14 bars { play ThemeDbl; }
  clip LeadOct "D2 Oct"    at 4 bars { play transpose(ThemeVar, 12 st); }
  clip LeadOct "D2 Oct Dbl" at 12 bars { play transpose(ThemeDbl, 12 st); }
  clip Sub    "D2 Sub"     { play repeat(Sub4, 4); }
  clip Growl  "D2 Growl 1" { play Growl4; }
  clip Growl  "D2 Growl 2" at 4 bars { play Growl4; }
  clip Growl  "D2 Growl 3" at 8 bars { play Growl4; }
  clip Growl  "D2 Growl 4" at 12 bars { play Growl4; }
  clip Gun    "D2 Gun"     at 8 bars { play repeat(Gun1, 2); }
  clip Colour "D2 Colour"  at 8 bars { play repeat(Colour4, 2); }
  clip Reese  "D2 Reese"   at 8 bars { play repeat(Reese4, 2); }
  clip Pad    "D2 Pad"     { play Pad16; }
  clip Choir  "D2 Choir"   at 8 bars { play Choir8; }
  clip Strings "D2 Strings" at 8 bars { play Str8; }
  clip Bell   "D2 Bell A"  at 7 bars { play Bell1; }
  clip Bell   "D2 Bell B"  at 15 bars { play Bell1; }
  clip Kick   "D2 Kick"    { play Kick16; }
  clip Snare  "D2 Snare"   { play Snare16; }
  clip Clap   "D2 Clap"    { play repeat(Clap1, 16); }
  clip Hats   "D2 Hats"    { play Hat16; }
  clip Open   "D2 Open"    { play repeat(Open1, 16); }
  clip Ride   "D2 Ride"    at 8 bars { play repeat(Ride1, 8); }
  clip Tom    "D2 Tom"     at 14 bars { play Tom2; }
}

// 64-71: the fault line. 8 bars of 7/8; the hook rhythm survives the metre.
section Switch(8 bars) meter 7/8 grouping 2+2+3 {
  clip Crash  "S Crash"  { play Crash7; }
  clip Lead   "S Lead"   { play repeat(ThemeC, 4); }
  clip Growl  "S Growl"  { play Growl7x8; }
  clip Sub    "S Sub"    { play Sub7x8; }
  clip Pad    "S Pad"    { play Pad7x8; }
  clip Choir  "S Choir"  { play Choir7x8; }
  clip Kick   "S Kick"   { play repeat(Kick7, 8); }
  clip Snare  "S Snare"  { play repeat(Snare7, 8); }
  clip Hats   "S Hats"   { play repeat(Hat7, 8); }
  clip Tom    "S Tom"    at 7 bars { play Tom7; }
  clip Riser  "S Riser"  at 6 bars { play Riser7; }
}

// 71-87: final drop. Bars 8-15 lift to G minor (+2 st).
section Drop3(16 bars) {
  clip Impact "D3 Impact A" { play Impact1; }
  clip Impact "D3 Impact B" at 8 bars { play Impact1; }
  clip Crash  "D3 Crash A" { play Crash1; }
  clip Crash  "D3 Crash B" at 8 bars { play Crash1; }
  clip Lead   "D3 Theme 1" { play Theme; }
  clip Lead   "D3 Theme 2" at 4 bars { play ThemeVar; }
  clip Lead   "D3 Lift 1"  at 8 bars { play ThemeLift; }
  clip Lead   "D3 Lift 2"  at 12 bars { play sequence(ThemeALift, ThemeDblLift); }
  clip Lead2  "D3 Double 0" { play Theme; }
  clip Lead2  "D3 Double 1" at 4 bars { play ThemeVar; }
  clip Lead2  "D3 Double L" at 8 bars { play ThemeLift; }
  clip LeadOct "D3 Oct 0"  { play transpose(Theme, 12 st); }
  clip LeadOct "D3 Oct 1"  at 4 bars { play transpose(ThemeVar, 12 st); }
  clip LeadOct "D3 Oct L"  at 8 bars { play transpose(ThemeLift, 12 st); }
  clip Sub    "D3 Sub"     { play repeat(Sub4, 2); }
  clip Sub    "D3 Sub Lift" at 8 bars { play SubLift8; }
  clip Growl  "D3 Growl 1" { play Growl4; }
  clip Growl  "D3 Growl 2" at 4 bars { play Growl4; }
  clip Growl  "D3 Growl L1" at 8 bars { play GrowlLift4; }
  clip Growl  "D3 Growl L2" at 12 bars { play GrowlLift4; }
  clip Gun    "D3 Gun"     at 4 bars { play repeat(Gun1, 4); }
  clip Gun    "D3 Gun Lift" at 12 bars { play repeat(GunLift, 4); }
  clip Colour "D3 Colour"  at 8 bars { play repeat(Colour4, 2); }
  clip Reese  "D3 Reese"   at 8 bars { play repeat(Reese4, 2); }
  clip Pad    "D3 Pad"     { play Pad8; }
  clip Pad    "D3 Pad Lift" at 8 bars { play LiftPad8; }
  clip Choir  "D3 Choir 0" { play Choir8; }
  clip Choir  "D3 Choir L" at 8 bars { play LiftChoir8; }
  clip Strings "D3 Strings" { play Str8; }
  clip Strings "D3 Str Lift" at 8 bars { play LiftStr8; }
  clip Cello  "D3 Cello"   { play repeat(Counter4, 4); }
  clip Cello  "D3 Cello Lift" at 8 bars { play repeat(CounterLift4, 2); }
  clip Bell   "D3 Bell A"  at 4 bars { play Bell1; }
  clip Bell   "D3 Bell B"  at 12 bars { play Bell1; }
  clip Kick   "D3 Kick"    { play Kick16; }
  clip Snare  "D3 Snare"   { play Snare16; }
  clip Clap   "D3 Clap"    { play repeat(Clap1, 16); }
  clip Hats   "D3 Hats"    { play Hat16; }
  clip Open   "D3 Open"    { play repeat(Open1, 16); }
  clip Ride   "D3 Ride"    { play repeat(Ride1, 16); }
  clip Tom    "D3 Tom"     at 14 bars { play Tom2; }
}

// 87-95: dissolve. The hook is reduced to its first two bars.
section Outro(8 bars) {
  clip Pad    "O Pad"    { play repeat(PadFm, 8); }
  clip Drone  "O Drone"  { play Drone8; }
  clip Sub    "O Sub"    { play repeat(SubF, 4); }
  clip Felt   "O Felt"   { play ThemeQ; }
  clip Bell   "O Bell"   at 2 bars { play BellOutro; }
  clip Choir  "O Choir"  at 4 bars { play repeat(ChoirFm, 4); }
  clip Piano  "O Piano"  at 4 bars { play OutroChord; }
  clip Crash  "O Crash"  at 4 bars { play Crash1; }
}

arrangement {
  play Intro;
  play Build1;
  play Drop1;
  play Break;
  play Build2;
  play Drop2;
  play Switch;
  play Drop3;
  play Outro;
}

master {
  insert MasterTone;
  insert MasterWarm;
  insert MasterGlue;
  insert MasterWidth;
  insert MasterLimit;
  gain = 6.9 dB;
}

// --- automation ------------------------------------------------------------
curve MasterArc on musical for 95 whole = keyframes {
  0: 0.62 linear,
  8: 0.66 linear,
  15: 0.78 linear,
  16: 1.0 smoothstep,
  32: 0.82 linear,
  40: 0.70 linear,
  47: 0.80 linear,
  48: 0.98 smoothstep,
  64: 0.90 linear,
  71: 1.0 smoothstep,
  87: 0.78 linear,
  93: 0.7 linear,
  95: 0.0 smoothstep
};
curve LeadSweep on musical for 95 whole = keyframes {
  0: 900 smoothstep,
  7: 1400 smoothstep,
  8: 2600 smoothstep,
  15: 3000 smoothstep,
  16: 15000 smoothstep,
  24: 11000 linear,
  32: 2600 smoothstep,
  40: 4200 smoothstep,
  48: 17000 smoothstep,
  56: 13000 linear,
  64: 2600 smoothstep,
  71: 16000 smoothstep,
  80: 13000 linear,
  87: 4200 smoothstep,
  95: 900 smoothstep
};
curve GrowlSweep on musical for 95 whole = keyframes {
  0: 700 linear,
  8: 900 linear,
  16: 1700 smoothstep,
  24: 1100 smoothstep,
  32: 700 linear,
  40: 800 linear,
  48: 2200 smoothstep,
  56: 1300 smoothstep,
  64: 900 linear,
  71: 2400 smoothstep,
  80: 1500 smoothstep,
  87: 800 linear,
  95: 500 linear
};
curve PadSweep on musical for 95 whole = keyframes {
  0: 800 smoothstep,
  8: 1900 smoothstep,
  16: 5200 smoothstep,
  32: 2600 smoothstep,
  40: 1800 smoothstep,
  48: 6200 smoothstep,
  64: 2600 smoothstep,
  71: 5600 smoothstep,
  87: 1700 smoothstep,
  95: 600 smoothstep
};
curve RiserSweep on musical for 95 whole = keyframes {
  0: 600 linear,
  5: 600 linear,
  6: 500 smoothstep,
  8: 9000 smoothstep,
  9: 500 linear,
  38: 500 linear,
  40: 700 smoothstep,
  48: 12000 smoothstep,
  49: 500 linear,
  62: 500 linear,
  64: 700 smoothstep,
  71: 13000 smoothstep,
  72: 500 linear,
  95: 500 linear
};
curve EchoMix on musical for 95 whole = keyframes {
  0: 0.26 linear,
  15: 0.3 linear,
  16: 0.18 linear,
  31: 0.2 linear,
  32: 0.4 linear,
  39: 0.34 linear,
  40: 0.22 linear,
  47: 0.24 linear,
  48: 0.18 linear,
  63: 0.2 linear,
  64: 0.42 linear,
  71: 0.18 linear,
  86: 0.2 linear,
  87: 0.4 linear,
  94: 0.5 linear,
  95: 0.2 linear
};

automation master.volume = MasterArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Growl.GrowlFilter.frequency = GrowlSweep;
automation Pad.PadFilter.frequency = PadSweep;
automation Riser.RiserFilter.frequency = RiserSweep;
automation EchoBus.Echo.mix = EchoMix;

export wav("faultline.wav");
