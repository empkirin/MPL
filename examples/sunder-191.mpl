// "Sunder" - 191 BPM artcore with a 16-bar 7/8 break and dubstep drums.
//
// 132 bars of 4/4 plus 16 bars of 7/8 = 584 quarter-note beats.
// At 191 BPM that is 183.45 s of musical time (3:03.5), before the tail.
//
// Melody rule for this piece: three independent themes, not one motif
// transformed everywhere.
//   Theme A (longing): long notes, descending sighs, piano/strings.
//   Theme B (defiance): syncopated 1/8 cells, rising, drop lead.
//   Theme C (fragility): 7/8, sparse, stepwise, unresolved.
//   Theme D (catharsis): new G-minor theme for the final lift.
//
// Drums use the designed DubstepKick and DubstepSnare samples: a short,
// pitch-swept kick and a layered, cracky snare with a gated tail.

import "std/harmony.mpl";

project Sunder {
  tempo = 191 bpm;
  meter = 4/4;
  key = F minor;
}

// --- instruments -----------------------------------------------------------
asset VitalPadInst = instrument("VitalAurora");
asset VitalLeadInst = instrument("VitalSeraph");
asset VitalLead2Inst = instrument("VitalPrism");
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

asset KickSample = sample("DubstepKick");
asset SnareSample = sample("DubstepSnare");
asset ClapSample = sample("ClapDesign");
asset HatSample = sample("HatDesign");
asset OpenHatSample = sample("OpenHat");
asset RideSample = sample("RideCymbal");
asset CrashSample = sample("CrashCymbal");
asset ImpactSample = sample("ImpactHit");
asset RiserSample = sample("RiserDrums");
asset TomSample = sample("TomDesign");

// --- processors ------------------------------------------------------------
processor PianoHp = biquad { mode = highpass; frequency = 80 Hz; q = 0.7; };
processor PianoEq = biquad { mode = peaking; frequency = 3200 Hz; q = 0.85; gain = 2.4 dB; };
processor PianoChorus = chorus { rate = 0.3 Hz; depth = 0.34; mix = 0.2; };
processor StringHp = biquad { mode = highpass; frequency = 95 Hz; q = 0.7; };
processor StringChorus = chorus { rate = 0.2 Hz; depth = 0.38; mix = 0.26; };
processor StringWidth = stereowidth { width = 1.34; mono = 0.12; };
processor StringDuck = compressor { threshold = -21 dB; ratio = 2.3; attack = 20 ms; release = 180 ms; makeup = 2 dB; };
processor PadPhaser = phaser { rate = 0.14 Hz; depth = 0.8; feedback = 0.42; mix = 0.32; };
processor PadWidth = stereowidth { width = 1.4; mono = 0.18; };
processor PadDuck = compressor { threshold = -22 dB; ratio = 2.7; attack = 12 ms; release = 150 ms; makeup = 2.5 dB; };
processor ArpFlanger = flanger { rate = 0.23 Hz; depth = 0.7; feedback = 0.42; mix = 0.3; };
processor ArpCrush = bitcrusher { bits = 11; downsample = 2; mix = 0.14; };
processor LeadDrive = drive { drive = 7 dB; tone = 0.68; mix = 0.7; };
processor LeadFilter = biquad { mode = lowpass; frequency = 10000 Hz; q = 0.8; };
processor LeadWidth = stereowidth { width = 1.2; mono = 0.08; };
processor BassDrive = drive { drive = 5.5 dB; tone = 0.36; mix = 0.6; };
processor BassComp = compressor { threshold = -20 dB; ratio = 4.2; attack = 8 ms; release = 100 ms; makeup = 3 dB; };
processor KickEq = biquad { mode = lowshelf; frequency = 70 Hz; q = 0.7; gain = 4.5 dB; };
processor KickComp = compressor { threshold = -14 dB; ratio = 4; attack = 1.5 ms; release = 60 ms; makeup = 3.5 dB; };
processor SnareHp = biquad { mode = highpass; frequency = 850 Hz; q = 0.75; };
processor SnareDrive = drive { drive = 3.5 dB; tone = 0.72; mix = 0.4; };
processor SnareComp = compressor { threshold = -13 dB; ratio = 3; attack = 3 ms; release = 80 ms; makeup = 2 dB; };
processor HatHp = biquad { mode = highpass; frequency = 5600 Hz; q = 0.7; };
processor RideHp = biquad { mode = highpass; frequency = 3600 Hz; q = 0.65; };
processor TomDrive = drive { drive = 4 dB; tone = 0.55; mix = 0.45; };
processor RiserFilter = biquad { mode = highpass; frequency = 320 Hz; q = 0.7; };
processor Hall = reverb { room = 0.85; damping = 0.3; mix = 0.72; };
processor Plate = reverb { room = 0.5; damping = 0.48; mix = 0.55; };
processor Echo = pingpong { time = 314 ms; feedback = 0.42; mix = 0.3; };
processor MasterComp = compressor { threshold = -19 dB; ratio = 3.1; attack = 17 ms; release = 210 ms; makeup = 10.5 dB; };
processor MasterWidth = stereowidth { width = 1.13; mono = 0.1; };
processor MasterLimit = limiter { ceiling = -4.5 dB; attack = 5 ms; release = 110 ms; };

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

// --- harmony: F minor ------------------------------------------------------
let PadFm = cycle(RWhole, chordNotes("Fm9", F3, F5, 5, 0), 50);
let PadDb = cycle(RWhole, chordNotes("Dbmaj9", Db3, Db5, 5, 0), 50);
let PadAb = cycle(RWhole, chordNotes("Ab6", Ab2, Ab4, 5, 1), 50);
let PadEb = cycle(RWhole, chordNotes("Eb/G", Eb3, Eb5, 5, 0), 50);
let PadBbm = cycle(RWhole, chordNotes("Bbm9", Bb2, Bb4, 5, 0), 50);
let PadC = cycle(RWhole, chordNotes("C7b9", C3, C5, 5, 0), 50);
let PadDbmaj7 = cycle(RWhole, chordNotes("Dbmaj7", Db3, Db5, 5, 0), 50);
let PadEb6 = cycle(RWhole, chordNotes("Eb6", Eb3, Eb5, 5, 1), 50);
let Pad8 = sequence(PadFm, PadDb, PadAb, PadEb, PadBbm, PadC, PadDbmaj7, PadEb6);
let Pad4 = sequence(PadFm, PadDb, PadAb, PadEb);
let Pad12 = sequence(Pad8, PadFm, PadDb, PadAb, PadEb);
let Pad16 = repeat(Pad8, 2);
let Pad24 = repeat(Pad8, 3);

let ChoirFm = cycle(RWhole, chordNotes("Fm9", F3, F5, 5, 1), 42);
let ChoirDb = cycle(RWhole, chordNotes("Dbmaj9", Db3, Db5, 5, 0), 42);
let ChoirAb = cycle(RWhole, chordNotes("Ab6", Ab2, Ab4, 5, 0), 42);
let ChoirEb = cycle(RWhole, chordNotes("Eb/G", Eb3, Eb5, 5, 1), 42);
let ChoirBbm = cycle(RWhole, chordNotes("Bbm9", Bb2, Bb4, 5, 1), 42);
let ChoirC = cycle(RWhole, chordNotes("C7b9", C3, C5, 5, 0), 42);
let ChoirDbmaj7 = cycle(RWhole, chordNotes("Dbmaj7", Db3, Db5, 5, 1), 42);
let ChoirEb6 = cycle(RWhole, chordNotes("Eb6", Eb3, Eb5, 5, 0), 42);
let Choir8 = sequence(ChoirFm, ChoirDb, ChoirAb, ChoirEb, ChoirBbm, ChoirC, ChoirDbmaj7, ChoirEb6);
let Choir12 = sequence(Choir8, ChoirFm, ChoirDb, ChoirAb, ChoirEb);
let Choir16 = repeat(Choir8, 2);
let Choir24 = repeat(Choir8, 3);

let StrFm = cycle(RWhole, chordNotes("Fm9", F2, F4, 4, 0), 40);
let StrDb = cycle(RWhole, chordNotes("Dbmaj9", Db2, Db4, 4, 0), 40);
let StrAb = cycle(RWhole, chordNotes("Ab6", Ab1, Ab3, 4, 0), 40);
let StrEb = cycle(RWhole, chordNotes("Eb/G", Eb2, Eb4, 4, 0), 40);
let StrBbm = cycle(RWhole, chordNotes("Bbm9", Bb1, Bb3, 4, 0), 40);
let StrC = cycle(RWhole, chordNotes("C7b9", C2, C4, 4, 0), 40);
let StrDbmaj7 = cycle(RWhole, chordNotes("Dbmaj7", Db2, Db4, 4, 0), 40);
let StrEb6 = cycle(RWhole, chordNotes("Eb6", Eb2, Eb4, 4, 0), 40);
let Str8 = sequence(StrFm, StrDb, StrAb, StrEb, StrBbm, StrC, StrDbmaj7, StrEb6);
let Str12 = sequence(Str8, StrFm, StrDb, StrAb, StrEb);
let Str16 = repeat(Str8, 2);
let Str24 = repeat(Str8, 3);

let ArpFm = cycle(R16, chordNotes("Fm9", F3, F5, 6, 0), 74);
let ArpDb = cycle(R16, chordNotes("Dbmaj9", Db3, Db5, 6, 1), 74);
let ArpAb = cycle(R16, chordNotes("Ab6", Ab2, Ab4, 6, 1), 74);
let ArpEb = cycle(R16, chordNotes("Eb/G", Eb3, Eb5, 6, 0), 74);
let ArpBbm = cycle(R16, chordNotes("Bbm9", Bb2, Bb4, 6, 0), 74);
let ArpC = cycle(R16, chordNotes("C7b9", C3, C5, 6, 0), 74);
let ArpDbmaj7 = cycle(R16, chordNotes("Dbmaj7", Db3, Db5, 6, 0), 74);
let ArpEb6 = cycle(R16, chordNotes("Eb6", Eb3, Eb5, 6, 1), 74);
let Arp8 = sequence(ArpFm, ArpDb, ArpAb, ArpEb, ArpBbm, ArpC, ArpDbmaj7, ArpEb6);
let Arp12 = sequence(Arp8, ArpFm, ArpDb, ArpAb, ArpEb);
let Arp16 = repeat(Arp8, 2);
let Arp24 = repeat(Arp8, 3);

let StabFm = cycle(RStab, chordNotes("Fm9", F3, F5, 4, 0), 78);
let StabDb = cycle(RStab, chordNotes("Dbmaj9", Db3, Db5, 4, 0), 78);
let StabAb = cycle(RStab, chordNotes("Ab6", Ab2, Ab4, 4, 1), 78);
let StabEb = cycle(RStab, chordNotes("Eb/G", Eb3, Eb5, 4, 0), 78);
let StabBbm = cycle(RStab, chordNotes("Bbm9", Bb2, Bb4, 4, 0), 78);
let StabC = cycle(RStab, chordNotes("C7b9", C3, C5, 4, 0), 78);
let StabDbmaj7 = cycle(RStab, chordNotes("Dbmaj7", Db3, Db5, 4, 0), 78);
let StabEb6 = cycle(RStab, chordNotes("Eb6", Eb3, Eb5, 4, 1), 78);
let Stab8 = sequence(StabFm, StabDb, StabAb, StabEb, StabBbm, StabC, StabDbmaj7, StabEb6);
let Stab12 = sequence(Stab8, StabFm, StabDb, StabAb, StabEb);
let Stab16 = repeat(Stab8, 2);
let Stab24 = repeat(Stab8, 3);

let BassFm = cycle(R8, chordNotes("Fm9", F1, F2, 3, 0), 106);
let BassDb = cycle(R8, chordNotes("Dbmaj9", Db2, Db3, 3, 0), 106);
let BassAb = cycle(R8, chordNotes("Ab6", Ab1, Ab2, 3, 0), 106);
let BassEb = cycle(R8, chordNotes("Eb/G", Eb2, Eb3, 3, 0), 106);
let BassBbm = cycle(R8, chordNotes("Bbm9", Bb1, Bb2, 3, 0), 106);
let BassC = cycle(R8, chordNotes("C7b9", C2, C3, 3, 0), 106);
let BassDbmaj7 = cycle(R8, chordNotes("Dbmaj7", Db2, Db3, 3, 0), 106);
let BassEb6 = cycle(R8, chordNotes("Eb6", Eb1, Eb2, 3, 0), 106);
let Bass8 = sequence(BassFm, BassDb, BassAb, BassEb, BassBbm, BassC, BassDbmaj7, BassEb6);
let Bass12 = sequence(Bass8, BassFm, BassDb, BassAb, BassEb);
let Bass16 = repeat(Bass8, 2);
let Bass24 = repeat(Bass8, 3);

let DropBassFm = cycle(R8, [F1, F1, C2, F1, Ab1, F1, C2, Eb2], 112);
let DropBassDb = cycle(R8, [Db2, Db2, Ab2, Db2, F2, Db2, Ab2, C3], 112);
let DropBassAb = cycle(R8, [Ab1, Ab1, Eb2, Ab1, C2, Ab1, Eb2, G2], 112);
let DropBassEb = cycle(R8, [Eb2, Eb2, Bb1, Eb2, G2, Eb2, Bb1, Db2], 112);
let DropBassBbm = cycle(R8, [Bb1, Bb1, F2, Bb1, Db2, Bb1, F2, Ab2], 112);
let DropBassC = cycle(R8, [C2, C2, G2, C2, E2, C2, G2, Bb2], 112);
let DropBassDbmaj7 = cycle(R8, [Db2, Db2, Ab2, Db2, F2, Db2, Ab2, Eb2], 112);
let DropBassEb6 = cycle(R8, [Eb1, Eb1, Bb1, Eb1, G2, Eb1, Bb1, C3], 112);
let DropBass8 = sequence(DropBassFm, DropBassDb, DropBassAb, DropBassEb,
                         DropBassBbm, DropBassC, DropBassDbmaj7, DropBassEb6);
let DropBass24 = repeat(DropBass8, 3);

// --- harmony: 16-bar 7/8 break ---------------------------------------------
let Pad7Db = cycle(R7Long, chordNotes("Dbmaj9", Db3, Db5, 5, 0), 50);
let Pad7Bbm = cycle(R7Long, chordNotes("Bbm9", Bb2, Bb4, 5, 0), 50);
let Pad7Gb = cycle(R7Long, chordNotes("Gbmaj7", Gb2, Gb4, 5, 0), 50);
let Pad7C = cycle(R7Long, chordNotes("C7b9", C3, C5, 5, 0), 50);
let Pad7x16 = sequence(repeat(Pad7Db, 4), repeat(Pad7Bbm, 4),
                       repeat(Pad7Gb, 4), repeat(Pad7C, 4));

let Choir7Db = cycle(R7Long, chordNotes("Dbmaj9", Db3, Db5, 4, 0), 44);
let Choir7Bbm = cycle(R7Long, chordNotes("Bbm9", Bb2, Bb4, 4, 0), 44);
let Choir7Gb = cycle(R7Long, chordNotes("Gbmaj7", Gb2, Gb4, 4, 0), 44);
let Choir7C = cycle(R7Long, chordNotes("C7b9", C3, C5, 4, 0), 44);
let Choir7x16 = sequence(repeat(Choir7Db, 4), repeat(Choir7Bbm, 4),
                         repeat(Choir7Gb, 4), repeat(Choir7C, 4));

let P7Db = cycle(R7, chordNotes("Dbmaj9", Db3, Db5, 7, 0), 72);
let P7Bbm = cycle(R7, chordNotes("Bbm9", Bb2, Bb4, 7, 0), 72);
let P7Gb = cycle(R7, chordNotes("Gbmaj7", Gb2, Gb4, 7, 0), 72);
let P7C = cycle(R7, chordNotes("C7b9", C3, C5, 7, 0), 72);
let Piano7x16 = sequence(repeat(P7Db, 4), repeat(P7Bbm, 4),
                         repeat(P7Gb, 4), repeat(P7C, 4));

let Bass7Db = cycle(R7Bass, chordNotes("Dbmaj9", Db1, Db2, 2, 0), 104);
let Bass7Bbm = cycle(R7Bass, chordNotes("Bbm9", Bb1, Bb2, 2, 0), 104);
let Bass7Gb = cycle(R7Bass, chordNotes("Gbmaj7", Gb1, Gb2, 2, 0), 104);
let Bass7C = cycle(R7Bass, chordNotes("C7b9", C1, C2, 2, 0), 104);
let Bass7x16 = sequence(repeat(Bass7Db, 4), repeat(Bass7Bbm, 4),
                        repeat(Bass7Gb, 4), repeat(Bass7C, 4));

// --- harmony: G-minor final lift -------------------------------------------
let LiftGm = cycle(RWhole, chordNotes("Gm9", G3, G5, 5, 0), 52);
let LiftEb = cycle(RWhole, chordNotes("Ebmaj9", Eb3, Eb5, 5, 0), 52);
let LiftBb = cycle(RWhole, chordNotes("Bb6", Bb2, Bb4, 5, 1), 52);
let LiftF = cycle(RWhole, chordNotes("F/A", F2, F4, 5, 0), 52);
let LiftPad4 = sequence(LiftGm, LiftEb, LiftBb, LiftF);
let LiftPad8 = repeat(LiftPad4, 2);

let LiftChoir4 = sequence(
    cycle(RWhole, chordNotes("Gm9", G3, G5, 5, 1), 44),
    cycle(RWhole, chordNotes("Ebmaj9", Eb3, Eb5, 5, 1), 44),
    cycle(RWhole, chordNotes("Bb6", Bb2, Bb4, 5, 0), 44),
    cycle(RWhole, chordNotes("F/A", F2, F4, 5, 0), 44));
let LiftChoir8 = repeat(LiftChoir4, 2);

let LiftStr4 = sequence(
    cycle(RWhole, chordNotes("Gm9", G2, G4, 4, 0), 42),
    cycle(RWhole, chordNotes("Ebmaj9", Eb2, Eb4, 4, 0), 42),
    cycle(RWhole, chordNotes("Bb6", Bb1, Bb3, 4, 0), 42),
    cycle(RWhole, chordNotes("F/A", F2, F4, 4, 0), 42));
let LiftStr8 = repeat(LiftStr4, 2);

let LiftBass4 = sequence(
    cycle(R8, chordNotes("Gm9", G1, G2, 3, 0), 108),
    cycle(R8, chordNotes("Ebmaj9", Eb1, Eb2, 3, 0), 108),
    cycle(R8, chordNotes("Bb6", Bb1, Bb2, 3, 0), 108),
    cycle(R8, chordNotes("F/A", F1, F2, 3, 0), 108));
let LiftBass8 = repeat(LiftBass4, 2);

// --- themes ----------------------------------------------------------------
let ThemeAQuestion = notes span 4 bars {
  F5 @ 0 for 1/2 vel 94,
  Ab5 @ 1/2 for 1/4 vel 88,
  G5 @ 3/4 for 1/4 vel 90,
  F5 @ 1 for 1/2 vel 92,
  C5 @ 3/2 for 1/2 vel 84,
  Db5 @ 2 for 1/4 vel 86,
  Eb5 @ 9/4 for 1/4 vel 88,
  F5 @ 5/2 for 1/2 vel 92,
  C5 @ 3 for 1/2 vel 84,
  Ab4 @ 7/2 for 1/2 vel 80
};
let ThemeAAnswer = notes span 4 bars {
  F5 @ 0 for 1/2 vel 94,
  Ab5 @ 1/2 for 1/4 vel 90,
  Bb5 @ 3/4 for 1/4 vel 92,
  Ab5 @ 1 for 1/2 vel 92,
  G5 @ 3/2 for 1/4 vel 88,
  F5 @ 7/4 for 1/4 vel 90,
  Db6 @ 2 for 1/4 vel 100,
  C6 @ 9/4 for 1/4 vel 96,
  Ab5 @ 5/2 for 1/2 vel 92,
  F5 @ 3 for 1 whole vel 96
};
let ThemeA = sequence(ThemeAQuestion, ThemeAAnswer);
let ThemeA2 = diatonicTranspose(ThemeA, 2);
let ThemeAOct = transpose(ThemeA, 12 st);

let ThemeBQuestion = notes span 4 bars {
  F5 @ 0 for 1/8 vel 108,
  Ab5 @ 1/8 for 1/8 vel 102,
  C6 @ 1/4 for 1/4 vel 112,
  Bb5 @ 1/2 for 1/8 vel 104,
  Ab5 @ 5/8 for 1/8 vel 100,
  F5 @ 3/4 for 1/4 vel 106,
  Db6 @ 1 for 1/8 vel 110,
  C6 @ 9/8 for 1/8 vel 106,
  Ab5 @ 5/4 for 1/4 vel 102,
  G5 @ 3/2 for 1/4 vel 100,
  F5 @ 7/4 for 1/4 vel 98,
  Eb6 @ 2 for 1/8 vel 112,
  Db6 @ 17/8 for 1/8 vel 106,
  C6 @ 9/4 for 1/4 vel 110,
  Ab5 @ 5/2 for 1/4 vel 102,
  Bb5 @ 11/4 for 1/4 vel 104,
  C6 @ 3 for 1/2 vel 112,
  G5 @ 7/2 for 1/4 vel 98,
  F5 @ 15/4 for 1/4 vel 96
};
let ThemeBAnswer = notes span 4 bars {
  F5 @ 0 for 1/8 vel 108,
  Ab5 @ 1/8 for 1/8 vel 102,
  C6 @ 1/4 for 1/4 vel 112,
  Db6 @ 1/2 for 1/8 vel 108,
  C6 @ 5/8 for 1/8 vel 104,
  Ab5 @ 3/4 for 1/4 vel 102,
  Bb5 @ 1 for 1/8 vel 104,
  C6 @ 9/8 for 1/8 vel 108,
  Db6 @ 5/4 for 1/4 vel 110,
  Eb6 @ 3/2 for 1/4 vel 112,
  F6 @ 7/4 for 1/4 vel 116,
  Eb6 @ 2 for 1/8 vel 110,
  Db6 @ 17/8 for 1/8 vel 106,
  C6 @ 9/4 for 1/4 vel 108,
  Bb5 @ 5/2 for 1/4 vel 102,
  Ab5 @ 11/4 for 1/4 vel 98,
  C6 @ 3 for 1/2 vel 108,
  F5 @ 7/2 for 1/2 vel 96
};
let ThemeB = sequence(ThemeBQuestion, ThemeBAnswer);

let ThemeBAlt = notes span 8 bars {
  F5 @ 0 for 1/4 vel 110,
  Ab5 @ 1/4 for 1/4 vel 104,
  Db6 @ 1/2 for 1/2 vel 114,
  C6 @ 1 for 1/4 vel 106,
  Ab5 @ 5/4 for 1/4 vel 102,
  Bb5 @ 3/2 for 1/2 vel 108,
  Eb6 @ 2 for 1/4 vel 112,
  Db6 @ 9/4 for 1/4 vel 108,
  C6 @ 5/2 for 1/2 vel 110,
  Ab5 @ 3 for 1/2 vel 102,
  G5 @ 7/2 for 1/2 vel 100,
  F5 @ 4 for 1/4 vel 104,
  C6 @ 17/4 for 1/4 vel 108,
  Eb6 @ 9/2 for 1/2 vel 114,
  Db6 @ 5 for 1/4 vel 108,
  C6 @ 21/4 for 1/4 vel 104,
  Ab5 @ 11/2 for 1/2 vel 102,
  Bb5 @ 6 for 1/4 vel 106,
  C6 @ 25/4 for 1/4 vel 108,
  Db6 @ 13/2 for 1/2 vel 112,
  F6 @ 7 for 1 whole vel 116
};

let ThemeC = notes span 7/2 whole {
  Db5 @ 0 for 3/8 vel 92,
  Eb5 @ 3/8 for 2/8 vel 88,
  F5 @ 5/8 for 2/8 vel 90,
  Ab5 @ 7/8 for 3/8 vel 96,
  Gb5 @ 10/8 for 2/8 vel 92,
  F5 @ 12/8 for 2/8 vel 90,
  Eb5 @ 14/8 for 3/8 vel 88,
  Db5 @ 17/8 for 2/8 vel 86,
  C5 @ 19/8 for 2/8 vel 84,
  Bb4 @ 21/8 for 7/8 vel 86
};
let ThemeC2 = notes span 7/2 whole {
  F5 @ 0 for 2/8 vel 90,
  Ab5 @ 2/8 for 2/8 vel 94,
  Db6 @ 4/8 for 3/8 vel 98,
  C6 @ 7/8 for 2/8 vel 94,
  Ab5 @ 9/8 for 2/8 vel 92,
  F5 @ 11/8 for 3/8 vel 90,
  Eb5 @ 14/8 for 2/8 vel 88,
  Db5 @ 16/8 for 2/8 vel 86,
  C5 @ 18/8 for 3/8 vel 88,
  Db5 @ 21/8 for 7/8 vel 84
};
let ThemeCBridge = notes span 7/2 whole {
  Bb4 @ 0 for 3/8 vel 88,
  Db5 @ 3/8 for 2/8 vel 86,
  F5 @ 5/8 for 2/8 vel 90,
  Eb5 @ 7/8 for 3/8 vel 88,
  Db5 @ 10/8 for 2/8 vel 86,
  C5 @ 12/8 for 2/8 vel 84,
  Ab4 @ 14/8 for 3/8 vel 84,
  Bb4 @ 17/8 for 2/8 vel 82,
  C5 @ 19/8 for 2/8 vel 84,
  Db5 @ 21/8 for 7/8 vel 80
};

let ThemeD = notes span 8 bars {
  G5 @ 0 for 1/2 vel 96,
  Bb5 @ 1/2 for 1/4 vel 92,
  A5 @ 3/4 for 1/4 vel 94,
  G5 @ 1 for 1/2 vel 94,
  D5 @ 3/2 for 1/2 vel 86,
  Eb5 @ 2 for 1/4 vel 90,
  F5 @ 9/4 for 1/4 vel 92,
  G5 @ 5/2 for 1/2 vel 96,
  A5 @ 3 for 1/2 vel 94,
  Bb5 @ 7/2 for 1/2 vel 98,
  D6 @ 4 for 1/4 vel 104,
  C6 @ 17/4 for 1/4 vel 100,
  Bb5 @ 9/2 for 1/2 vel 98,
  A5 @ 5 for 1/2 vel 94,
  G5 @ 11/2 for 1/4 vel 90,
  F5 @ 23/4 for 1/4 vel 88,
  Eb5 @ 6 for 1/2 vel 92,
  D5 @ 13/2 for 1/2 vel 90,
  G5 @ 7 for 1 whole vel 98
};

let Counter4 = notes span 4 bars {
  Ab3 @ 0 for 1/2 vel 64,
  G3 @ 1/2 for 1/2 vel 62,
  F3 @ 1 for 1/2 vel 62,
  C3 @ 3/2 for 1/2 vel 60,
  Db3 @ 2 for 1/2 vel 62,
  C3 @ 5/2 for 1/2 vel 60,
  Bb2 @ 3 for 1 whole vel 60
};
let Counter8 = repeat(Counter4, 2);
let Counter16 = repeat(Counter4, 4);
let Counter24 = repeat(Counter4, 6);

// --- drums: dubstep 4/4 ----------------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 127,
  C2 @ 3/8 for 1/16 vel 112,
  C2 @ 3/4 for 1/16 vel 118,
  C2 @ 7/8 for 1/16 vel 102
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 127,
  C2 @ 1/4 for 1/16 vel 108,
  C2 @ 5/8 for 1/16 vel 116,
  C2 @ 3/4 for 1/16 vel 104
};
let KickFill = notes span 1 bars {
  C2 @ 0 for 1/16 vel 127,
  C2 @ 1/2 for 1/16 vel 118,
  C2 @ 5/8 for 1/16 vel 94,
  C2 @ 3/4 for 1/16 vel 114,
  C2 @ 13/16 for 1/16 vel 102,
  C2 @ 7/8 for 1/16 vel 122
};
let KickC = notes span 1 bars {
  C2 @ 0 for 1/16 vel 118,
  C2 @ 1/2 for 1/16 vel 104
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
  D2 @ 5/8 for 1/32 vel 58,
  D2 @ 7/8 for 1/32 vel 44
};
let SnareFill = notes span 1 bars {
  D2 @ 1/2 for 1/16 vel 108,
  D2 @ 9/16 for 1/16 vel 112,
  D2 @ 5/8 for 1/16 vel 116,
  D2 @ 11/16 for 1/16 vel 120,
  D2 @ 3/4 for 1/16 vel 122,
  D2 @ 13/16 for 1/16 vel 124,
  D2 @ 7/8 for 1/16 vel 127
};
let Snare4 = sequence(SnareA, SnareB, SnareA, SnareFill);
let Snare8 = repeat(Snare4, 2);
let Snare12 = repeat(Snare4, 3);
let Snare16 = repeat(Snare4, 4);
let Snare24 = repeat(Snare4, 6);

let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 34, F#5 @ 1/16 for 1/16 vel 24,
  F#5 @ 1/8 for 1/16 vel 30, F#5 @ 3/16 for 1/16 vel 22,
  F#5 @ 1/4 for 1/16 vel 34, F#5 @ 5/16 for 1/16 vel 24,
  F#5 @ 3/8 for 1/16 vel 30, F#5 @ 7/16 for 1/16 vel 22,
  F#5 @ 1/2 for 1/16 vel 36, F#5 @ 9/16 for 1/16 vel 24,
  F#5 @ 5/8 for 1/16 vel 30, F#5 @ 11/16 for 1/16 vel 22,
  F#5 @ 3/4 for 1/16 vel 34, F#5 @ 13/16 for 1/16 vel 24,
  F#5 @ 7/8 for 1/16 vel 30, F#5 @ 15/16 for 1/16 vel 22
};
let HatB = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 30, F#5 @ 1/4 for 1/16 vel 24,
  F#5 @ 1/2 for 1/16 vel 32, F#5 @ 3/4 for 1/16 vel 24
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
  D3 @ 3/4 for 1/16 vel 54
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

let Crash4 = notes span 4 bars { C6 @ 0 for 1/2 vel 70 };
let Crash8 = repeat(Crash4, 2);
let Crash12 = repeat(Crash4, 3);
let Crash16 = repeat(Crash4, 4);
let Crash24 = repeat(Crash4, 6);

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

// --- drums: 7/8 break ------------------------------------------------------
let Kick7 = notes span 7/8 whole {
  C2 @ 0 for 1/16 vel 110,
  C2 @ 3/8 for 1/16 vel 94,
  C2 @ 5/8 for 1/16 vel 88
};
let Hat7 = notes span 7/8 whole {
  F#5 @ 0 for 1/16 vel 28,
  F#5 @ 1/8 for 1/16 vel 20,
  F#5 @ 2/8 for 1/16 vel 26,
  F#5 @ 3/8 for 1/16 vel 20,
  F#5 @ 4/8 for 1/16 vel 28,
  F#5 @ 5/8 for 1/16 vel 20,
  F#5 @ 6/8 for 1/16 vel 24
};
let Tom7 = notes span 7/8 whole {
  A1 @ 3/8 for 1/16 vel 76,
  G1 @ 5/8 for 1/16 vel 90
};
let Impact7 = notes span 7/8 whole { C1 @ 0 for 1/2 vel 124 };
let Riser7 = notes span 7/2 whole { C6 @ 0 for 7/2 whole vel 54 };

// --- long spans ------------------------------------------------------------
let Drone8 = notes span 8 bars {
  F1 @ 0 for 8 bars vel 44,
  C2 @ 0 for 8 bars vel 36
};
let Drone14 = notes span 14 whole {
  Db2 @ 0 for 14 whole vel 40,
  Ab2 @ 0 for 14 whole vel 32
};
let LiftDropBass4 = sequence(
    cycle(R8, [G1, G1, D2, G1, Bb2, G1, D2, F2], 112),
    cycle(R8, [Eb1, Eb1, Bb1, Eb1, G2, Eb1, Bb1, D2], 112),
    cycle(R8, [Bb1, Bb1, F2, Bb1, D2, Bb1, F2, Ab2], 112),
    cycle(R8, [F1, F1, C2, F1, A2, F1, C2, Eb2], 112));
let LiftDropBass8 = repeat(LiftDropBass4, 2);
let FinalDropBass16 = sequence(DropBass8, LiftDropBass8);
let FinalPad16 = sequence(Pad8, LiftPad8);
let FinalChoir16 = sequence(Choir8, LiftChoir8);
let FinalStr16 = sequence(Str8, LiftStr8);
let FinalBass16 = sequence(Bass8, LiftBass8);
let FinalLead = sequence(ThemeB, ThemeD);
let FinalLeadOct = transpose(FinalLead, 12 st);
let FinalCounter16 = sequence(Counter8, transpose(Counter8, 2 st));
let OutroPad4 = sequence(PadFm, PadDb, PadAb, PadFm);
let OutroPad8 = repeat(OutroPad4, 2);
let OutroChoir4 = sequence(ChoirFm, ChoirDb, ChoirAb, ChoirFm);
let OutroChoir8 = repeat(OutroChoir4, 2);
let OutroBass4 = sequence(BassFm, BassDb, BassAb, BassFm);
let OutroBass8 = repeat(OutroBass4, 2);
let OutroPiano = sequence(ThemeAQuestion, ThemeAAnswer);

// --- tracks ----------------------------------------------------------------
track Kick { asset = KickSample; role = percussion; gain = -2 dB; insert KickEq; insert KickComp; }
track Snare { asset = SnareSample; role = percussion; gain = -3 dB; insert SnareHp; insert SnareDrive; insert SnareComp; send 0.14 to Space; }
track Clap { asset = ClapSample; role = percussion; gain = -9 dB; insert SnareHp; send 0.18 to Space; }
track Hats { asset = HatSample; role = percussion; gain = -14 dB; pan = 0.22; insert HatHp; }
track Open { asset = OpenHatSample; role = percussion; gain = -18 dB; pan = -0.2; insert HatHp; }
track Ride { asset = RideSample; role = percussion; gain = -17 dB; pan = 0.18; insert RideHp; send 0.15 to Space; }
track Crash { asset = CrashSample; role = percussion; gain = -15 dB; send 0.3 to Space; }
track Impact { asset = ImpactSample; role = percussion; gain = -4 dB; send 0.22 to Space; }
track Riser { asset = RiserSample; role = texture; gain = -15 dB; insert RiserFilter; send 0.2 to Space; }
track Toms { asset = TomSample; role = percussion; gain = -9 dB; pan = -0.18; insert TomDrive; send 0.18 to Space; }
track Sub { asset = VitalBassInst; role = bass; gain = -4 dB; insert BassComp; sidechain BassComp from Kick; }
track Reese { asset = VitalBassInst; role = bass; gain = -9 dB; insert BassDrive; insert BassComp; sidechain BassComp from Kick; }
track Piano { asset = ConcertPianoInst; role = melodic; gain = -6 dB; insert PianoHp; insert PianoEq; insert PianoChorus; send 0.2 to Space; send 0.12 to PlateBus; }
track Felt { asset = FeltPianoInst; role = harmony; gain = -11 dB; insert PianoChorus; send 0.25 to Space; }
track Strings { asset = StringInst; role = harmony; gain = -10 dB; insert StringHp; insert StringChorus; insert StringWidth; insert StringDuck; sidechain StringDuck from Kick; send 0.3 to Space; }
track Cello { asset = CelloInst; role = harmony; gain = -10 dB; insert StringHp; insert StringChorus; send 0.24 to Space; }
track Violin { asset = ViolinInst; role = melodic; gain = -8 dB; insert StringHp; insert StringChorus; send 0.22 to Space; send 0.14 to PlateBus; }
track Lead { asset = VitalLeadInst; role = melodic; gain = -6 dB; insert LeadDrive; insert LeadFilter; insert LeadWidth; send 0.25 to EchoBus; send 0.18 to Space; }
track Lead2 { asset = VitalLead2Inst; role = melodic; gain = -9 dB; insert LeadDrive; insert LeadFilter; send 0.18 to EchoBus; send 0.14 to Space; }
track LeadOct { asset = WideSawInst; role = harmony; gain = -14 dB; insert PianoChorus; send 0.18 to Space; }
track Arp { asset = VitalArpInst; role = melodic; gain = -12 dB; insert ArpFlanger; insert ArpCrush; send 0.24 to EchoBus; }
track Pad { asset = VitalPadInst; role = harmony; gain = -11 dB; insert PadPhaser; insert PadWidth; insert PadDuck; sidechain PadDuck from Kick; send 0.36 to Space; }
track Choir { asset = VitalChoirInst; role = harmony; gain = -12 dB; insert StringWidth; send 0.4 to Space; }
track Halo { asset = VitalBellInst; role = melodic; gain = -10 dB; send 0.24 to EchoBus; send 0.3 to Space; }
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
  clip Piano "VerseA Arp" { play Arp16; }
  clip Felt "VerseA Stabs" { play Stab16; }
  clip Violin "VerseA Q" { play ThemeAQuestion; }
  clip Violin "VerseA A" at 4 bars { play ThemeAAnswer; }
  clip Violin "VerseA Q2" at 8 bars { play ThemeAQuestion; }
  clip Violin "VerseA A2" at 12 bars { play ThemeAAnswer; }
  clip Cello "VerseA Cello" { play Counter16; }
  clip Sub "VerseA Bass" { play Bass16; }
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
  clip Piano "VerseB Arp" { play Arp12; }
  clip Felt "VerseB Stabs" { play Stab12; }
  clip Lead "VerseB Lead" { play ThemeA; }
  clip Lead2 "VerseB Answer" at 8 bars { play ThemeAAnswer; }
  clip Cello "VerseB Cello" { play Counter8; }
  clip Sub "VerseB Bass" { play Bass12; }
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
  clip Impact "PreLift Impact" at 7 bars { play Impact1; }
}

section Drop(24 bars) {
  clip Impact "Drop Impact" { play Impact1; }
  clip Crash "Drop Crash A" { play Crash12; }
  clip Crash "Drop Crash B" at 12 bars { play Crash12; }
  clip Pad "Drop Pad" { play Pad24; }
  clip Strings "Drop Strings" { play Str24; }
  clip Choir "Drop Choir" at 16 bars { play Choir8; }
  clip Lead "Drop Lead" { play repeat(ThemeB, 3); }
  clip Lead2 "Drop Answer" at 8 bars { play repeat(ThemeBAnswer, 4); }
  clip LeadOct "Drop Octave" at 16 bars { play transpose(ThemeB, 12 st); }
  clip Halo "Drop Halo" { play ThemeBQuestion; }
  clip Cello "Drop Cello" { play Counter24; }
  clip Sub "Drop Sub" { play DropBass24; }
  clip Reese "Drop Reese" { play DropBass24; }
  clip Kick "Drop Kick" { play Kick24; }
  clip Snare "Drop Snare" { play Snare24; }
  clip Clap "Drop Clap" { play Clap24; }
  clip Hats "Drop Hats" { play Hat24; }
  clip Open "Drop Open" { play Open24; }
  clip Toms "Drop Toms" at 20 bars { play Tom4; }
  clip Riser "Drop Riser" at 20 bars { play Riser4; }
}

section Break(16 bars) meter 7/8 grouping 2+2+3 {
  clip Pad "Break Pad" { play Pad7x16; }
  clip Choir "Break Choir" { play Choir7x16; }
  clip Piano "Break Piano" { play Piano7x16; }
  clip Sub "Break Bass" { play Bass7x16; }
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
  clip Piano "Bridge Q" { play ThemeAQuestion; }
  clip Piano "Bridge A" at 4 bars { play ThemeAAnswer; }
  clip Violin "Bridge Violin" at 4 bars { play ThemeAQuestion; }
  clip Cello "Bridge Cello" { play Counter8; }
  clip Sub "Bridge Bass" { play Bass8; }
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
  clip Strings "Drop2 Strings" { play Str24; }
  clip Choir "Drop2 Choir" at 8 bars { play Choir16; }
  clip Lead "Drop2 Lead" { play repeat(ThemeBAlt, 3); }
  clip Lead2 "Drop2 Answer" at 8 bars { play repeat(ThemeB, 2); }
  clip LeadOct "Drop2 Octave" at 8 bars { play transpose(repeat(ThemeB, 2), 12 st); }
  clip Cello "Drop2 Cello" { play Counter24; }
  clip Sub "Drop2 Sub" { play DropBass24; }
  clip Reese "Drop2 Reese" { play DropBass24; }
  clip Kick "Drop2 Kick" { play Kick24; }
  clip Snare "Drop2 Snare" { play Snare24; }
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
  clip Crash "Final Crash" { play Crash16; }
  clip Ride "Final Ride" { play Ride16; }
  clip Pad "Final Pad" { play FinalPad16; }
  clip Choir "Final Choir" { play FinalChoir16; }
  clip Strings "Final Strings" { play FinalStr16; }
  clip Lead "Final Lead" { play FinalLead; }
  clip Lead2 "Final Answer" at 8 bars { play ThemeD; }
  clip LeadOct "Final Octave" { play FinalLeadOct; }
  clip Cello "Final Cello" { play FinalCounter16; }
  clip Sub "Final Sub" { play FinalDropBass16; }
  clip Reese "Final Reese" { play FinalDropBass16; }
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
  clip Felt "Outro Felt" { play Stab8; }
  clip Violin "Outro Violin" { play ThemeA; }
  clip Halo "Outro Halo" { play ThemeAQuestion; }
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
  gain = 0.6 dB;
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
  0: 900 linear,
  24: 2200 smoothstep,
  36: 5000 smoothstep,
  44: 15000 smoothstep,
  60: 9500 linear,
  68: 3200 smoothstep,
  82: 1200 smoothstep,
  90: 3000 smoothstep,
  98: 16000 smoothstep,
  122: 11000 linear,
  130: 14000 smoothstep,
  138: 3400 smoothstep,
  146: 900 smoothstep
};
curve CrushArc on musical for 146 whole = keyframes {
  0: 0.04 linear,
  36: 0.08 linear,
  44: 0.28 linear,
  68: 0.1 linear,
  82: 0.05 linear,
  98: 0.32 linear,
  122: 0.24 linear,
  138: 0.1 linear,
  146: 0.03 linear
};
curve PadPhaserArc on musical for 146 whole = keyframes {
  0: 0.12 linear,
  36: 0.3 linear,
  44: 0.42 linear,
  68: 0.2 linear,
  82: 0.15 linear,
  98: 0.44 linear,
  122: 0.34 linear,
  138: 0.18 linear,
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
  116: 400 smoothstep,
  122: 15000 smoothstep,
  142: 400 smoothstep,
  146: 400 linear
};

automation master.volume = MasterArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Lead2.LeadFilter.frequency = LeadSweep;
automation Arp.ArpCrush.mix = CrushArc;
automation Pad.PadPhaser.mix = PadPhaserArc;
automation Riser.RiserFilter.frequency = RiserSweep;

export wav("sunder.wav");
