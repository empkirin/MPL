// "Prismatica" - a three-minute artcore piece at 191 BPM.
//
// 136 bars of 4/4 plus 8 bars of 7/8 = 572 quarter-note beats.
// At 191 BPM that is 179.69 s of musical time, before the render tail.
//
// Original themes. The vocabulary follows .dsh/skills/feryquitous-artcore:
// tense D-minor melody, 3/8 piano cells over 4/4, a 7/8 break, a whole-step
// lift to E minor for the final, and the hybrid bowed-string model.

import "std/harmony.mpl";

project Prismatica {
  tempo = 191 bpm;
  meter = 4/4;
  key = D minor;
}

// --- instruments -----------------------------------------------------------
asset VitalPadInst = instrument("VitalAurora");
asset VitalVeilInst = instrument("VitalVeil");
asset VitalLeadInst = instrument("VitalSeraph");
asset VitalPrismInst = instrument("VitalPrism");
asset VitalEmberInst = instrument("VitalEmber");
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
  frequency = 3400 Hz;
  q = 0.85;
  gain = 2.8 dB;
};
processor PianoChorus = chorus {
  rate = 0.33 Hz;
  depth = 0.34;
  mix = 0.2;
};
processor StringHp = biquad {
  mode = highpass;
  frequency = 90 Hz;
  q = 0.7;
};
processor StringChorus = chorus {
  rate = 0.21 Hz;
  depth = 0.38;
  mix = 0.25;
};
processor StringWidth = stereowidth {
  width = 1.32;
  mono = 0.12;
};
processor StringDuck = compressor {
  threshold = -21 dB;
  ratio = 2.4;
  attack = 20 ms;
  release = 180 ms;
  makeup = 2 dB;
};
processor StringTrem = tremolo {
  rate = 6.4 Hz;
  depth = 0.34;
};
processor PadPhaser = phaser {
  rate = 0.15 Hz;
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
  rate = 0.24 Hz;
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
  drive = 6.5 dB;
  tone = 0.66;
  mix = 0.68;
};
processor LeadFilter = biquad {
  mode = lowpass;
  frequency = 9000 Hz;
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

// --- harmony: D minor ------------------------------------------------------
let PadDm = cycle(RWhole, chordNotes("Dm9", D3, D5, 5, 0), 50);
let PadBb = cycle(RWhole, chordNotes("Bbmaj9", Bb2, Bb4, 5, 0), 50);
let PadF = cycle(RWhole, chordNotes("Fmaj9", F2, F4, 5, 1), 50);
let PadC = cycle(RWhole, chordNotes("C/G", G2, G4, 5, 0), 50);
let PadGm = cycle(RWhole, chordNotes("Gm9", G2, G4, 5, 0), 50);
let PadA = cycle(RWhole, chordNotes("A7b9", A2, A4, 5, 0), 50);
let PadBbmaj7 = cycle(RWhole, chordNotes("Bbmaj7", Bb2, Bb4, 5, 0), 50);
let PadC6 = cycle(RWhole, chordNotes("C6", C3, C5, 5, 1), 50);
let Pad8 = sequence(PadDm, PadBb, PadF, PadC, PadGm, PadA, PadBbmaj7, PadC6);
let Pad4 = sequence(PadDm, PadBb, PadF, PadC);
let Pad12 = sequence(Pad8, Pad4);
let Pad20 = sequence(repeat(Pad8, 2), Pad4);
let Pad24 = repeat(Pad8, 3);

let ChoirDm = cycle(RWhole, chordNotes("Dm9", D3, D5, 5, 1), 42);
let ChoirBb = cycle(RWhole, chordNotes("Bbmaj9", Bb2, Bb4, 5, 0), 42);
let ChoirF = cycle(RWhole, chordNotes("Fmaj9", F2, F4, 5, 1), 42);
let ChoirC = cycle(RWhole, chordNotes("C/G", G2, G4, 5, 0), 42);
let ChoirGm = cycle(RWhole, chordNotes("Gm9", G2, G4, 5, 1), 42);
let ChoirA = cycle(RWhole, chordNotes("A7b9", A2, A4, 5, 0), 42);
let ChoirBbmaj7 = cycle(RWhole, chordNotes("Bbmaj7", Bb2, Bb4, 5, 0), 42);
let ChoirC6 = cycle(RWhole, chordNotes("C6", C3, C5, 5, 1), 42);
let Choir8 = sequence(ChoirDm, ChoirBb, ChoirF, ChoirC, ChoirGm, ChoirA,
                      ChoirBbmaj7, ChoirC6);
let Choir12 = sequence(Choir8, sequence(ChoirDm, ChoirBb, ChoirF, ChoirC));
let Choir20 = sequence(repeat(Choir8, 2), sequence(ChoirDm, ChoirBb, ChoirF, ChoirC));
let Choir24 = repeat(Choir8, 3);

let StrDm = cycle(RWhole, chordNotes("Dm9", D2, D4, 4, 0), 40);
let StrBb = cycle(RWhole, chordNotes("Bbmaj9", Bb1, Bb3, 4, 0), 40);
let StrF = cycle(RWhole, chordNotes("Fmaj9", F2, F4, 4, 0), 40);
let StrC = cycle(RWhole, chordNotes("C/G", G2, G4, 4, 0), 40);
let StrGm = cycle(RWhole, chordNotes("Gm9", G2, G4, 4, 0), 40);
let StrA = cycle(RWhole, chordNotes("A7b9", A1, A3, 4, 0), 40);
let StrBbmaj7 = cycle(RWhole, chordNotes("Bbmaj7", Bb1, Bb3, 4, 0), 40);
let StrC6 = cycle(RWhole, chordNotes("C6", C2, C4, 4, 0), 40);
let Str8 = sequence(StrDm, StrBb, StrF, StrC, StrGm, StrA, StrBbmaj7, StrC6);
let Str12 = sequence(Str8, sequence(StrDm, StrBb, StrF, StrC));
let Str20 = sequence(repeat(Str8, 2), sequence(StrDm, StrBb, StrF, StrC));
let Str24 = repeat(Str8, 3);

let ArpDm = cycle(R16, chordNotes("Dm9", D3, D5, 6, 0), 74);
let ArpBb = cycle(R16, chordNotes("Bbmaj9", Bb2, Bb4, 6, 1), 74);
let ArpF = cycle(R16, chordNotes("Fmaj9", F2, F4, 6, 1), 74);
let ArpC = cycle(R16, chordNotes("C/G", G2, G4, 6, 0), 74);
let ArpGm = cycle(R16, chordNotes("Gm9", G2, G4, 6, 0), 74);
let ArpA = cycle(R16, chordNotes("A7b9", A2, A4, 6, 0), 74);
let ArpBbmaj7 = cycle(R16, chordNotes("Bbmaj7", Bb2, Bb4, 6, 0), 74);
let ArpC6 = cycle(R16, chordNotes("C6", C3, C5, 6, 1), 74);
let Arp8 = sequence(ArpDm, ArpBb, ArpF, ArpC, ArpGm, ArpA, ArpBbmaj7, ArpC6);
let Arp12 = sequence(Arp8, sequence(ArpDm, ArpBb, ArpF, ArpC));
let Arp20 = sequence(repeat(Arp8, 2), sequence(ArpDm, ArpBb, ArpF, ArpC));
let Arp24 = repeat(Arp8, 3);

let StabDm = cycle(RStab, chordNotes("Dm9", D3, D5, 4, 0), 78);
let StabBb = cycle(RStab, chordNotes("Bbmaj9", Bb2, Bb4, 4, 0), 78);
let StabF = cycle(RStab, chordNotes("Fmaj9", F2, F4, 4, 1), 78);
let StabC = cycle(RStab, chordNotes("C/G", G2, G4, 4, 0), 78);
let StabGm = cycle(RStab, chordNotes("Gm9", G2, G4, 4, 0), 78);
let StabA = cycle(RStab, chordNotes("A7b9", A2, A4, 4, 0), 78);
let StabBbmaj7 = cycle(RStab, chordNotes("Bbmaj7", Bb2, Bb4, 4, 0), 78);
let StabC6 = cycle(RStab, chordNotes("C6", C3, C5, 4, 1), 78);
let Stab8 = sequence(StabDm, StabBb, StabF, StabC, StabGm, StabA,
                     StabBbmaj7, StabC6);
let Stab12 = sequence(Stab8, sequence(StabDm, StabBb, StabF, StabC));
let Stab20 = sequence(repeat(Stab8, 2), sequence(StabDm, StabBb, StabF, StabC));
let Stab24 = repeat(Stab8, 3);

let BassDm = cycle(R8, chordNotes("Dm9", D1, D2, 3, 0), 106);
let BassBb = cycle(R8, chordNotes("Bbmaj9", Bb1, Bb2, 3, 0), 106);
let BassF = cycle(R8, chordNotes("Fmaj9", F1, F2, 3, 0), 106);
let BassC = cycle(R8, chordNotes("C/G", C2, C3, 3, 0), 106);
let BassGm = cycle(R8, chordNotes("Gm9", G1, G2, 3, 0), 106);
let BassA = cycle(R8, chordNotes("A7b9", A1, A2, 3, 0), 106);
let BassBbmaj7 = cycle(R8, chordNotes("Bbmaj7", Bb1, Bb2, 3, 0), 106);
let BassC6 = cycle(R8, chordNotes("C6", C2, C3, 3, 0), 106);
let Bass8 = sequence(BassDm, BassBb, BassF, BassC, BassGm, BassA,
                     BassBbmaj7, BassC6);
let Bass12 = sequence(Bass8, sequence(BassDm, BassBb, BassF, BassC));
let Bass20 = sequence(repeat(Bass8, 2), sequence(BassDm, BassBb, BassF, BassC));
let Bass24 = repeat(Bass8, 3);

let DropBassDm = cycle(R8, [D1, D1, A1, D1, F2, D1, A1, C2], 112);
let DropBassBb = cycle(R8, [Bb1, Bb1, F2, Bb1, D2, Bb1, F2, A2], 112);
let DropBassF = cycle(R8, [F1, F1, C2, F1, A2, F1, C2, E2], 112);
let DropBassC = cycle(R8, [C2, C2, G2, C2, E2, C2, G2, B2], 112);
let DropBassGm = cycle(R8, [G1, G1, D2, G1, Bb2, G1, D2, F2], 112);
let DropBassA = cycle(R8, [A1, A1, E2, A1, G2, A1, C#2, E2], 112);
let DropBassBbmaj7 = cycle(R8, [Bb1, Bb1, F2, Bb1, D2, Bb1, F2, C2], 112);
let DropBassC6 = cycle(R8, [C2, C2, G2, C2, E2, C2, G2, A2], 112);
let DropBass8 = sequence(DropBassDm, DropBassBb, DropBassF, DropBassC,
                         DropBassGm, DropBassA, DropBassBbmaj7, DropBassC6);
let DropBass12 = sequence(DropBass8, sequence(DropBassDm, DropBassBb, DropBassF, DropBassC));
let DropBass20 = sequence(repeat(DropBass8, 2), sequence(DropBassDm, DropBassBb, DropBassF, DropBassC));
let DropBass24 = repeat(DropBass8, 3);

// --- 3/8 piano cells over 4/4 ---------------------------------------------
let P3Dm = cycle(R3, chordNotes("Dm9", D4, D6, 7, 0), 70);
let P3Bb = cycle(R3, chordNotes("Bbmaj9", Bb3, Bb5, 7, 0), 70);
let P3F = cycle(R3, chordNotes("Fmaj9", F3, F5, 7, 1), 70);
let P3C = cycle(R3, chordNotes("C/G", G3, G5, 7, 0), 70);
let P3Gm = cycle(R3, chordNotes("Gm9", G3, G5, 7, 0), 70);
let P3A = cycle(R3, chordNotes("A7b9", A3, A5, 7, 0), 70);
let P3Bbmaj7 = cycle(R3, chordNotes("Bbmaj7", Bb3, Bb5, 7, 0), 70);
let P3C6 = cycle(R3, chordNotes("C6", C4, C6, 7, 1), 70);
let P3Seq = sequence(P3Dm, P3Bb, P3F, P3C, P3Gm, P3A, P3Bbmaj7, P3C6);
let Piano3x12 = repeat(P3Seq, 4);

// --- harmony: 7/8 break ----------------------------------------------------
let Pad7Bb = cycle(R7Long, chordNotes("Bbmaj9", Bb2, Bb4, 5, 0), 50);
let Pad7Gm = cycle(R7Long, chordNotes("Gm9", G2, G4, 5, 0), 50);
let Pad7Eb = cycle(R7Long, chordNotes("Ebmaj7", Eb2, Eb4, 5, 0), 50);
let Pad7A = cycle(R7Long, chordNotes("A7b9", A2, A4, 5, 0), 50);
let Pad7x8 = sequence(repeat(Pad7Bb, 2), repeat(Pad7Gm, 2),
                      repeat(Pad7Eb, 2), repeat(Pad7A, 2));

let Choir7Bb = cycle(R7Long, chordNotes("Bbmaj9", Bb3, Bb5, 4, 0), 44);
let Choir7Gm = cycle(R7Long, chordNotes("Gm9", G3, G5, 4, 0), 44);
let Choir7Eb = cycle(R7Long, chordNotes("Ebmaj7", Eb3, Eb5, 4, 0), 44);
let Choir7A = cycle(R7Long, chordNotes("A7b9", A3, A5, 4, 0), 44);
let Choir7x8 = sequence(repeat(Choir7Bb, 2), repeat(Choir7Gm, 2),
                        repeat(Choir7Eb, 2), repeat(Choir7A, 2));

let P7Bb = cycle(R7, chordNotes("Bbmaj9", Bb3, Bb5, 7, 0), 72);
let P7Gm = cycle(R7, chordNotes("Gm9", G3, G5, 7, 0), 72);
let P7Eb = cycle(R7, chordNotes("Ebmaj7", Eb3, Eb5, 7, 0), 72);
let P7A = cycle(R7, chordNotes("A7b9", A3, A5, 7, 0), 72);
let Piano7x8 = sequence(repeat(P7Bb, 2), repeat(P7Gm, 2),
                        repeat(P7Eb, 2), repeat(P7A, 2));

let Bass7Bb = cycle(R7Bass, chordNotes("Bbmaj9", Bb1, Bb2, 2, 0), 104);
let Bass7Gm = cycle(R7Bass, chordNotes("Gm9", G1, G2, 2, 0), 104);
let Bass7Eb = cycle(R7Bass, chordNotes("Ebmaj7", Eb1, Eb2, 2, 0), 104);
let Bass7A = cycle(R7Bass, chordNotes("A7b9", A1, A2, 2, 0), 104);
let Bass7x8 = sequence(repeat(Bass7Bb, 2), repeat(Bass7Gm, 2),
                       repeat(Bass7Eb, 2), repeat(Bass7A, 2));

// --- harmony: E minor final lift ------------------------------------------
let LiftEm = cycle(RWhole, chordNotes("Em9", E3, E5, 5, 0), 52);
let LiftC = cycle(RWhole, chordNotes("Cmaj9", C3, C5, 5, 0), 52);
let LiftG = cycle(RWhole, chordNotes("Gmaj9", G2, G4, 5, 1), 52);
let LiftD = cycle(RWhole, chordNotes("D/F#", F#2, F#4, 5, 0), 52);
let LiftPad4 = sequence(LiftEm, LiftC, LiftG, LiftD);
let LiftPad8 = repeat(LiftPad4, 2);
let LiftPad12 = sequence(LiftPad8, LiftPad4);

let LiftChoir4 = sequence(
    cycle(RWhole, chordNotes("Em9", E3, E5, 5, 1), 44),
    cycle(RWhole, chordNotes("Cmaj9", C3, C5, 5, 1), 44),
    cycle(RWhole, chordNotes("Gmaj9", G2, G4, 5, 0), 44),
    cycle(RWhole, chordNotes("D/F#", F#2, F#4, 5, 0), 44));
let LiftChoir12 = sequence(repeat(LiftChoir4, 2), LiftChoir4);

let LiftStr4 = sequence(
    cycle(RWhole, chordNotes("Em9", E2, E4, 4, 0), 42),
    cycle(RWhole, chordNotes("Cmaj9", C2, C4, 4, 0), 42),
    cycle(RWhole, chordNotes("Gmaj9", G1, G3, 4, 0), 42),
    cycle(RWhole, chordNotes("D/F#", F#2, F#4, 4, 0), 42));
let LiftStr12 = sequence(repeat(LiftStr4, 2), LiftStr4);

let LiftArp4 = sequence(
    cycle(R16, chordNotes("Em9", E3, E5, 6, 0), 76),
    cycle(R16, chordNotes("Cmaj9", C3, C5, 6, 1), 76),
    cycle(R16, chordNotes("Gmaj9", G2, G4, 6, 0), 76),
    cycle(R16, chordNotes("D/F#", F#2, F#4, 6, 1), 76));
let LiftArp12 = sequence(repeat(LiftArp4, 2), LiftArp4);

let LiftStab4 = sequence(
    cycle(RStab, chordNotes("Em9", E3, E5, 4, 0), 80),
    cycle(RStab, chordNotes("Cmaj9", C3, C5, 4, 1), 80),
    cycle(RStab, chordNotes("Gmaj9", G2, G4, 4, 0), 80),
    cycle(RStab, chordNotes("D/F#", F#2, F#4, 4, 1), 80));
let LiftStab12 = sequence(repeat(LiftStab4, 2), LiftStab4);

let LiftBass4 = sequence(
    cycle(R8, chordNotes("Em9", E1, E2, 3, 0), 108),
    cycle(R8, chordNotes("Cmaj9", C2, C3, 3, 0), 108),
    cycle(R8, chordNotes("Gmaj9", G1, G2, 3, 0), 108),
    cycle(R8, chordNotes("D/F#", D2, D3, 3, 0), 108));
let LiftBass12 = sequence(repeat(LiftBass4, 2), LiftBass4);

let LiftDropBass4 = sequence(
    cycle(R8, [E1, E1, B1, E1, G2, E1, B1, D2], 112),
    cycle(R8, [C2, C2, G2, C2, E2, C2, G2, B2], 112),
    cycle(R8, [G1, G1, D2, G1, B2, G1, D2, F#2], 112),
    cycle(R8, [D2, D2, A2, D2, F#2, D2, A2, C#3], 112));
let LiftDropBass12 = sequence(repeat(LiftDropBass4, 2), LiftDropBass4);

// --- themes ----------------------------------------------------------------
let ThemeA = notes span 4 bars {
  D5 @ 0 for 1/8 vel 96,
  E5 @ 1/8 for 1/8 vel 90,
  F5 @ 1/4 for 1/4 vel 98,
  E5 @ 1/2 for 1/4 vel 92,
  D5 @ 3/4 for 1/4 vel 88,
  A4 @ 1 for 1/8 vel 90,
  Bb4 @ 9/8 for 1/8 vel 92,
  C5 @ 5/4 for 1/4 vel 96,
  D5 @ 3/2 for 1/2 vel 100,
  F5 @ 2 for 1/8 vel 102,
  E5 @ 17/8 for 1/8 vel 96,
  D5 @ 9/4 for 1/4 vel 98,
  C5 @ 5/2 for 1/4 vel 92,
  A4 @ 11/4 for 1/4 vel 90,
  Bb4 @ 3 for 1/2 vel 88,
  A4 @ 7/2 for 1/2 vel 84
};
let ThemeA2 = diatonicTranspose(ThemeA, 2);
let ThemeAOct = transpose(ThemeA, 12 st);

let ThemeB = notes span 4 bars {
  D6 @ 0 for 1/4 vel 112,
  C6 @ 1/4 for 1/8 vel 106,
  A5 @ 3/8 for 1/8 vel 108,
  F5 @ 1/2 for 1/4 vel 104,
  G5 @ 3/4 for 1/4 vel 106,
  A5 @ 1 for 1/8 vel 102,
  Bb5 @ 9/8 for 1/8 vel 104,
  D6 @ 5/4 for 1/4 vel 110,
  C6 @ 3/2 for 1/4 vel 106,
  A5 @ 7/4 for 1/4 vel 100,
  F6 @ 2 for 1/8 vel 114,
  E6 @ 17/8 for 1/8 vel 108,
  D6 @ 9/4 for 1/4 vel 112,
  C6 @ 5/2 for 1/4 vel 106,
  A5 @ 11/4 for 1/4 vel 102,
  G5 @ 3 for 1/2 vel 104,
  F5 @ 7/2 for 1/2 vel 100
};
let ThemeB2 = diatonicTranspose(ThemeB, -2);
let ThemeBOct = transpose(ThemeB, 12 st);
let FinalLead = transpose(ThemeB, 2 st);
let FinalLeadOct = transpose(FinalLead, 12 st);

let ThemeC = notes span 7/2 whole {
  D5 @ 0 for 3/8 vel 92,
  E5 @ 3/8 for 2/8 vel 88,
  F5 @ 5/8 for 2/8 vel 90,
  A5 @ 7/8 for 3/8 vel 96,
  G5 @ 10/8 for 2/8 vel 92,
  F5 @ 12/8 for 2/8 vel 90,
  E5 @ 14/8 for 3/8 vel 88,
  D5 @ 17/8 for 2/8 vel 86,
  C5 @ 19/8 for 2/8 vel 84,
  A4 @ 21/8 for 7/8 vel 88
};
let ThemeC2 = notes span 7/2 whole {
  F5 @ 0 for 2/8 vel 90,
  A5 @ 2/8 for 2/8 vel 94,
  D6 @ 4/8 for 3/8 vel 98,
  C6 @ 7/8 for 2/8 vel 94,
  A5 @ 9/8 for 2/8 vel 92,
  F5 @ 11/8 for 3/8 vel 90,
  E5 @ 14/8 for 2/8 vel 88,
  D5 @ 16/8 for 2/8 vel 86,
  C5 @ 18/8 for 3/8 vel 88,
  A4 @ 21/8 for 7/8 vel 82
};

let Counter4 = notes span 4 bars {
  F4 @ 0 for 1/2 vel 64,
  E4 @ 1/2 for 1/2 vel 62,
  D4 @ 1 for 1/2 vel 62,
  A3 @ 3/2 for 1/2 vel 60,
  Bb3 @ 2 for 1/2 vel 62,
  A3 @ 5/2 for 1/2 vel 60,
  G3 @ 3 for 1/2 vel 62,
  F3 @ 7/2 for 1/2 vel 60
};
let Counter12 = repeat(Counter4, 3);
let Counter20 = repeat(Counter4, 5);
let Counter24 = repeat(Counter4, 6);
let LiftCounter12 = transpose(Counter12, 2 st);
let LiftFinalCounter = transpose(Counter12, 2 st);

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
let Kick11 = sequence(repeat(Kick4, 2), KickA, KickB, KickFill);
let Kick12 = repeat(Kick4, 3);
let Kick20 = repeat(Kick4, 5);
let Kick24 = repeat(Kick4, 6);
let HalfKick12 = repeat(KickC, 12);

let Click4 = transpose(Kick4, 24 st);
let Click12 = repeat(Click4, 3);
let Click20 = repeat(Click4, 5);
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
let Snare11 = sequence(repeat(Snare4, 2), SnareA, SnareB, SnareFill);
let Snare12 = repeat(Snare4, 3);
let Snare20 = repeat(Snare4, 5);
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
let Hat11 = sequence(repeat(Hat4, 2), HatA, HatB, HatA);
let Hat12 = repeat(Hat4, 3);
let Hat20 = repeat(Hat4, 5);
let Hat24 = repeat(Hat4, 6);

let OpenA = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 44,
  D6 @ 3/8 for 1/16 vel 42,
  D6 @ 5/8 for 1/16 vel 46,
  D6 @ 7/8 for 1/16 vel 42
};
let Open4 = repeat(OpenA, 4);
let Open8 = repeat(Open4, 2);
let Open11 = sequence(repeat(Open4, 2), OpenA, OpenA, OpenA);
let Open12 = repeat(Open4, 3);
let Open20 = repeat(Open4, 5);
let Open24 = repeat(Open4, 6);

let ClapA = notes span 1 bars {
  D3 @ 1/4 for 1/16 vel 90,
  D3 @ 3/4 for 1/16 vel 86
};
let Clap4 = repeat(ClapA, 4);
let Clap11 = sequence(repeat(Clap4, 2), ClapA, ClapA, ClapA);
let Clap12 = repeat(Clap4, 3);
let Clap20 = repeat(Clap4, 5);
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
let Ride12 = repeat(RideA, 12);
let Ride16 = repeat(RideA, 16);
let Ride20 = repeat(RideA, 20);

let Crash4 = notes span 4 bars { C6 @ 0 for 1/2 vel 68 };
let Crash8 = repeat(Crash4, 2);
let Crash12 = repeat(Crash4, 3);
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
let Tom8 = repeat(TomFill, 8);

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
let Drone12 = notes span 12 bars {
  D1 @ 0 for 12 bars vel 44,
  A1 @ 0 for 12 bars vel 38
};
let Drone7 = notes span 7 whole {
  Bb1 @ 0 for 7 whole vel 42,
  F2 @ 0 for 7 whole vel 34
};
let OutroPad4 = sequence(PadDm, PadBb, PadF, PadDm);
let OutroPad8 = repeat(OutroPad4, 2);
let OutroChoir4 = sequence(ChoirDm, ChoirBb, ChoirF, ChoirDm);
let OutroChoir8 = repeat(OutroChoir4, 2);
let OutroBass4 = sequence(BassDm, BassBb, BassF, BassDm);
let OutroBass8 = repeat(OutroBass4, 2);
let FinalLead12 = repeat(FinalLead, 3);
let FinalLeadOct12 = repeat(FinalLeadOct, 3);
let FinalHalo = transpose(ThemeAOct, 2 st);
let OutroPiano = sequence(ThemeA, ThemeA2);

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
  asset = VitalPrismInst;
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

// --- sections --------------------------------------------------------------
section Intro(12 bars) {
  clip Pad "Intro Pad" { play Pad12; }
  clip Veil "Intro Veil" { play Pad12; }
  clip Nocturne "Intro Drone" { play Drone12; }
  clip Felt "Intro Felt A" at 4 bars { play ThemeA; }
  clip Felt "Intro Felt B" at 8 bars { play ThemeA; }
  clip Piano "Intro Piano" at 4 bars { play Arp8; }
  clip Halo "Intro Halo" at 8 bars { play ThemeAOct; }
  clip Glass "Intro Glass" at 8 bars { play ThemeA; }
  clip Kick "Intro Kick" at 8 bars { play Kick4; }
  clip Hats "Intro Hats" at 8 bars { play Hat4; }
  clip Riser "Intro Riser" at 10 bars { play Riser2; }
  clip Impact "Intro Impact" at 11 bars { play Impact1; }
}

section VerseA(12 bars) {
  clip Pad "VerseA Pad" { play Pad12; }
  clip Choir "VerseA Choir" { play Choir12; }
  clip Strings "VerseA Strings" { play Str12; }
  clip Piano "VerseA 3/8" { play Piano3x12; }
  clip Felt "VerseA Stabs" { play Stab12; }
  clip Arp "VerseA Arp" { play Arp12; }
  clip Violin "VerseA Violin A" at 4 bars { play ThemeA; }
  clip Violin "VerseA Violin B" at 8 bars { play ThemeA2; }
  clip Cello "VerseA Cello" { play Counter12; }
  clip Sub "VerseA Bass" { play Bass12; }
  clip Kick "VerseA Kick" { play Kick12; }
  clip Snare "VerseA Snare" { play Snare12; }
  clip Hats "VerseA Hats" { play Hat12; }
  clip Open "VerseA Open" at 8 bars { play Open4; }
  clip Halo "VerseA Halo" { play ThemeAOct; }
}

section VerseB(12 bars) {
  clip Pad "VerseB Pad" { play Pad12; }
  clip Choir "VerseB Choir" { play Choir12; }
  clip Strings "VerseB Strings" { play Str12; }
  clip Piano "VerseB Arp" { play Arp12; }
  clip Felt "VerseB Stabs" { play Stab12; }
  clip Lead "VerseB Lead" { play repeat(ThemeA, 3); }
  clip Cello "VerseB Cello" { play Counter12; }
  clip Sub "VerseB Bass" { play Bass12; }
  clip Kick "VerseB Kick" { play Kick12; }
  clip Snare "VerseB Snare" { play Snare12; }
  clip Hats "VerseB Hats" { play Hat12; }
  clip Open "VerseB Open" { play Open12; }
  clip Clap "VerseB Clap" { play Clap12; }
  clip Toms "VerseB Toms" at 8 bars { play Tom4; }
  clip Crash "VerseB Crash" { play Crash8; }
  clip Riser "VerseB Riser" at 10 bars { play Riser2; }
  clip Halo "VerseB Halo" at 4 bars { play ThemeB; }
}

section Lift(12 bars) {
  clip Pad "Lift Pad" { play Pad12; }
  clip Choir "Lift Choir" { play Choir12; }
  clip Strings "Lift Strings" { play Str12; }
  clip Arp "Lift Arp" { play Arp12; }
  clip Felt "Lift Stabs" { play Stab12; }
  clip Lead "Lift Lead" at 8 bars { play ThemeB; }
  clip Kick "Lift Kick" { play Kick11; }
  clip Snare "Lift Snare" { play Snare11; }
  clip Snare "Lift Roll" at 8 bars { play Roll4; }
  clip Hats "Lift Hats" { play Hat11; }
  clip Open "Lift Open" { play Open11; }
  clip Clap "Lift Clap" { play Clap11; }
  clip Toms "Lift Toms" at 8 bars { play Tom4; }
  clip Crash "Lift Crash" { play Crash8; }
  clip Riser "Lift Riser" at 4 bars { play Riser8; }
  clip Impact "Lift Impact" at 11 bars { play Impact1; }
  clip Halo "Lift Halo" at 4 bars { play ThemeB; }
}

section Drop(24 bars) {
  clip Impact "Drop Impact" { play Impact1; }
  clip Crash "Drop Crash A" { play Crash12; }
  clip Crash "Drop Crash B" at 12 bars { play Crash12; }
  clip Pad "Drop Pad" { play Pad24; }
  clip Choir "Drop Choir" { play Choir24; }
  clip Strings "Drop Strings" { play Str24; }
  clip Piano "Drop Arp" { play Arp24; }
  clip Felt "Drop Stabs" { play Stab24; }
  clip Lead "Drop Lead" { play repeat(ThemeB, 6); }
  clip Lead2 "Drop Prism" at 12 bars { play repeat(ThemeB, 3); }
  clip LeadOct "Drop Octave" at 16 bars { play transpose(repeat(ThemeB, 2), 12 st); }
  clip Halo "Drop Halo" at 4 bars { play repeat(ThemeB2, 2); }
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

section Bridge(12 bars) {
  clip Pad "Bridge Pad" { play Pad12; }
  clip Veil "Bridge Veil" { play Pad12; }
  clip Choir "Bridge Choir" { play Choir12; }
  clip Strings "Bridge Strings" { play Str12; }
  clip Piano "Bridge Piano A" { play ThemeA; }
  clip Piano "Bridge Piano B" at 4 bars { play ThemeA2; }
  clip Piano "Bridge Piano C" at 8 bars { play ThemeA; }
  clip Violin "Bridge Violin" at 8 bars { play ThemeA; }
  clip Cello "Bridge Cello" { play Counter12; }
  clip Sub "Bridge Bass" { play Bass12; }
  clip Kick "Bridge Kick" { play HalfKick12; }
  clip Snare "Bridge Snare" { play Snare12; }
  clip Hats "Bridge Hats" { play Hat12; }
  clip Open "Bridge Open" { play Open8; }
  clip Halo "Bridge Halo" at 4 bars { play ThemeAOct; }
  clip Lead "Bridge Lead" at 8 bars { play ThemeB; }
  clip Glass "Bridge Glass" { play ThemeA; }
  clip Crash "Bridge Crash" { play Crash8; }
  clip Riser "Bridge Riser" at 8 bars { play Riser4; }
}

section Build(12 bars) {
  clip Pad "Build Pad" { play Pad12; }
  clip Veil "Build Veil" { play Pad12; }
  clip Choir "Build Choir" { play Choir12; }
  clip Strings "Build Strings" { play Str12; }
  clip Arp "Build Arp" { play Arp12; }
  clip Sub "Build Bass" { play Bass12; }
  clip Nocturne "Build Drone" { play Drone12; }
  clip Kick "Build Kick" { play Kick11; }
  clip Snare "Build Snare" { play Snare11; }
  clip Snare "Build Roll" at 8 bars { play Roll4; }
  clip Hats "Build Hats" { play Hat11; }
  clip Open "Build Open" { play Open11; }
  clip Clap "Build Clap" { play Clap11; }
  clip Toms "Build Toms" at 8 bars { play Tom4; }
  clip Halo "Build Halo" at 4 bars { play ThemeB; }
  clip Riser "Build Riser" at 4 bars { play Riser8; }
  clip Impact "Build Impact" at 11 bars { play Impact1; }
}

section Drop2(20 bars) {
  clip Impact "Drop2 Impact A" { play Impact1; }
  clip Impact "Drop2 Impact B" at 10 bars { play Impact1; }
  clip Crash "Drop2 Crash A" { play Crash12; }
  clip Crash "Drop2 Crash B" at 10 bars { play Crash8; }
  clip Pad "Drop2 Pad" { play Pad20; }
  clip Choir "Drop2 Choir" { play Choir20; }
  clip Strings "Drop2 Strings" { play Str20; }
  clip Piano "Drop2 Arp" { play Arp20; }
  clip Felt "Drop2 Stabs" { play Stab20; }
  clip Lead "Drop2 Lead" { play repeat(ThemeB2, 5); }
  clip Lead2 "Drop2 Prism" at 8 bars { play repeat(ThemeB, 3); }
  clip LeadOct "Drop2 Octave" at 8 bars { play transpose(repeat(ThemeB, 3), 12 st); }
  clip Halo "Drop2 Halo" at 4 bars { play repeat(ThemeB2, 2); }
  clip Violin "Drop2 Violin" at 8 bars { play ThemeBOct; }
  clip Cello "Drop2 Cello" { play Counter20; }
  clip Sub "Drop2 Sub" { play DropBass20; }
  clip Reese "Drop2 Reese" { play DropBass20; }
  clip Kick "Drop2 Kick" { play Kick20; }
  clip Click "Drop2 Click" { play Click20; }
  clip Snare "Drop2 Snare" { play Snare20; }
  clip Clap "Drop2 Clap" { play Clap20; }
  clip Hats "Drop2 Hats" { play Hat20; }
  clip Open "Drop2 Open" { play Open20; }
  clip Ride "Drop2 Ride" at 4 bars { play Ride16; }
  clip Toms "Drop2 Toms" at 16 bars { play Tom4; }
  clip Riser "Drop2 Riser" at 16 bars { play Riser4; }
  clip Glass "Drop2 Glass" at 8 bars { play ThemeA; }
}

section Final(12 bars) {
  clip Impact "Final Impact" { play Impact1; }
  clip Crash "Final Crash" { play Crash12; }
  clip Pad "Final Pad" { play LiftPad12; }
  clip Choir "Final Choir" { play LiftChoir12; }
  clip Strings "Final Strings" { play LiftStr12; }
  clip Arp "Final Arp" { play LiftArp12; }
  clip Felt "Final Stabs" { play LiftStab12; }
  clip Lead "Final Lead" { play FinalLead12; }
  clip Lead2 "Final Prism" at 8 bars { play transpose(ThemeB, 12 st); }
  clip LeadOct "Final Octave" { play FinalLeadOct12; }
  clip Halo "Final Halo" at 4 bars { play FinalHalo; }
  clip Violin "Final Violin" at 8 bars { play FinalHalo; }
  clip Cello "Final Cello" { play LiftCounter12; }
  clip Sub "Final Sub" { play LiftBass12; }
  clip Reese "Final Reese" { play LiftDropBass12; }
  clip Kick "Final Kick" { play Kick12; }
  clip Click "Final Click" { play Click12; }
  clip Snare "Final Snare" { play Snare12; }
  clip Clap "Final Clap" { play Clap12; }
  clip Hats "Final Hats" { play Hat12; }
  clip Open "Final Open" { play Open12; }
  clip Ride "Final Ride" { play Ride12; }
  clip Glass "Final Glass" { play ThemeA; }
}

section Outro(8 bars) {
  clip Pad "Outro Pad" { play OutroPad8; }
  clip Choir "Outro Choir" { play OutroChoir8; }
  clip Piano "Outro Piano" { play OutroPiano; }
  clip Felt "Outro Felt" { play Stab8; }
  clip Violin "Outro Violin A" { play ThemeA; }
  clip Violin "Outro Violin B" at 4 bars { play ThemeA2; }
  clip Halo "Outro Halo" { play ThemeAOct; }
  clip Glass "Outro Glass" at 4 bars { play ThemeA; }
  clip Sub "Outro Bass" { play OutroBass8; }
  clip Kick "Outro Kick" { play Kick4; }
  clip Hats "Outro Hats" { play Hat4; }
}

arrangement {
  play Intro;
  play VerseA;
  play VerseB;
  play Lift;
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
  12: 0.7 linear,
  24: 0.8 linear,
  36: 0.9 linear,
  48: 1.0 linear,
  60: 0.94 linear,
  72: 0.78 linear,
  79: 0.62 linear,
  91: 0.8 linear,
  103: 1.0 linear,
  123: 1.0 linear,
  135: 0.95 linear,
  143: 0.0 smoothstep
};
curve LeadSweep on musical for 143 whole = keyframes {
  0: 800 linear,
  24: 1800 smoothstep,
  36: 4200 smoothstep,
  48: 14000 smoothstep,
  60: 8000 linear,
  72: 3200 smoothstep,
  79: 1200 smoothstep,
  91: 2800 smoothstep,
  103: 16000 smoothstep,
  123: 10000 linear,
  135: 3200 smoothstep,
  143: 800 smoothstep
};
curve CrushArc on musical for 143 whole = keyframes {
  0: 0.04 linear,
  36: 0.08 linear,
  48: 0.34 linear,
  72: 0.12 linear,
  79: 0.05 linear,
  103: 0.4 linear,
  123: 0.28 linear,
  135: 0.1 linear,
  143: 0.03 linear
};
curve PadPhaserArc on musical for 143 whole = keyframes {
  0: 0.12 linear,
  36: 0.28 linear,
  48: 0.44 linear,
  72: 0.2 linear,
  79: 0.15 linear,
  103: 0.46 linear,
  123: 0.34 linear,
  135: 0.18 linear,
  143: 0.1 linear
};
curve RiserSweep on musical for 143 whole = keyframes {
  0: 400 linear,
  10: 400 linear,
  12: 9000 smoothstep,
  16: 400 smoothstep,
  34: 400 linear,
  36: 12000 smoothstep,
  44: 400 smoothstep,
  48: 14000 smoothstep,
  68: 400 smoothstep,
  72: 11000 smoothstep,
  151/2: 400 smoothstep,
  79: 12000 smoothstep,
  99: 400 smoothstep,
  103: 15000 smoothstep,
  139: 400 smoothstep,
  143: 400 linear
};

automation master.volume = MasterArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Lead2.LeadFilter.frequency = LeadSweep;
automation Arp.ArpCrush.mix = CrushArc;
automation Pad.PadPhaser.mix = PadPhaserArc;
automation Riser.RiserFilter.frequency = RiserSweep;

export wav("prismatica.wav");
