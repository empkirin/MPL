// "Aetherglass" — a five-minute artcore piece for MPL.
//
// 184 BPM, F# minor, 216 bars of 4/4 plus a 16-bar 7/8 break.
// 920 quarter-note beats = exactly 300 seconds before the render tail.
//
// The thematic material is original. It follows the Feryquitous/artcore
// vocabulary documented in .dsh/skills/feryquitous-artcore: tense minor-key
// melody, staccato piano ostinati, string/choir layers, a hard short kick,
// drum-and-bass inflected breaks, and a real 7/8 metric rupture.

import "std/harmony.mpl";

project Aetherglass {
  tempo = 184 bpm;
  meter = 4/4;
  key = F# minor;
}

// --- instruments -----------------------------------------------------------
asset VitalPadInst = instrument("VitalAurora");
asset VitalLeadInst = instrument("VitalSeraph");
asset VitalArpInst = instrument("VitalCrystal");
asset VitalBassInst = instrument("VitalRift");
asset VitalChoirInst = instrument("VitalChoir");
asset VitalDarkInst = instrument("VitalNocturne");
asset VitalBellInst = instrument("VitalHalo");

asset ConcertPianoInst = instrument("ConcertPiano");
asset FeltPianoInst = instrument("FeltPiano");
asset StringInst = instrument("StringEnsemble");
asset CelloInst = instrument("Cello");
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

// --- processors ------------------------------------------------------------
processor PianoHp = biquad {
  mode = highpass;
  frequency = 75 Hz;
  q = 0.7;
};
processor PianoEq = biquad {
  mode = peaking;
  frequency = 3200 Hz;
  q = 0.8;
  gain = 2.5 dB;
};
processor PianoChorus = chorus {
  rate = 0.31 Hz;
  depth = 0.32;
  mix = 0.18;
};
processor StringHp = biquad {
  mode = highpass;
  frequency = 170 Hz;
  q = 0.65;
};
processor StringChorus = chorus {
  rate = 0.19 Hz;
  depth = 0.42;
  mix = 0.26;
};
processor StringWidth = stereowidth {
  width = 1.3;
  mono = 0.12;
};
processor StringDuck = compressor {
  threshold = -20 dB;
  ratio = 2.2;
  attack = 18 ms;
  release = 180 ms;
  makeup = 1.5 dB;
};
processor PadPhaser = phaser {
  rate = 0.14 Hz;
  depth = 0.78;
  feedback = 0.4;
  mix = 0.32;
};
processor PadWidth = stereowidth {
  width = 1.4;
  mono = 0.18;
};
processor PadDuck = compressor {
  threshold = -22 dB;
  ratio = 2.6;
  attack = 12 ms;
  release = 160 ms;
  makeup = 2 dB;
};
processor ArpFlanger = flanger {
  rate = 0.2 Hz;
  depth = 0.68;
  feedback = 0.4;
  mix = 0.28;
};
processor ArpCrush = bitcrusher {
  bits = 11;
  downsample = 2;
  mix = 0.12;
};
processor LeadDrive = drive {
  drive = 7 dB;
  tone = 0.62;
  mix = 0.65;
};
processor LeadFilter = biquad {
  mode = lowpass;
  frequency = 8000 Hz;
  q = 0.75;
};
processor LeadWidth = stereowidth {
  width = 1.18;
  mono = 0.08;
};
processor BassDrive = drive {
  drive = 5 dB;
  tone = 0.38;
  mix = 0.55;
};
processor BassComp = compressor {
  threshold = -20 dB;
  ratio = 4;
  attack = 9 ms;
  release = 110 ms;
  makeup = 2.5 dB;
};
processor KickEq = biquad {
  mode = lowshelf;
  frequency = 68 Hz;
  q = 0.7;
  gain = 4.5 dB;
};
processor KickComp = compressor {
  threshold = -16 dB;
  ratio = 4.5;
  attack = 2 ms;
  release = 70 ms;
  makeup = 3 dB;
};
processor SnareHp = biquad {
  mode = highpass;
  frequency = 700 Hz;
  q = 0.75;
};
processor HatHp = biquad {
  mode = highpass;
  frequency = 5200 Hz;
  q = 0.7;
};
processor RideHp = biquad {
  mode = highpass;
  frequency = 3500 Hz;
  q = 0.6;
};
processor RiserFilter = biquad {
  mode = highpass;
  frequency = 300 Hz;
  q = 0.7;
};
processor DrumRoom = reverb {
  room = 0.58;
  damping = 0.42;
  mix = 0.5;
};
processor Hall = reverb {
  room = 0.86;
  damping = 0.3;
  mix = 0.72;
};
processor Plate = reverb {
  room = 0.55;
  damping = 0.48;
  mix = 0.58;
};
processor Echo = pingpong {
  time = 375 ms;
  feedback = 0.4;
  mix = 0.3;
};
processor MasterComp = compressor {
  threshold = -20 dB;
  ratio = 3.2;
  attack = 18 ms;
  release = 220 ms;
  makeup = 10.5 dB;
};
processor MasterWidth = stereowidth {
  width = 1.12;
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
  gain = -11 dB;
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
let R7 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8
};
let R7Long = rhythm { hit 7/8 };
let R7Bass = rhythm { hit 3/8, rest 1/8, hit 3/8 };

// --- harmony: 4/4 ----------------------------------------------------------
let PadFsm = cycle(RWhole, chordNotes("F#m9", F#3, F#5, 5, 0), 48);
let PadD = cycle(RWhole, chordNotes("Dmaj9", D3, D5, 5, 1), 48);
let PadA = cycle(RWhole, chordNotes("A6", A3, A5, 5, 1), 48);
let PadE = cycle(RWhole, chordNotes("E/G#", G#3, G#5, 5, 0), 48);
let PadBm = cycle(RWhole, chordNotes("Bm9", B3, B5, 5, 0), 48);
let PadCs = cycle(RWhole, chordNotes("C#7b9", C#3, C#5, 5, 0), 48);
let PadDmaj7 = cycle(RWhole, chordNotes("Dmaj7", D3, D5, 5, 0), 48);
let PadE6 = cycle(RWhole, chordNotes("E6", E3, E5, 5, 0), 48);
let Prog8 = sequence(PadFsm, PadD, PadA, PadE, PadBm, PadCs, PadDmaj7, PadE6);
let Prog4 = sequence(PadFsm, PadD, PadA, PadE);
let Prog16 = repeat(Prog8, 2);
let Prog20 = sequence(Prog16, Prog4);
let Prog28 = sequence(repeat(Prog8, 3), Prog4);
let Prog32 = repeat(Prog8, 4);

let ChoirFsm = cycle(RWhole, chordNotes("F#m9", F#3, F#5, 5, 1), 40);
let ChoirD = cycle(RWhole, chordNotes("Dmaj9", D3, D5, 5, 0), 40);
let ChoirA = cycle(RWhole, chordNotes("A6", A3, A5, 5, 1), 40);
let ChoirE = cycle(RWhole, chordNotes("E/G#", G#3, G#5, 5, 0), 40);
let ChoirBm = cycle(RWhole, chordNotes("Bm9", B3, B5, 5, 1), 40);
let ChoirCs = cycle(RWhole, chordNotes("C#7b9", C#3, C#5, 5, 0), 40);
let ChoirDmaj7 = cycle(RWhole, chordNotes("Dmaj7", D3, D5, 5, 0), 40);
let ChoirE6 = cycle(RWhole, chordNotes("E6", E3, E5, 5, 1), 40);
let Choir8 = sequence(ChoirFsm, ChoirD, ChoirA, ChoirE, ChoirBm, ChoirCs,
                      ChoirDmaj7, ChoirE6);
let Choir16 = repeat(Choir8, 2);
let Choir20 = sequence(Choir16, sequence(ChoirFsm, ChoirD, ChoirA, ChoirE));
let Choir28 = sequence(repeat(Choir8, 3), sequence(ChoirFsm, ChoirD, ChoirA, ChoirE));
let Choir32 = repeat(Choir8, 4);

let StrFsm = cycle(RWhole, chordNotes("F#m9", F#2, F#4, 4, 0), 38);
let StrD = cycle(RWhole, chordNotes("Dmaj9", D2, D4, 4, 0), 38);
let StrA = cycle(RWhole, chordNotes("A6", A2, A4, 4, 0), 38);
let StrE = cycle(RWhole, chordNotes("E/G#", G#2, G#4, 4, 0), 38);
let StrBm = cycle(RWhole, chordNotes("Bm9", B2, B4, 4, 0), 38);
let StrCs = cycle(RWhole, chordNotes("C#7b9", C#2, C#4, 4, 0), 38);
let StrDmaj7 = cycle(RWhole, chordNotes("Dmaj7", D2, D4, 4, 0), 38);
let StrE6 = cycle(RWhole, chordNotes("E6", E2, E4, 4, 0), 38);
let Str8 = sequence(StrFsm, StrD, StrA, StrE, StrBm, StrCs, StrDmaj7, StrE6);
let Str16 = repeat(Str8, 2);
let Str20 = sequence(Str16, sequence(StrFsm, StrD, StrA, StrE));
let Str28 = sequence(repeat(Str8, 3), sequence(StrFsm, StrD, StrA, StrE));
let Str32 = repeat(Str8, 4);

let ArpFsm = cycle(R16, chordNotes("F#m9", F#3, F#5, 6, 0), 72);
let ArpD = cycle(R16, chordNotes("Dmaj9", D3, D5, 6, 1), 72);
let ArpA = cycle(R16, chordNotes("A6", A3, A5, 6, 1), 72);
let ArpE = cycle(R16, chordNotes("E/G#", G#3, G#5, 6, 0), 72);
let ArpBm = cycle(R16, chordNotes("Bm9", B3, B5, 6, 0), 72);
let ArpCs = cycle(R16, chordNotes("C#7b9", C#3, C#5, 6, 0), 72);
let ArpDmaj7 = cycle(R16, chordNotes("Dmaj7", D3, D5, 6, 0), 72);
let ArpE6 = cycle(R16, chordNotes("E6", E3, E5, 6, 1), 72);
let Arp8 = sequence(ArpFsm, ArpD, ArpA, ArpE, ArpBm, ArpCs, ArpDmaj7, ArpE6);
let Arp4 = sequence(ArpFsm, ArpD, ArpA, ArpE);
let Arp16 = repeat(Arp8, 2);
let Arp20 = sequence(Arp16, Arp4);
let Arp28 = sequence(repeat(Arp8, 3), Arp4);
let Arp32 = repeat(Arp8, 4);

let StabFsm = cycle(RStab, chordNotes("F#m9", F#3, F#5, 4, 0), 76);
let StabD = cycle(RStab, chordNotes("Dmaj9", D3, D5, 4, 1), 76);
let StabA = cycle(RStab, chordNotes("A6", A3, A5, 4, 1), 76);
let StabE = cycle(RStab, chordNotes("E/G#", G#3, G#5, 4, 0), 76);
let StabBm = cycle(RStab, chordNotes("Bm9", B3, B5, 4, 0), 76);
let StabCs = cycle(RStab, chordNotes("C#7b9", C#3, C#5, 4, 0), 76);
let StabDmaj7 = cycle(RStab, chordNotes("Dmaj7", D3, D5, 4, 0), 76);
let StabE6 = cycle(RStab, chordNotes("E6", E3, E5, 4, 1), 76);
let Stab8 = sequence(StabFsm, StabD, StabA, StabE, StabBm, StabCs, StabDmaj7, StabE6);
let Stab16 = repeat(Stab8, 2);
let Stab20 = sequence(Stab16, sequence(StabFsm, StabD, StabA, StabE));
let Stab28 = sequence(repeat(Stab8, 3), sequence(StabFsm, StabD, StabA, StabE));
let Stab32 = repeat(Stab8, 4);

// --- bass: 4/4 -------------------------------------------------------------
let BassFsm = cycle(R8, chordNotes("F#m9", F#1, F#2, 3, 0), 104);
let BassD = cycle(R8, chordNotes("Dmaj9", D2, D3, 3, 0), 104);
let BassA = cycle(R8, chordNotes("A6", A1, A2, 3, 0), 104);
let BassE = cycle(R8, chordNotes("E/G#", E2, E3, 3, 0), 104);
let BassBm = cycle(R8, chordNotes("Bm9", B1, B2, 3, 0), 104);
let BassCs = cycle(R8, chordNotes("C#7b9", C#2, C#3, 3, 0), 104);
let BassDmaj7 = cycle(R8, chordNotes("Dmaj7", D2, D3, 3, 0), 104);
let BassE6 = cycle(R8, chordNotes("E6", E1, E2, 3, 0), 104);
let Bass8 = sequence(BassFsm, BassD, BassA, BassE, BassBm, BassCs, BassDmaj7, BassE6);
let Bass4 = sequence(BassFsm, BassD, BassA, BassE);
let Bass16 = repeat(Bass8, 2);
let Bass20 = sequence(Bass16, Bass4);
let Bass28 = sequence(repeat(Bass8, 3), Bass4);
let Bass32 = repeat(Bass8, 4);

let DropBassFsm = cycle(R8, [F#1, F#1, C#2, F#1, A1, F#1, C#2, E2], 110);
let DropBassD = cycle(R8, [D2, D2, A2, D2, F#2, D2, A2, C#3], 110);
let DropBassA = cycle(R8, [A1, A1, E2, A1, C#2, A1, E2, G#2], 110);
let DropBassE = cycle(R8, [E2, E2, B1, E2, G#2, E2, B1, D2], 110);
let DropBassBm = cycle(R8, [B1, B1, F#2, B1, D2, B1, F#2, A2], 110);
let DropBassCs = cycle(R8, [C#2, C#2, G#2, C#2, E#2, C#2, G#2, B2], 110);
let DropBassDmaj7 = cycle(R8, [D2, D2, A2, D2, F#2, D2, A2, E2], 110);
let DropBassE6 = cycle(R8, [E1, E1, B1, E1, G#2, E1, B1, C#3], 110);
let DropBass8 = sequence(DropBassFsm, DropBassD, DropBassA, DropBassE,
                         DropBassBm, DropBassCs, DropBassDmaj7, DropBassE6);
let DropBass16 = repeat(DropBass8, 2);
let DropBass28 = sequence(repeat(DropBass8, 3), sequence(DropBassFsm, DropBassD,
                                                        DropBassA, DropBassE));
let DropBass32 = repeat(DropBass8, 4);

// --- harmony: 7/8 break ----------------------------------------------------
let Pad7D = cycle(R7Long, chordNotes("Dmaj9", D3, D5, 5, 0), 48);
let Pad7Bm = cycle(R7Long, chordNotes("Bm9", B3, B5, 5, 0), 48);
let Pad7Gs = cycle(R7Long, chordNotes("G#m7b5", G#3, G#5, 5, 0), 48);
let Pad7Cs = cycle(R7Long, chordNotes("C#7b9", C#3, C#5, 5, 0), 48);
let Pad7x16 = sequence(repeat(Pad7D, 4), repeat(Pad7Bm, 4),
                       repeat(Pad7Gs, 4), repeat(Pad7Cs, 4));

let Choir7D = cycle(R7Long, chordNotes("Dmaj9", D4, D5, 4, 1), 42);
let Choir7Bm = cycle(R7Long, chordNotes("Bm9", B3, B5, 4, 0), 42);
let Choir7Gs = cycle(R7Long, chordNotes("G#m7b5", G#3, G#5, 4, 0), 42);
let Choir7Cs = cycle(R7Long, chordNotes("C#7b9", C#3, C#5, 4, 0), 42);
let Choir7x16 = sequence(repeat(Choir7D, 4), repeat(Choir7Bm, 4),
                         repeat(Choir7Gs, 4), repeat(Choir7Cs, 4));

let P7D = cycle(R7, chordNotes("Dmaj9", D4, D6, 7, 0), 70);
let P7Bm = cycle(R7, chordNotes("Bm9", B4, B6, 7, 0), 70);
let P7Gs = cycle(R7, chordNotes("G#m7b5", G#4, G#5, 7, 0), 68);
let P7Cs = cycle(R7, chordNotes("C#7b9", C#4, C#6, 7, 0), 72);
let Piano7x16 = sequence(repeat(P7D, 4), repeat(P7Bm, 4),
                         repeat(P7Gs, 4), repeat(P7Cs, 4));

let Bass7D = cycle(R7Bass, chordNotes("Dmaj9", D2, D3, 2, 0), 100);
let Bass7Bm = cycle(R7Bass, chordNotes("Bm9", B2, B3, 2, 0), 100);
let Bass7Gs = cycle(R7Bass, chordNotes("G#m7b5", G#2, G#3, 2, 0), 100);
let Bass7Cs = cycle(R7Bass, chordNotes("C#7b9", C#2, C#3, 2, 0), 100);
let Bass7x16 = sequence(repeat(Bass7D, 4), repeat(Bass7Bm, 4),
                        repeat(Bass7Gs, 4), repeat(Bass7Cs, 4));

// --- themes ----------------------------------------------------------------
let ThemeA = notes span 4 bars {
  C#5 @ 0 for 1/8 vel 96,
  D5 @ 1/8 for 1/8 vel 90,
  C#5 @ 1/4 for 1/4 vel 98,
  A4 @ 1/2 for 1/4 vel 92,
  F#4 @ 3/4 for 1/4 vel 88,
  G#4 @ 1 for 1/8 vel 90,
  A4 @ 9/8 for 1/8 vel 92,
  B4 @ 5/4 for 1/4 vel 96,
  C#5 @ 3/2 for 1/2 vel 100,
  E5 @ 2 for 1/8 vel 102,
  D5 @ 17/8 for 1/8 vel 96,
  C#5 @ 9/4 for 1/4 vel 98,
  B4 @ 5/2 for 1/4 vel 92,
  A4 @ 11/4 for 1/4 vel 90,
  G#4 @ 3 for 1/4 vel 88,
  F#4 @ 13/4 for 1/4 vel 86,
  E4 @ 7/2 for 1/2 vel 84
};
let ThemeA2 = diatonicTranspose(ThemeA, 2);
let ThemeAOct = transpose(ThemeA, 12 st);
let ThemeASection = sequence(ThemeA, ThemeA2);

let ThemeB = notes span 4 bars {
  F#5 @ 0 for 1/4 vel 110,
  A5 @ 1/4 for 1/8 vel 104,
  B5 @ 3/8 for 1/8 vel 106,
  C#6 @ 1/2 for 1/4 vel 110,
  B5 @ 3/4 for 1/4 vel 104,
  A5 @ 1 for 1/8 vel 100,
  G#5 @ 9/8 for 1/8 vel 98,
  F#5 @ 5/4 for 1/4 vel 104,
  E5 @ 3/2 for 1/4 vel 98,
  C#5 @ 7/4 for 1/4 vel 96,
  D6 @ 2 for 1/8 vel 108,
  C#6 @ 17/8 for 1/8 vel 104,
  B5 @ 9/4 for 1/4 vel 106,
  A5 @ 5/2 for 1/4 vel 100,
  B5 @ 11/4 for 1/4 vel 102,
  C#6 @ 3 for 1/2 vel 110,
  E6 @ 7/2 for 1/4 vel 112,
  D6 @ 15/4 for 1/4 vel 106
};
let ThemeB2 = diatonicTranspose(ThemeB, -2);
let ThemeBOct = transpose(ThemeB, 12 st);
let ThemeBSection = sequence(ThemeB, ThemeB2);

let ThemeC = notes span 7/2 whole {
  F#5 @ 0 for 3/8 vel 92,
  G#5 @ 3/8 for 2/8 vel 88,
  A5 @ 5/8 for 2/8 vel 90,
  C#6 @ 7/8 for 3/8 vel 96,
  B5 @ 10/8 for 2/8 vel 92,
  A5 @ 12/8 for 2/8 vel 90,
  G#5 @ 14/8 for 3/8 vel 88,
  F#5 @ 17/8 for 2/8 vel 86,
  E5 @ 19/8 for 2/8 vel 84,
  C#5 @ 21/8 for 7/8 vel 88
};
let ThemeC2 = notes span 7/2 whole {
  A5 @ 0 for 2/8 vel 90,
  C#6 @ 2/8 for 2/8 vel 94,
  E6 @ 4/8 for 3/8 vel 98,
  D6 @ 7/8 for 2/8 vel 94,
  C#6 @ 9/8 for 2/8 vel 92,
  B5 @ 11/8 for 3/8 vel 90,
  A5 @ 14/8 for 2/8 vel 88,
  G#5 @ 16/8 for 2/8 vel 86,
  F#5 @ 18/8 for 3/8 vel 88,
  E5 @ 21/8 for 7/8 vel 82
};

let CounterA = notes span 4 bars {
  A4 @ 0 for 1/2 vel 62,
  G#4 @ 1/2 for 1/2 vel 60,
  F#4 @ 1 for 1/2 vel 60,
  E4 @ 3/2 for 1/2 vel 58,
  F#4 @ 2 for 1/2 vel 60,
  A4 @ 5/2 for 1/2 vel 62,
  B4 @ 3 for 1/2 vel 64,
  C#5 @ 7/2 for 1/2 vel 62
};
let Counter16 = repeat(CounterA, 4);
let Counter20 = repeat(CounterA, 5);
let Counter28 = repeat(CounterA, 7);
let Counter32 = repeat(CounterA, 8);

// --- drums: 4/4 ------------------------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 122,
  C2 @ 3/16 for 1/16 vel 94,
  C2 @ 1/2 for 1/16 vel 116,
  C2 @ 11/16 for 1/16 vel 98,
  C2 @ 7/8 for 1/16 vel 106
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 120,
  C2 @ 1/4 for 1/16 vel 102,
  C2 @ 3/8 for 1/16 vel 90,
  C2 @ 5/8 for 1/16 vel 110,
  C2 @ 3/4 for 1/16 vel 92,
  C2 @ 7/8 for 1/16 vel 104
};
let KickFill = notes span 1 bars {
  C2 @ 0 for 1/16 vel 120,
  C2 @ 1/4 for 1/16 vel 108,
  C2 @ 1/2 for 1/16 vel 116,
  C2 @ 5/8 for 1/16 vel 90,
  C2 @ 3/4 for 1/16 vel 112,
  C2 @ 13/16 for 1/16 vel 100,
  C2 @ 7/8 for 1/16 vel 118
};
let KickC = notes span 1 bars {
  C2 @ 0 for 1/16 vel 112,
  C2 @ 1/2 for 1/16 vel 100
};
let Kick4 = sequence(KickA, KickB, KickA, KickFill);
let Kick8 = repeat(Kick4, 2);
let Kick12 = repeat(Kick4, 3);
let Kick15 = sequence(repeat(Kick4, 3), KickA, KickB, KickFill);
let Kick16 = repeat(Kick4, 4);
let Kick20 = repeat(Kick4, 5);
let Kick24 = repeat(Kick4, 6);
let Kick28 = repeat(Kick4, 7);
let Kick32 = repeat(Kick4, 8);
let HalfKick16 = repeat(KickC, 16);

let Click4 = transpose(Kick4, 24 st);
let Click8 = repeat(Click4, 2);
let Click16 = repeat(Click4, 4);
let Click20 = repeat(Click4, 5);
let Click28 = repeat(Click4, 7);
let Click32 = repeat(Click4, 8);

let SnareA = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 108,
  D2 @ 3/4 for 1/16 vel 100,
  D2 @ 7/8 for 1/32 vel 46
};
let SnareB = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 110,
  D2 @ 5/8 for 1/32 vel 54,
  D2 @ 3/4 for 1/16 vel 104
};
let SnareFill = notes span 1 bars {
  D2 @ 1/2 for 1/16 vel 96,
  D2 @ 9/16 for 1/16 vel 100,
  D2 @ 5/8 for 1/16 vel 104,
  D2 @ 11/16 for 1/16 vel 108,
  D2 @ 3/4 for 1/16 vel 112,
  D2 @ 13/16 for 1/16 vel 116,
  D2 @ 7/8 for 1/16 vel 120
};
let Snare4 = sequence(SnareA, SnareB, SnareA, SnareFill);
let Snare12 = repeat(Snare4, 3);
let Snare15 = sequence(repeat(Snare4, 3), SnareA, SnareB, SnareFill);
let Snare16 = repeat(Snare4, 4);
let Snare20 = repeat(Snare4, 5);
let Snare24 = repeat(Snare4, 6);
let Snare28 = repeat(Snare4, 7);
let Snare32 = repeat(Snare4, 8);

let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 36, F#5 @ 1/16 for 1/16 vel 26,
  F#5 @ 1/8 for 1/16 vel 32, F#5 @ 3/16 for 1/16 vel 24,
  F#5 @ 1/4 for 1/16 vel 36, F#5 @ 5/16 for 1/16 vel 26,
  F#5 @ 3/8 for 1/16 vel 32, F#5 @ 7/16 for 1/16 vel 24,
  F#5 @ 1/2 for 1/16 vel 38, F#5 @ 9/16 for 1/16 vel 26,
  F#5 @ 5/8 for 1/16 vel 32, F#5 @ 11/16 for 1/16 vel 24,
  F#5 @ 3/4 for 1/16 vel 36, F#5 @ 13/16 for 1/16 vel 26,
  F#5 @ 7/8 for 1/16 vel 32, F#5 @ 15/16 for 1/16 vel 24
};
let HatB = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 32, F#5 @ 1/4 for 1/16 vel 26,
  F#5 @ 1/2 for 1/16 vel 34, F#5 @ 3/4 for 1/16 vel 26
};
let Hat4 = sequence(HatA, HatB, HatA, HatB);
let Hat8 = repeat(Hat4, 2);
let Hat15 = sequence(repeat(Hat4, 3), HatA, HatB, HatA);
let Hat16 = repeat(Hat4, 4);
let Hat20 = repeat(Hat4, 5);
let Hat24 = repeat(Hat4, 6);
let Hat28 = repeat(Hat4, 7);
let Hat32 = repeat(Hat4, 8);

let OpenA = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 42,
  D6 @ 3/8 for 1/16 vel 40,
  D6 @ 5/8 for 1/16 vel 44,
  D6 @ 7/8 for 1/16 vel 40
};
let Open4 = repeat(OpenA, 4);
let Open8 = repeat(Open4, 2);
let Open16 = repeat(Open4, 4);
let Open20 = repeat(Open4, 5);
let Open28 = repeat(Open4, 7);
let Open32 = repeat(Open4, 8);

let ClapA = notes span 1 bars {
  D3 @ 1/4 for 1/16 vel 88,
  D3 @ 3/4 for 1/16 vel 84
};
let Clap4 = repeat(ClapA, 4);
let Clap16 = repeat(Clap4, 4);
let Clap20 = repeat(Clap4, 5);
let Clap24 = repeat(Clap4, 6);
let Clap32 = repeat(Clap4, 8);

let RideA = notes span 1 bars {
  A5 @ 0 for 1/16 vel 38,
  A5 @ 1/8 for 1/16 vel 32,
  A5 @ 1/4 for 1/16 vel 38,
  A5 @ 3/8 for 1/16 vel 32,
  A5 @ 1/2 for 1/16 vel 40,
  A5 @ 5/8 for 1/16 vel 32,
  A5 @ 3/4 for 1/16 vel 38,
  A5 @ 7/8 for 1/16 vel 32
};
let Ride16 = repeat(RideA, 16);
let Ride28 = repeat(RideA, 28);
let Ride32 = repeat(RideA, 32);

let Crash8 = notes span 8 bars { C6 @ 0 for 1/2 vel 66 };
let Crash16 = repeat(Crash8, 2);
let Crash24 = repeat(Crash8, 3);
let Crash28 = sequence(repeat(Crash8, 3), notes span 4 bars { C6 @ 0 for 1/2 vel 62 });

let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 124 };
let Riser4 = notes span 4 bars { C6 @ 0 for 4 bars vel 54 };
let Riser8 = repeat(Riser4, 2);

let Roll1 = notes span 1 bars {
  D2 @ 0 for 1/16 vel 44, D2 @ 1/16 for 1/16 vel 48,
  D2 @ 1/8 for 1/16 vel 52, D2 @ 3/16 for 1/16 vel 56,
  D2 @ 1/4 for 1/16 vel 62, D2 @ 5/16 for 1/16 vel 66,
  D2 @ 3/8 for 1/16 vel 70, D2 @ 7/16 for 1/16 vel 74,
  D2 @ 1/2 for 1/16 vel 78, D2 @ 9/16 for 1/16 vel 82,
  D2 @ 5/8 for 1/16 vel 86, D2 @ 11/16 for 1/16 vel 90,
  D2 @ 3/4 for 1/16 vel 94, D2 @ 13/16 for 1/16 vel 98,
  D2 @ 7/8 for 1/16 vel 102, D2 @ 15/16 for 1/16 vel 106
};
let Roll4 = repeat(Roll1, 4);
let Roll8 = repeat(Roll1, 8);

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
let Riser7 = notes span 7/2 whole { C6 @ 0 for 7/2 whole vel 52 };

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
  gain = -8 dB;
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
track Strings {
  asset = StringInst;
  role = harmony;
  gain = -12 dB;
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
  gain = -12 dB;
  insert StringChorus;
  send 0.24 to Space;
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
  gain = -13 dB;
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
track Glass {
  asset = GlassBellInst;
  role = texture;
  gain = -17 dB;
  send 0.3 to Space;
}

// --- long spans -------------------------------------------------------------
let Drone16 = notes span 16 bars {
  F#1 @ 0 for 16 bars vel 44,
  C#2 @ 0 for 16 bars vel 38
};
let Drone14 = notes span 14 whole {
  D2 @ 0 for 14 whole vel 40,
  A2 @ 0 for 14 whole vel 34
};
let FsmHold8 = repeat(PadFsm, 8);
let OutroPad = sequence(Prog16, FsmHold8);
let OutroChoir = sequence(Choir16, repeat(ChoirFsm, 8));
let OutroBass = sequence(Bass16, repeat(BassFsm, 8));
let FinalLead = sequence(repeat(ThemeB, 4), repeat(ThemeAOct, 3));
let FinalLeadOct = transpose(FinalLead, 12 st);
let IntroPiano = sequence(ThemeA, ThemeA2);
let IntroHalo = sequence(ThemeAOct, ThemeA);
let BridgePiano = sequence(ThemeA, ThemeA2);
let BridgeLead = sequence(ThemeA, ThemeA2);
let BreakChoir = sequence(ThemeC, ThemeC2);
let BreakHalo = sequence(ThemeC2, ThemeC);
let BreakPiano = sequence(ThemeC, ThemeC2);

let Open15 = sequence(repeat(Open4, 3), OpenA, OpenA, OpenA);
let Clap15 = sequence(repeat(Clap4, 3), ClapA, ClapA, ClapA);
let Impact7 = notes span 7/8 whole { C1 @ 0 for 1/2 vel 120 };

// --- sections --------------------------------------------------------------
section Intro(16 bars) {
  clip Pad "Intro Pad" { play Prog16; }
  clip Nocturne "Intro Drone" { play Drone16; }
  clip Strings "Intro Strings" at 8 bars { play Str8; }
  clip Felt "Intro Felt" at 8 bars { play Stab8; }
  clip Piano "Intro Piano" at 8 bars { play IntroPiano; }
  clip Halo "Intro Halo" at 4 bars { play IntroHalo; }
  clip Glass "Intro Glass" at 12 bars { play ThemeA; }
  clip Arp "Intro Arp" at 8 bars { play Arp8; }
  clip Kick "Intro Kick" at 8 bars { play Kick8; }
  clip Hats "Intro Hats" at 8 bars { play Hat8; }
  clip Riser "Intro Riser" at 12 bars { play Riser4; }
}

section VerseA(16 bars) {
  clip Pad "VerseA Pad" { play Prog16; }
  clip Choir "VerseA Choir" { play Choir16; }
  clip Strings "VerseA Strings" { play Str16; }
  clip Piano "VerseA Piano" { play Arp16; }
  clip Felt "VerseA Felt" { play Stab16; }
  clip Lead "VerseA Lead" at 8 bars { play repeat(ThemeA, 2); }
  clip Cello "VerseA Cello" { play Counter16; }
  clip Sub "VerseA Bass" { play Bass16; }
  clip Kick "VerseA Kick" { play Kick16; }
  clip Snare "VerseA Snare" { play Snare16; }
  clip Hats "VerseA Hats" { play Hat16; }
  clip Open "VerseA Open" at 8 bars { play Open8; }
  clip Halo "VerseA Halo" at 4 bars { play ThemeAOct; }
}

section VerseB(20 bars) {
  clip Pad "VerseB Pad" { play Prog20; }
  clip Choir "VerseB Choir" { play Choir20; }
  clip Strings "VerseB Strings" { play Str20; }
  clip Piano "VerseB Piano" { play Arp20; }
  clip Felt "VerseB Felt" { play Stab20; }
  clip Lead "VerseB Lead" { play repeat(ThemeA, 5); }
  clip Cello "VerseB Cello" { play Counter20; }
  clip Sub "VerseB Bass" { play Bass20; }
  clip Kick "VerseB Kick" { play Kick20; }
  clip Snare "VerseB Snare" { play Snare20; }
  clip Hats "VerseB Hats" { play Hat20; }
  clip Open "VerseB Open" at 4 bars { play Open16; }
  clip Clap "VerseB Clap" { play Clap20; }
  clip Halo "VerseB Halo" at 4 bars { play repeat(ThemeB, 2); }
  clip Crash "VerseB Crash" { play Crash16; }
  clip Riser "VerseB Riser" at 16 bars { play Riser4; }
}

section Lift(16 bars) {
  clip Pad "Lift Pad" { play Prog16; }
  clip Choir "Lift Choir" { play Choir16; }
  clip Strings "Lift Strings" { play Str16; }
  clip Arp "Lift Arp" { play Arp16; }
  clip Felt "Lift Felt" { play Stab16; }
  clip Sub "Lift Bass" { play Bass16; }
  clip Kick "Lift Kick" { play Kick16; }
  clip Click "Lift Click" { play Click16; }
  clip Snare "Lift Snare" { play Snare12; }
  clip Snare "Lift Roll" at 12 bars { play Roll4; }
  clip Hats "Lift Hats" { play Hat16; }
  clip Open "Lift Open" { play Open16; }
  clip Clap "Lift Clap" { play Clap16; }
  clip Lead "Lift Lead" at 8 bars { play ThemeB; }
  clip Halo "Lift Halo" at 4 bars { play ThemeB; }
  clip Crash "Lift Crash" { play Crash8; }
  clip Riser "Lift Riser" at 8 bars { play Riser8; }
  clip Impact "Lift Impact" at 15 bars { play Impact1; }
}

section Drop(32 bars) {
  clip Impact "Drop Impact" { play Impact1; }
  clip Crash "Drop Crash A" { play Crash16; }
  clip Crash "Drop Crash B" at 16 bars { play Crash16; }
  clip Pad "Drop Pad" { play Prog32; }
  clip Choir "Drop Choir" { play Choir32; }
  clip Strings "Drop Strings" { play Str32; }
  clip Piano "Drop Piano" { play Arp32; }
  clip Felt "Drop Felt" { play Stab32; }
  clip Lead "Drop Lead" { play repeat(ThemeB, 8); }
  clip LeadOct "Drop Octave" at 16 bars { play transpose(repeat(ThemeB, 4), 12 st); }
  clip Halo "Drop Halo" at 8 bars { play repeat(ThemeB2, 2); }
  clip Cello "Drop Cello" { play Counter32; }
  clip Sub "Drop Sub" { play DropBass32; }
  clip Reese "Drop Reese" { play DropBass32; }
  clip Kick "Drop Kick" { play Kick32; }
  clip Click "Drop Click" { play Click32; }
  clip Snare "Drop Snare" { play Snare32; }
  clip Clap "Drop Clap" { play Clap32; }
  clip Hats "Drop Hats" { play Hat32; }
  clip Open "Drop Open" { play Open32; }
  clip Ride "Drop Ride" at 16 bars { play Ride16; }
  clip Riser "Drop Riser" at 28 bars { play Riser4; }
}

section Break(16 bars) meter 7/8 grouping 2+2+3 {
  clip Pad "Break Pad" { play Pad7x16; }
  clip Choir "Break Choir" { play Choir7x16; }
  clip Piano "Break Piano" { play Piano7x16; }
  clip Sub "Break Bass" { play Bass7x16; }
  clip Nocturne "Break Drone" { play Drone14; }
  clip Kick "Break Kick" { play repeat(Kick7, 16); }
  clip Snare "Break Snare" { play repeat(Snare7, 16); }
  clip Hats "Break Hats" { play repeat(Hat7, 16); }
  clip Glass "Break Glass A" { play ThemeC; }
  clip Glass "Break Glass B" at 8 bars { play ThemeC; }
  clip Halo "Break Halo 0" { play ThemeC; }
  clip Halo "Break Halo A" at 4 bars { play ThemeC2; }
  clip Halo "Break Halo 8" at 8 bars { play ThemeC; }
  clip Halo "Break Halo B" at 12 bars { play ThemeC; }
  clip Impact "Break Impact A" { play Impact7; }
  clip Impact "Break Impact B" at 8 bars { play Impact7; }
  clip Riser "Break Riser" at 12 bars { play Riser7; }
}

section Bridge(16 bars) {
  clip Pad "Bridge Pad" { play Prog16; }
  clip Choir "Bridge Choir" { play Choir16; }
  clip Strings "Bridge Strings" { play Str16; }
  clip Piano "Bridge Piano" { play BridgePiano; }
  clip Piano "Bridge Piano 2" at 12 bars { play ThemeA2; }
  clip Felt "Bridge Felt" { play Stab16; }
  clip Lead "Bridge Lead" at 8 bars { play BridgeLead; }
  clip Cello "Bridge Cello" { play Counter16; }
  clip Sub "Bridge Bass" { play Bass16; }
  clip Kick "Bridge Kick" { play HalfKick16; }
  clip Snare "Bridge Snare" { play Snare16; }
  clip Hats "Bridge Hats" { play Hat16; }
  clip Open "Bridge Open" { play Open16; }
  clip Halo "Bridge Halo A" at 4 bars { play ThemeAOct; }
  clip Halo "Bridge Halo B" at 12 bars { play ThemeB; }
  clip Glass "Bridge Glass" at 8 bars { play ThemeA; }
  clip Crash "Bridge Crash" { play Crash8; }
  clip Riser "Bridge Riser" at 12 bars { play Riser4; }
}

section Build(16 bars) {
  clip Pad "Build Pad" { play Prog16; }
  clip Choir "Build Choir" { play Choir16; }
  clip Strings "Build Strings" { play Str16; }
  clip Arp "Build Arp" { play Arp16; }
  clip Felt "Build Felt" { play Stab16; }
  clip Sub "Build Bass" { play Bass16; }
  clip Nocturne "Build Drone" { play Drone16; }
  clip Kick "Build Kick" { play Kick15; }
  clip Snare "Build Snare" { play Snare15; }
  clip Snare "Build Roll" at 12 bars { play Roll4; }
  clip Hats "Build Hats" { play Hat15; }
  clip Open "Build Open" { play Open15; }
  clip Clap "Build Clap" { play Clap15; }
  clip Halo "Build Halo" at 8 bars { play ThemeB; }
  clip Glass "Build Glass" at 8 bars { play ThemeA; }
  clip Crash "Build Crash" { play Crash8; }
  clip Riser "Build Riser" at 8 bars { play Riser8; }
  clip Impact "Build Impact" at 15 bars { play Impact1; }
}

section Drop2(32 bars) {
  clip Impact "Drop2 Impact A" { play Impact1; }
  clip Impact "Drop2 Impact B" at 16 bars { play Impact1; }
  clip Crash "Drop2 Crash A" { play Crash16; }
  clip Crash "Drop2 Crash B" at 16 bars { play Crash16; }
  clip Pad "Drop2 Pad" { play Prog32; }
  clip Choir "Drop2 Choir" { play Choir32; }
  clip Strings "Drop2 Strings" { play Str32; }
  clip Piano "Drop2 Piano" { play Arp32; }
  clip Felt "Drop2 Felt" { play Stab32; }
  clip Lead "Drop2 Lead" { play repeat(ThemeB2, 8); }
  clip LeadOct "Drop2 Octave" { play transpose(repeat(ThemeB2, 8), 12 st); }
  clip Halo "Drop2 Halo" at 8 bars { play repeat(ThemeB, 4); }
  clip Cello "Drop2 Cello" { play Counter32; }
  clip Sub "Drop2 Sub" { play DropBass32; }
  clip Reese "Drop2 Reese" { play DropBass32; }
  clip Kick "Drop2 Kick" { play Kick32; }
  clip Click "Drop2 Click" { play Click32; }
  clip Snare "Drop2 Snare" { play Snare32; }
  clip Clap "Drop2 Clap" { play Clap32; }
  clip Hats "Drop2 Hats" { play Hat32; }
  clip Open "Drop2 Open" { play Open32; }
  clip Ride "Drop2 Ride" { play Ride32; }
  clip Riser "Drop2 Riser" at 28 bars { play Riser4; }
}

section Final(28 bars) {
  clip Impact "Final Impact A" { play Impact1; }
  clip Impact "Final Impact B" at 24 bars { play Impact1; }
  clip Crash "Final Crash" { play Crash28; }
  clip Pad "Final Pad" { play Prog28; }
  clip Choir "Final Choir" { play Choir28; }
  clip Strings "Final Strings" { play Str28; }
  clip Piano "Final Piano" { play Arp28; }
  clip Felt "Final Felt" { play Stab28; }
  clip Lead "Final Lead" { play FinalLead; }
  clip LeadOct "Final Octave" { play FinalLeadOct; }
  clip Halo "Final Halo" { play repeat(ThemeAOct, 7); }
  clip Cello "Final Cello" { play Counter28; }
  clip Sub "Final Sub" { play DropBass28; }
  clip Reese "Final Reese" { play DropBass28; }
  clip Kick "Final Kick" { play Kick24; }
  clip Click "Final Click" { play Click28; }
  clip Snare "Final Snare" { play Snare24; }
  clip Clap "Final Clap" { play Clap24; }
  clip Hats "Final Hats" { play Hat28; }
  clip Open "Final Open" { play Open28; }
  clip Ride "Final Ride" { play Ride28; }
  clip Glass "Final Glass" at 16 bars { play repeat(ThemeA, 3); }
}

section Outro(24 bars) {
  clip Pad "Outro Pad" { play OutroPad; }
  clip Choir "Outro Choir" { play OutroChoir; }
  clip Piano "Outro Piano" { play repeat(ThemeA, 4); }
  clip Piano "Outro Piano 2" at 16 bars { play ThemeA2; }
  clip Felt "Outro Felt" { play Stab16; }
  clip Halo "Outro Halo A" { play ThemeAOct; }
  clip Halo "Outro Halo B" at 8 bars { play ThemeA; }
  clip Halo "Outro Halo C" at 16 bars { play ThemeAOct; }
  clip Strings "Outro Strings" { play Str16; }
  clip Cello "Outro Cello" { play Counter16; }
  clip Sub "Outro Bass" { play Bass16; }
  clip Nocturne "Outro Drone" { play Drone16; }
  clip Glass "Outro Glass" at 8 bars { play ThemeA; }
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
curve MasterArc on musical for 230 whole = keyframes {
  0: 0.58 linear,
  16: 0.7 linear,
  32: 0.78 linear,
  52: 0.9 linear,
  68: 1.0 linear,
  84: 0.94 linear,
  100: 0.78 linear,
  114: 0.64 linear,
  130: 0.8 linear,
  146: 1.0 linear,
  178: 1.0 linear,
  198: 0.96 linear,
  206: 0.82 linear,
  220: 0.56 smoothstep,
  230: 0.0 smoothstep
};
curve PadArc on musical for 230 whole = keyframes {
  0: 0.6 linear,
  16: 0.8 linear,
  32: 0.9 linear,
  52: 1.0 linear,
  68: 1.0 linear,
  100: 0.7 linear,
  114: 0.65 linear,
  146: 1.0 linear,
  178: 1.0 linear,
  206: 0.8 linear,
  230: 0.25 smoothstep
};
curve LeadSweep on musical for 230 whole = keyframes {
  0: 700 linear,
  16: 1200 smoothstep,
  32: 1800 smoothstep,
  52: 4200 smoothstep,
  68: 12000 smoothstep,
  84: 8000 linear,
  100: 3000 smoothstep,
  114: 1200 smoothstep,
  130: 2600 smoothstep,
  146: 14000 smoothstep,
  178: 9000 linear,
  206: 2200 smoothstep,
  230: 700 smoothstep
};
curve CrushArc on musical for 230 whole = keyframes {
  0: 0.05 linear,
  52: 0.08 linear,
  68: 0.32 linear,
  100: 0.12 linear,
  114: 0.05 linear,
  146: 0.4 linear,
  178: 0.26 linear,
  206: 0.08 linear,
  230: 0.02 linear
};
curve PadPhaserArc on musical for 230 whole = keyframes {
  0: 0.14 linear,
  52: 0.28 linear,
  68: 0.42 linear,
  100: 0.2 linear,
  114: 0.16 linear,
  146: 0.46 linear,
  178: 0.34 linear,
  206: 0.18 linear,
  230: 0.1 linear
};
curve RiserSweep on musical for 230 whole = keyframes {
  0: 400 linear,
  12: 400 linear,
  16: 9000 smoothstep,
  20: 400 smoothstep,
  48: 400 linear,
  52: 11000 smoothstep,
  64: 400 smoothstep,
  68: 13000 smoothstep,
  96: 400 smoothstep,
  100: 11000 smoothstep,
  221/2: 400 smoothstep,
  114: 10000 smoothstep,
  142: 400 smoothstep,
  146: 14000 smoothstep,
  174: 400 smoothstep,
  178: 12000 smoothstep,
  230: 400 linear
};

automation master.volume = MasterArc;
automation Pad.volume = PadArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Arp.ArpCrush.mix = CrushArc;
automation Pad.PadPhaser.mix = PadPhaserArc;
automation Riser.RiserFilter.frequency = RiserSweep;

export wav("aetherglass.wav");
