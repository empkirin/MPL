// "Vesperline" / 闂佽姤鐗曠€氼厼袙婵犲嫮妫?- an original artcore piece at 184 BPM.
//
// 148 bars of 4/4 + 16 bars of 7/8 = 648 quarter-note beats = 211.3 s (3:31.3)
// before the render tail.
//
// Written with the fery-an-artcore skill (narrative artcore: premise -> states
// -> motifs -> harmony -> texture -> arrangement -> mix) and the
// artcore-melody-craft skill (four independent themes, question/answer, 3/8
// cells over 4/4, a real 7/8 break, a +2 semitone final lift).
//
// Narrative: a signal is relayed across a frozen valley. Every hop makes it
// clearer and less human. The transmission peak (Final, G# minor) is followed
// by a fall back to the origin key, where the first phrase returns as a bell
// with no breath left in it.
//
// Form:
//   Intro 12 | VerseA 16 | Lift 8 | Drop1 32 | Break 16x7/8 | Bridge 12
//   | Build 8 | Drop2 32 | Final 16 | Outro 12
//
// Harmony: F# minor cycle  F#m9 | Dmaj9 | A6 | E/G# | Bm9 | C#7b9 | Dmaj7#11 | E6
// Break:   F#m11 | Emaj7 | Dmaj9 | C#7b9 (two bars each, 7/8)
// Final:   G# minor, same cycle +2 st, new tag  Emaj9 | F#6 | G#m9 | D#7b9

import "std/harmony.mpl";

project Vesperline {
  tempo = 184 bpm;
  meter = 4/4;
  key = F# minor;
}

// --- instruments -----------------------------------------------------------
asset AuroraInst = instrument("VitalAurora");
asset VeilInst = instrument("VitalVeil");
asset SeraphInst = instrument("VitalSeraph");
asset PrismInst = instrument("VitalPrism");
asset EmberInst = instrument("VitalEmber");
asset CrystalInst = instrument("VitalCrystal");
asset RiftInst = instrument("VitalRift");
asset ChoirInst = instrument("VitalChoir");
asset NocturneInst = instrument("VitalNocturne");
asset HaloInst = instrument("VitalHalo");
asset AbyssInst = instrument("VitalAbyss");
asset MawInst = instrument("VitalMaw");

asset ConcertPianoInst = instrument("ConcertPiano");
asset FeltPianoInst = instrument("FeltPiano");
asset StringInst = instrument("StringEnsemble");
asset ViolinInst = instrument("Violin");
asset CelloInst = instrument("Cello");
asset GlassBellInst = instrument("GlassBell");
asset MusicBoxInst = instrument("MusicBox");
asset WideSawInst = instrument("WideSaw");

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
  frequency = 85 Hz;
  q = 0.7;
};
processor PianoEq = biquad {
  mode = peaking;
  frequency = 3200 Hz;
  q = 0.9;
  gain = 2.2 dB;
};
processor PianoChorus = chorus {
  rate = 0.31 Hz;
  depth = 0.3;
  mix = 0.18;
};
processor PianoFilter = biquad {
  mode = lowpass;
  frequency = 18000 Hz;
  q = 0.7;
};
processor PianoHighHp = biquad {
  mode = highpass;
  frequency = 420 Hz;
  q = 0.7;
};
processor StringHp = biquad {
  mode = highpass;
  frequency = 95 Hz;
  q = 0.7;
};
processor StringChorus = chorus {
  rate = 0.19 Hz;
  depth = 0.36;
  mix = 0.24;
};
processor StringWidth = stereowidth {
  width = 1.3;
  mono = 0.12;
};
processor StringDuck = compressor {
  threshold = -21 dB;
  ratio = 2.4;
  attack = 20 ms;
  release = 180 ms;
  makeup = 2 dB;
};
processor PadPhaser = phaser {
  rate = 0.14 Hz;
  depth = 0.78;
  feedback = 0.4;
  mix = 0.3;
};
processor PadWidth = stereowidth {
  width = 1.4;
  mono = 0.18;
};
processor PadDuck = compressor {
  threshold = -22 dB;
  ratio = 2.6;
  attack = 12 ms;
  release = 150 ms;
  makeup = 2.5 dB;
};
processor PadHp = biquad {
  mode = highpass;
  frequency = 170 Hz;
  q = 0.7;
};
processor LeadDrive = drive {
  drive = 6 dB;
  tone = 0.64;
  mix = 0.66;
};
processor LeadFilter = biquad {
  mode = lowpass;
  frequency = 18000 Hz;
  q = 0.8;
};
processor LeadWidth = stereowidth {
  width = 1.18;
  mono = 0.08;
};
processor Lead2Filter = biquad {
  mode = lowpass;
  frequency = 14000 Hz;
  q = 0.8;
};
processor BassDrive = drive {
  drive = 5 dB;
  tone = 0.34;
  mix = 0.55;
};
processor BassComp = compressor {
  threshold = -20 dB;
  ratio = 4;
  attack = 8 ms;
  release = 100 ms;
  makeup = 3 dB;
};
processor BassComp2 = compressor {
  threshold = -20 dB;
  ratio = 4;
  attack = 8 ms;
  release = 100 ms;
  makeup = 3 dB;
};
processor GrowlDrive = drive {
  drive = 8 dB;
  tone = 0.44;
  mix = 0.7;
};
processor GrowlFilter = biquad {
  mode = lowpass;
  frequency = 2400 Hz;
  q = 1.1;
};
processor KickEq = biquad {
  mode = lowshelf;
  frequency = 70 Hz;
  q = 0.7;
  gain = 4.5 dB;
};
processor KickComp = compressor {
  threshold = -16 dB;
  ratio = 4.5;
  attack = 2 ms;
  release = 65 ms;
  makeup = 3 dB;
};
processor ClickHp = biquad {
  mode = highpass;
  frequency = 2400 Hz;
  q = 0.7;
};
processor SnareHp = biquad {
  mode = highpass;
  frequency = 780 Hz;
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
  mix = 0.42;
};
processor RiserFilter = biquad {
  mode = highpass;
  frequency = 320 Hz;
  q = 0.7;
};
processor Hall = reverb {
  room = 0.86;
  damping = 0.32;
  mix = 0.72;
};
processor Plate = reverb {
  room = 0.5;
  damping = 0.5;
  mix = 0.55;
};
processor Echo = pingpong {
  time = 245 ms;
  feedback = 0.4;
  mix = 0.28;
};
processor MasterComp = compressor {
  threshold = -19 dB;
  ratio = 3.0;
  attack = 18 ms;
  release = 220 ms;
  makeup = 10.1 dB;
};
processor MasterWidth = stereowidth {
  width = 1.12;
  mono = 0.1;
};
processor MasterLimit = limiter {
  ceiling = -2.6 dB;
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
let RHalf = rhythm { hit 1/2 };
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
let RStab3 = rhythm { hit 3/8, hit 3/8, rest 1/4 };
let R7 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8
};
let R7Long = rhythm { hit 7/8 };
let R7Bass = rhythm { hit 3/8, rest 1/8, hit 3/8 };
// A stacked chord is a Rhythm with simultaneous attacks: overlay copies of
// the same whole/7-8 hit, then zip the voicing onto the attacks. cycle()
// would spread the voicing over successive bars, i.e. play only the root.
let RStack4 = overlay(RWhole, RWhole, RWhole, RWhole);
let RStack5 = overlay(RWhole, RWhole, RWhole, RWhole, RWhole);
let RStack7_4 = overlay(R7Long, R7Long, R7Long, R7Long);
let RStack7_5 = overlay(R7Long, R7Long, R7Long, R7Long, R7Long);

// --- harmony: F# minor, the main eight-bar cycle ---------------------------
let PadFsm = zip(RStack5, chordNotes("F#m9", F#2, F#4, 5, 0), 34);
let PadDmaj = zip(RStack5, chordNotes("Dmaj9", D2, D4, 5, 0), 34);
let PadA6 = zip(RStack5, chordNotes("A6", A2, A4, 5, 1), 34);
let PadEsl = zip(RStack5, chordNotes("E/G#", G#2, G#4, 5, 0), 34);
let PadBm = zip(RStack5, chordNotes("Bm9", B2, B4, 5, 0), 34);
let PadCs = zip(RStack5, chordNotes("C#7b9", C#2, C#4, 5, 0), 34);
let PadDmaj711 = zip(RStack5, chordNotes("Dmaj7#11", D2, D4, 5, 0), 34);
let PadE6 = zip(RStack5, chordNotes("E6", E2, E4, 5, 1), 34);
let Pad8 = sequence(PadFsm, PadDmaj, PadA6, PadEsl, PadBm, PadCs, PadDmaj711, PadE6);
let Pad12 = sequence(repeat(PadFsm, 4), repeat(PadDmaj, 2), repeat(PadA6, 2),
                     repeat(PadEsl, 2), PadBm, PadCs);
let Pad16 = repeat(Pad8, 2);
let Pad32 = repeat(Pad8, 4);

// Drop2 recolours bars 2 and 7: maj9 becomes maj7#11, maj7#11 becomes maj9.
let PadD2_8 = sequence(PadFsm, PadDmaj711, PadA6, PadEsl, PadBm, PadCs,
                       PadDmaj, PadE6);
let PadD2_32 = repeat(PadD2_8, 4);

let VeilFsm = zip(RStack4, chordNotes("F#m9", F#3, F#5, 4, 0), 32);
let VeilDmaj = zip(RStack4, chordNotes("Dmaj9", D3, D5, 4, 0), 32);
let VeilA6 = zip(RStack4, chordNotes("A6", A3, A5, 4, 1), 32);
let VeilEsl = zip(RStack4, chordNotes("E/G#", G#3, G#5, 4, 0), 32);
let VeilBm = zip(RStack4, chordNotes("Bm9", B3, B5, 4, 0), 32);
let VeilCs = zip(RStack4, chordNotes("C#7b9", C#3, C#5, 4, 0), 32);
let VeilDmaj711 = zip(RStack4, chordNotes("Dmaj7#11", D3, D5, 4, 0), 32);
let VeilE6 = zip(RStack4, chordNotes("E6", E3, E5, 4, 1), 32);
let Veil8 = sequence(VeilFsm, VeilDmaj, VeilA6, VeilEsl, VeilBm, VeilCs,
                     VeilDmaj711, VeilE6);
let Veil12 = sequence(Veil8, VeilFsm, VeilDmaj, VeilA6, VeilFsm);
let Veil16 = repeat(Veil8, 2);

let ChoirFsm = zip(RStack5, chordNotes("F#m9", F#3, F#5, 5, 0), 34);
let ChoirDmaj = zip(RStack5, chordNotes("Dmaj9", D3, D5, 5, 0), 34);
let ChoirA6 = zip(RStack5, chordNotes("A6", A3, A5, 5, 1), 34);
let ChoirEsl = zip(RStack5, chordNotes("E/G#", G#3, G#5, 5, 0), 34);
let ChoirBm = zip(RStack5, chordNotes("Bm9", B3, B5, 5, 0), 34);
let ChoirCs = zip(RStack5, chordNotes("C#7b9", C#3, C#5, 5, 0), 34);
let ChoirDmaj711 = zip(RStack5, chordNotes("Dmaj7#11", D3, D5, 5, 0), 34);
let ChoirE6 = zip(RStack5, chordNotes("E6", E3, E5, 5, 1), 34);
let Choir8 = sequence(ChoirFsm, ChoirDmaj, ChoirA6, ChoirEsl, ChoirBm, ChoirCs,
                      ChoirDmaj711, ChoirE6);
let Choir12 = sequence(Choir8, ChoirFsm, ChoirDmaj, ChoirA6, ChoirFsm);
let Choir16 = repeat(Choir8, 2);
let Choir32 = repeat(Choir8, 4);

let StrFsm = zip(RStack4, chordNotes("F#m9", F#2, F#4, 4, 0), 32);
let StrDmaj = zip(RStack4, chordNotes("Dmaj9", D2, D4, 4, 0), 32);
let StrA6 = zip(RStack4, chordNotes("A6", A2, A4, 4, 1), 32);
let StrEsl = zip(RStack4, chordNotes("E/G#", G#2, G#4, 4, 0), 32);
let StrBm = zip(RStack4, chordNotes("Bm9", B2, B4, 4, 0), 32);
let StrCs = zip(RStack4, chordNotes("C#7b9", C#2, C#4, 4, 0), 32);
let StrDmaj711 = zip(RStack4, chordNotes("Dmaj7#11", D2, D4, 4, 0), 32);
let StrE6 = zip(RStack4, chordNotes("E6", E2, E4, 4, 1), 32);
let Str8 = sequence(StrFsm, StrDmaj, StrA6, StrEsl, StrBm, StrCs, StrDmaj711, StrE6);
let Str12 = sequence(Str8, StrFsm, StrDmaj, StrA6, StrFsm);
let Str16 = repeat(Str8, 2);
let Str32 = repeat(Str8, 4);

let ArpFsm = cycle(R16, chordNotes("F#m9", F#3, F#5, 6, 0), 72);
let ArpDmaj = cycle(R16, chordNotes("Dmaj9", D3, D5, 6, 0), 72);
let ArpA6 = cycle(R16, chordNotes("A6", A3, A5, 6, 1), 72);
let ArpEsl = cycle(R16, chordNotes("E/G#", G#3, G#5, 6, 0), 72);
let ArpBm = cycle(R16, chordNotes("Bm9", B3, B5, 6, 0), 72);
let ArpCs = cycle(R16, chordNotes("C#7b9", C#3, C#5, 6, 0), 72);
let ArpDmaj711 = cycle(R16, chordNotes("Dmaj7#11", D3, D5, 6, 0), 72);
let ArpE6 = cycle(R16, chordNotes("E6", E3, E5, 6, 1), 72);
let Arp8 = sequence(ArpFsm, ArpDmaj, ArpA6, ArpEsl, ArpBm, ArpCs, ArpDmaj711, ArpE6);
let Arp16 = repeat(Arp8, 2);
let Arp32 = repeat(Arp8, 4);

let PianoFsm = cycle(R16, chordNotes("F#m9", F#3, F#5, 6, 1), 74);
let PianoDmaj = cycle(R16, chordNotes("Dmaj9", D3, D5, 6, 1), 74);
let PianoA6 = cycle(R16, chordNotes("A6", A3, A5, 6, 0), 74);
let PianoEsl = cycle(R16, chordNotes("E/G#", G#3, G#5, 6, 1), 74);
let PianoBm = cycle(R16, chordNotes("Bm9", B3, B5, 6, 1), 74);
let PianoCs = cycle(R16, chordNotes("C#7b9", C#3, C#5, 6, 1), 74);
let PianoDmaj711 = cycle(R16, chordNotes("Dmaj7#11", D3, D5, 6, 1), 74);
let PianoE6 = cycle(R16, chordNotes("E6", E3, E5, 6, 0), 74);
let Piano8 = sequence(PianoFsm, PianoDmaj, PianoA6, PianoEsl, PianoBm, PianoCs,
                      PianoDmaj711, PianoE6);
let Piano16 = repeat(Piano8, 2);
let Piano32 = repeat(Piano8, 4);

let HighFsm = cycle(R8, chordNotes("F#m9", F#4, F#6, 4, 1), 58);
let HighDmaj = cycle(R8, chordNotes("Dmaj9", D4, D6, 4, 1), 58);
let HighA6 = cycle(R8, chordNotes("A6", A4, A6, 4, 0), 58);
let HighEsl = cycle(R8, chordNotes("E/G#", G#4, G#6, 4, 1), 58);
let HighBm = cycle(R8, chordNotes("Bm9", B4, B6, 4, 1), 58);
let HighCs = cycle(R8, chordNotes("C#7b9", C#4, C#6, 4, 1), 58);
let HighDmaj711 = cycle(R8, chordNotes("Dmaj7#11", D4, D6, 4, 1), 58);
let HighE6 = cycle(R8, chordNotes("E6", E4, E6, 4, 0), 58);
let High8 = sequence(HighFsm, HighDmaj, HighA6, HighEsl, HighBm, HighCs,
                     HighDmaj711, HighE6);
let High16 = repeat(High8, 2);
let High32 = repeat(High8, 4);

let FeltFsm = cycle(RStab3, chordNotes("F#m9", F#3, F#5, 4, 0), 70);
let FeltDmaj = cycle(RStab3, chordNotes("Dmaj9", D3, D5, 4, 0), 70);
let FeltA6 = cycle(RStab3, chordNotes("A6", A3, A5, 4, 1), 70);
let FeltEsl = cycle(RStab3, chordNotes("E/G#", G#3, G#5, 4, 0), 70);
let FeltBm = cycle(RStab3, chordNotes("Bm9", B3, B5, 4, 0), 70);
let FeltCs = cycle(RStab3, chordNotes("C#7b9", C#3, C#5, 4, 0), 70);
let FeltDmaj711 = cycle(RStab3, chordNotes("Dmaj7#11", D3, D5, 4, 0), 70);
let FeltE6 = cycle(RStab3, chordNotes("E6", E3, E5, 4, 1), 70);
let Felt8 = sequence(FeltFsm, FeltDmaj, FeltA6, FeltEsl, FeltBm, FeltCs,
                     FeltDmaj711, FeltE6);
let Felt16 = repeat(Felt8, 2);
let Felt32 = repeat(Felt8, 4);

let StabFsm = cycle(RStab, chordNotes("F#m9", F#3, F#5, 4, 0), 78);
let StabDmaj = cycle(RStab, chordNotes("Dmaj9", D3, D5, 4, 0), 78);
let StabA6 = cycle(RStab, chordNotes("A6", A3, A5, 4, 1), 78);
let StabEsl = cycle(RStab, chordNotes("E/G#", G#3, G#5, 4, 0), 78);
let StabBm = cycle(RStab, chordNotes("Bm9", B3, B5, 4, 0), 78);
let StabCs = cycle(RStab, chordNotes("C#7b9", C#3, C#5, 4, 0), 78);
let StabDmaj711 = cycle(RStab, chordNotes("Dmaj7#11", D3, D5, 4, 0), 78);
let StabE6 = cycle(RStab, chordNotes("E6", E3, E5, 4, 1), 78);
let Stab8 = sequence(StabFsm, StabDmaj, StabA6, StabEsl, StabBm, StabCs,
                     StabDmaj711, StabE6);
let Stab12 = sequence(Stab8, StabFsm, StabDmaj, StabA6, StabFsm);

let BassFsm = cycle(R8, chordNotes("F#m9", F#1, F#2, 2, 0), 96);
let BassDmaj = cycle(R8, chordNotes("Dmaj9", D2, D3, 2, 0), 96);
let BassA6 = cycle(R8, chordNotes("A6", A1, A2, 2, 1), 96);
let BassEsl = cycle(R8, chordNotes("E/G#", G#1, G#2, 2, 0), 96);
let BassBm = cycle(R8, chordNotes("Bm9", B1, B2, 2, 0), 96);
let BassCs = cycle(R8, chordNotes("C#7b9", C#2, C#3, 2, 0), 96);
let BassDmaj711 = cycle(R8, chordNotes("Dmaj7#11", D1, D2, 2, 0), 96);
let BassE6 = cycle(R8, chordNotes("E6", E1, E2, 2, 1), 96);
let Bass8 = sequence(BassFsm, BassDmaj, BassA6, BassEsl, BassBm, BassCs,
                     BassDmaj711, BassE6);
let Bass12 = sequence(Bass8, BassFsm, BassDmaj, BassA6, BassFsm);
let Bass16 = repeat(Bass8, 2);
let Bass32 = repeat(Bass8, 4);

// Drop bass: sixteenth-level syncopation for sub, a wider pattern for the reese.
let DSubFsm = cycle(R8, [F#1, F#1, C#2, F#1, A1, F#1, C#2, E2], 112);
let DSubDmaj = cycle(R8, [D1, D1, A1, D1, F#2, D1, A1, C#2], 112);
let DSubA6 = cycle(R8, [A1, A1, E2, A1, C#2, A1, E2, F#2], 112);
let DSubEsl = cycle(R8, [G#1, G#1, E2, G#1, B1, G#1, E2, C#2], 112);
let DSubBm = cycle(R8, [B1, B1, F#2, B1, D2, B1, F#2, A2], 112);
let DSubCs = cycle(R8, [C#2, C#2, G#2, C#2, D2, C#2, G#2, B2], 112);
let DSubDmaj711 = cycle(R8, [D1, D1, A1, D1, F#2, D1, A1, C#2], 112);
let DSubE6 = cycle(R8, [E1, E1, B1, E1, G#2, E1, B1, C#2], 112);
let DSub8 = sequence(DSubFsm, DSubDmaj, DSubA6, DSubEsl, DSubBm, DSubCs,
                     DSubDmaj711, DSubE6);
let DSub32 = repeat(DSub8, 4);

let DReeseFsm = cycle(R8, [F#1, C#2, F#1, A2, F#1, C#2, E2, F#2], 108);
let DReeseDmaj = cycle(R8, [D1, A1, D1, F#2, D1, A1, C#2, D2], 108);
let DReeseA6 = cycle(R8, [A1, E2, A1, C#2, A1, E2, F#2, A2], 108);
let DReeseEsl = cycle(R8, [G#1, E2, G#1, B1, G#1, E2, C#2, G#2], 108);
let DReeseBm = cycle(R8, [B1, F#2, B1, D2, B1, F#2, A2, B2], 108);
let DReeseCs = cycle(R8, [C#2, G#2, C#2, D2, C#2, G#2, B2, C#3], 108);
let DReeseDmaj711 = cycle(R8, [D1, A1, D1, F#2, D1, A1, C#2, D2], 108);
let DReeseE6 = cycle(R8, [E1, B1, E1, G#2, E1, B1, C#2, E2], 108);
let DReese8 = sequence(DReeseFsm, DReeseDmaj, DReeseA6, DReeseEsl, DReeseBm,
                       DReeseCs, DReeseDmaj711, DReeseE6);
let DReese32 = repeat(DReese8, 4);

let GrowlBar = cycle(R8, [F#2, F#2, C#3, F#2, A2, F#2, C#3, E2], 100);

// --- harmony: 7/8 break ----------------------------------------------------
let Pad7Fsm = zip(RStack7_5, chordNotes("F#m11", F#2, F#4, 5, 0), 34);
let Pad7Emaj = zip(RStack7_5, chordNotes("Emaj7", E2, E4, 5, 0), 34);
let Pad7Dmaj = zip(RStack7_5, chordNotes("Dmaj9", D2, D4, 5, 0), 34);
let Pad7Cs = zip(RStack7_5, chordNotes("C#7b9", C#2, C#4, 5, 0), 34);
let BreakPad8 = sequence(repeat(Pad7Fsm, 2), repeat(Pad7Emaj, 2),
                         repeat(Pad7Dmaj, 2), repeat(Pad7Cs, 2));
let BreakPad16 = sequence(BreakPad8, BreakPad8);

let Choir7Fsm = zip(RStack7_4, chordNotes("F#m11", F#3, F#5, 4, 0), 32);
let Choir7Emaj = zip(RStack7_4, chordNotes("Emaj7", E3, E5, 4, 0), 32);
let Choir7Dmaj = zip(RStack7_4, chordNotes("Dmaj9", D3, D5, 4, 0), 32);
let Choir7Cs = zip(RStack7_4, chordNotes("C#7b9", C#3, C#5, 4, 0), 32);
let BreakChoir8 = sequence(repeat(Choir7Fsm, 2), repeat(Choir7Emaj, 2),
                           repeat(Choir7Dmaj, 2), repeat(Choir7Cs, 2));
let BreakChoir16 = sequence(BreakChoir8, BreakChoir8);

let Bass7Fsm = cycle(R7Bass, chordNotes("F#m11", F#2, F#3, 2, 0), 90);
let Bass7Emaj = cycle(R7Bass, chordNotes("Emaj7", E2, E3, 2, 0), 90);
let Bass7Dmaj = cycle(R7Bass, chordNotes("Dmaj9", D2, D3, 2, 0), 90);
let Bass7Cs = cycle(R7Bass, chordNotes("C#7b9", C#2, C#3, 2, 0), 90);
let BreakBass8 = sequence(repeat(Bass7Fsm, 2), repeat(Bass7Emaj, 2),
                          repeat(Bass7Dmaj, 2), repeat(Bass7Cs, 2));
let BreakBass16 = sequence(BreakBass8, BreakBass8);

let Piano7Fsm = cycle(R7, chordNotes("F#m11", F#3, F#5, 4, 0), 68);
let Piano7Emaj = cycle(R7, chordNotes("Emaj7", E3, E5, 4, 0), 68);
let Piano7Dmaj = cycle(R7, chordNotes("Dmaj9", D3, D5, 4, 0), 68);
let Piano7Cs = cycle(R7, chordNotes("C#7b9", C#3, C#5, 4, 0), 68);

// --- harmony: G# minor final lift (+2 st of the main cycle) ----------------
let LiftPadGsm = zip(RStack5, chordNotes("G#m9", G#2, G#4, 5, 0), 36);
let LiftPadEmaj = zip(RStack5, chordNotes("Emaj9", E2, E4, 5, 0), 36);
let LiftPadB6 = zip(RStack5, chordNotes("B6", B2, B4, 5, 1), 36);
let LiftPadFs6 = zip(RStack5, chordNotes("F#6", F#2, F#4, 5, 0), 36);
let LiftPadCsm = zip(RStack5, chordNotes("C#m9", C#2, C#4, 5, 0), 36);
let LiftPadDs = zip(RStack5, chordNotes("D#7b9", D#2, D#4, 5, 0), 36);
let LiftPadEmaj711 = zip(RStack5, chordNotes("Emaj7#11", E2, E4, 5, 0), 36);
let LiftPadFs6b = zip(RStack5, chordNotes("F#6", F#2, F#4, 5, 1), 36);
let LiftCycle8 = sequence(LiftPadGsm, LiftPadEmaj, LiftPadB6, LiftPadFs6,
                          LiftPadCsm, LiftPadDs, LiftPadEmaj711, LiftPadFs6);
let LiftTag8 = sequence(LiftPadEmaj, LiftPadFs6, LiftPadGsm, LiftPadDs,
                        LiftPadEmaj, LiftPadFs6, LiftPadGsm, LiftPadGsm);
let LiftPad16 = sequence(LiftCycle8, LiftTag8);

let LiftChoirGsm = zip(RStack4, chordNotes("G#m9", G#3, G#5, 4, 0), 34);
let LiftChoirEmaj = zip(RStack4, chordNotes("Emaj9", E3, E5, 4, 0), 34);
let LiftChoirB6 = zip(RStack4, chordNotes("B6", B3, B5, 4, 1), 34);
let LiftChoirFs6 = zip(RStack4, chordNotes("F#6", F#3, F#5, 4, 0), 34);
let LiftChoirCsm = zip(RStack4, chordNotes("C#m9", C#3, C#5, 4, 0), 34);
let LiftChoirDs = zip(RStack4, chordNotes("D#7b9", D#3, D#5, 4, 0), 34);
let LiftChoirEmaj711 = zip(RStack4, chordNotes("Emaj7#11", E3, E5, 4, 0), 34);
let LiftChoir8 = sequence(LiftChoirGsm, LiftChoirEmaj, LiftChoirB6, LiftChoirFs6,
                          LiftChoirCsm, LiftChoirDs, LiftChoirEmaj711, LiftChoirFs6);
let LiftChoirTag8 = sequence(LiftChoirEmaj, LiftChoirFs6, LiftChoirGsm, LiftChoirDs,
                            LiftChoirEmaj, LiftChoirFs6, LiftChoirGsm, LiftChoirGsm);
let LiftChoir16 = sequence(LiftChoir8, LiftChoirTag8);

let LiftStrGsm = zip(RStack4, chordNotes("G#m9", G#2, G#4, 4, 0), 32);
let LiftStrEmaj = zip(RStack4, chordNotes("Emaj9", E2, E4, 4, 0), 32);
let LiftStrB6 = zip(RStack4, chordNotes("B6", B2, B4, 4, 1), 32);
let LiftStrFs6 = zip(RStack4, chordNotes("F#6", F#2, F#4, 4, 0), 32);
let LiftStrCsm = zip(RStack4, chordNotes("C#m9", C#2, C#4, 4, 0), 32);
let LiftStrDs = zip(RStack4, chordNotes("D#7b9", D#2, D#4, 4, 0), 32);
let LiftStrEmaj711 = zip(RStack4, chordNotes("Emaj7#11", E2, E4, 4, 0), 32);
let LiftStr8 = sequence(LiftStrGsm, LiftStrEmaj, LiftStrB6, LiftStrFs6,
                        LiftStrCsm, LiftStrDs, LiftStrEmaj711, LiftStrFs6);
let LiftStrTag8 = sequence(LiftStrEmaj, LiftStrFs6, LiftStrGsm, LiftStrDs,
                           LiftStrEmaj, LiftStrFs6, LiftStrGsm, LiftStrGsm);
let LiftStr16 = sequence(LiftStr8, LiftStrTag8);

let LiftPianoGsm = cycle(R16, chordNotes("G#m9", G#3, G#5, 6, 1), 74);
let LiftPianoEmaj = cycle(R16, chordNotes("Emaj9", E3, E5, 6, 1), 74);
let LiftPianoB6 = cycle(R16, chordNotes("B6", B3, B5, 6, 0), 74);
let LiftPianoFs6 = cycle(R16, chordNotes("F#6", F#3, F#5, 6, 1), 74);
let LiftPianoCsm = cycle(R16, chordNotes("C#m9", C#3, C#5, 6, 1), 74);
let LiftPianoDs = cycle(R16, chordNotes("D#7b9", D#3, D#5, 6, 1), 74);
let LiftPianoEmaj711 = cycle(R16, chordNotes("Emaj7#11", E3, E5, 6, 1), 74);
let LiftPiano8 = sequence(LiftPianoGsm, LiftPianoEmaj, LiftPianoB6, LiftPianoFs6,
                          LiftPianoCsm, LiftPianoDs, LiftPianoEmaj711, LiftPianoFs6);
let LiftPianoTag8 = sequence(LiftPianoEmaj, LiftPianoFs6, LiftPianoGsm, LiftPianoDs,
                             LiftPianoEmaj, LiftPianoFs6, LiftPianoGsm, LiftPianoGsm);
let LiftPiano16 = sequence(LiftPiano8, LiftPianoTag8);

let LiftFeltGsm = cycle(RStab3, chordNotes("G#m9", G#3, G#5, 4, 0), 70);
let LiftFeltEmaj = cycle(RStab3, chordNotes("Emaj9", E3, E5, 4, 0), 70);
let LiftFeltB6 = cycle(RStab3, chordNotes("B6", B3, B5, 4, 1), 70);
let LiftFeltFs6 = cycle(RStab3, chordNotes("F#6", F#3, F#5, 4, 0), 70);
let LiftFeltCsm = cycle(RStab3, chordNotes("C#m9", C#3, C#5, 4, 0), 70);
let LiftFeltDs = cycle(RStab3, chordNotes("D#7b9", D#3, D#5, 4, 0), 70);
let LiftFeltEmaj711 = cycle(RStab3, chordNotes("Emaj7#11", E3, E5, 4, 0), 70);
let LiftFelt8 = sequence(LiftFeltGsm, LiftFeltEmaj, LiftFeltB6, LiftFeltFs6,
                         LiftFeltCsm, LiftFeltDs, LiftFeltEmaj711, LiftFeltFs6);
let LiftFelt16 = repeat(LiftFelt8, 2);

let LiftBassGsm = cycle(R8, [G#1, G#1, D#2, G#1, B1, G#1, D#2, F#2], 112);
let LiftBassEmaj = cycle(R8, [E1, E1, B1, E1, G#2, E1, B1, D#2], 112);
let LiftBassB6 = cycle(R8, [B1, B1, F#2, B1, D#2, B1, F#2, G#2], 112);
let LiftBassFs6 = cycle(R8, [F#1, F#1, C#2, F#1, A#1, F#1, C#2, D#2], 112);
let LiftBassCsm = cycle(R8, [C#2, C#2, G#2, C#2, E2, C#2, G#2, B2], 112);
let LiftBassDs = cycle(R8, [D#2, D#2, A#1, D#2, C#2, D#2, A#1, E2], 112);
let LiftBassEmaj711 = cycle(R8, [E1, E1, B1, E1, G#2, E1, B1, D#2], 112);
let LiftBass8 = sequence(LiftBassGsm, LiftBassEmaj, LiftBassB6, LiftBassFs6,
                         LiftBassCsm, LiftBassDs, LiftBassEmaj711, LiftBassFs6);
let LiftBassTag8 = sequence(LiftBassEmaj, LiftBassFs6, LiftBassGsm, LiftBassDs,
                            LiftBassEmaj, LiftBassFs6, LiftBassGsm, LiftBassGsm);
let LiftBass16 = sequence(LiftBass8, LiftBassTag8);

// --- themes ---------------------------------------------------------------
// Theme A: longing. 3/8 + 1/8 + 1/4 cell, descending major sixth at the turn,
// question ends on the fifth (C#5). Range G#4..F#5, 15.6% rests.
let ThemeA = notes span 4 bars {
  C#5 @ 0 for 3/8 vel 96,
  E5 @ 3/8 for 1/8 vel 89,
  F#5 @ 1/2 for 1/4 vel 94,
  A4 @ 9/8 for 1/4 vel 90,
  B4 @ 11/8 for 1/8 vel 86,
  C#5 @ 3/2 for 1/4 vel 92,
  E5 @ 2 for 1/4 vel 98,
  F#5 @ 9/4 for 1/8 vel 94,
  E5 @ 19/8 for 1/8 vel 88,
  C#5 @ 5/2 for 1/2 vel 92,
  B4 @ 3 for 1/4 vel 88,
  G#4 @ 13/4 for 1/4 vel 84,
  C#5 @ 7/2 for 1/2 vel 96
};

// Theme A answer: starts with the same tail rhythm, resolves down to F#4.
let ThemeAAnswer = notes span 4 bars {
  D5 @ 1/8 for 1/4 vel 90,
  E5 @ 3/8 for 1/8 vel 86,
  F#5 @ 1/2 for 1/4 vel 94,
  D5 @ 1 for 1/4 vel 92,
  C#5 @ 5/4 for 1/8 vel 96,
  B4 @ 11/8 for 1/8 vel 90,
  G#4 @ 3/2 for 1/4 vel 86,
  A4 @ 2 for 1/4 vel 88,
  B4 @ 9/4 for 1/8 vel 90,
  C#5 @ 19/8 for 1/8 vel 92,
  E5 @ 5/2 for 1/2 vel 96,
  B4 @ 3 for 1/4 vel 92,
  G#4 @ 13/4 for 1/4 vel 86,
  F#4 @ 7/2 for 1/2 vel 90
};

// Theme B: the drop hook. Minor sixth leap in bar 1, peak B5 at 75%.
let ThemeB = notes span 4 bars {
  C#5 @ 0 for 1/4 vel 112,
  A5 @ 1/4 for 1/4 vel 108,
  G#5 @ 1/2 for 1/8 vel 104,
  F#5 @ 5/8 for 1/8 vel 100,
  E5 @ 3/4 for 1/4 vel 104,
  F#5 @ 1 for 1/4 vel 108,
  E5 @ 5/4 for 1/8 vel 102,
  D5 @ 11/8 for 1/8 vel 100,
  C#5 @ 3/2 for 1/4 vel 106,
  E5 @ 2 for 1/4 vel 108,
  F#5 @ 9/4 for 1/4 vel 110,
  A5 @ 5/2 for 1/2 vel 114,
  B5 @ 3 for 1/4 vel 118,
  A5 @ 13/4 for 1/8 vel 110,
  G#5 @ 27/8 for 1/8 vel 106,
  E5 @ 7/2 for 1/4 vel 104
};

// Theme B2: the drop's second-half hook, written for Bm9 | C#7b9 | Dmaj7#11 | E6
// so it can answer ThemeB inside the eight-bar cycle instead of only looping it.
let ThemeB2 = notes span 4 bars {
  B4 @ 0 for 1/4 vel 106,
  D5 @ 1/4 for 1/8 vel 100,
  F#5 @ 3/8 for 1/8 vel 104,
  A5 @ 1/2 for 1/2 vel 110,
  G#5 @ 1 for 1/4 vel 108,
  F5 @ 5/4 for 1/8 vel 100,
  D5 @ 11/8 for 1/8 vel 98,
  B4 @ 3/2 for 1/2 vel 102,
  C#5 @ 2 for 1/4 vel 104,
  E5 @ 9/4 for 1/8 vel 100,
  F#5 @ 19/8 for 1/8 vel 102,
  A5 @ 5/2 for 1/2 vel 108,
  B5 @ 3 for 1/4 vel 116,
  A5 @ 13/4 for 1/8 vel 108,
  F#5 @ 27/8 for 1/8 vel 104,
  E5 @ 7/2 for 1/4 vel 100
};

// Theme B answer: piano/strings reply in the middle register, loop on the 5th.
let ThemeBAnswer = notes span 4 bars {
  D5 @ 0 for 1/4 vel 96,
  F#5 @ 1/4 for 1/8 vel 92,
  A5 @ 3/8 for 1/8 vel 94,
  B5 @ 1/2 for 1/2 vel 100,
  A5 @ 1 for 1/4 vel 96,
  G#5 @ 5/4 for 1/8 vel 92,
  F5 @ 11/8 for 1/8 vel 88,
  D5 @ 3/2 for 1/2 vel 94,
  C#5 @ 2 for 1/4 vel 94,
  D5 @ 9/4 for 1/8 vel 90,
  E5 @ 19/8 for 1/8 vel 92,
  F#5 @ 5/2 for 1/2 vel 98,
  E5 @ 3 for 1/4 vel 94,
  D5 @ 13/4 for 1/4 vel 88,
  B4 @ 7/2 for 1/2 vel 86
};

// Theme C: the 7/8 break. 3+2+2, stepwise descent; the final statement
let ThemeC = notes span 7/2 whole {
  F#4 @ 0 for 3/8 vel 92,
  A4 @ 3/8 for 2/8 vel 88,
  C#5 @ 5/8 for 2/8 vel 90,
  E5 @ 7/8 for 3/8 vel 94,
  D5 @ 10/8 for 2/8 vel 90,
  C#5 @ 12/8 for 2/8 vel 88,
  B4 @ 14/8 for 3/8 vel 90,
  A4 @ 17/8 for 2/8 vel 86,
  G#4 @ 19/8 for 2/8 vel 84,
  C#5 @ 21/8 for 7/8 vel 88
};

let ThemeCLast = notes span 7/2 whole {
  A4 @ 0 for 3/8 vel 90,
  C#5 @ 3/8 for 2/8 vel 92,
  E5 @ 5/8 for 2/8 vel 94,
  F#5 @ 7/8 for 3/8 vel 96,
  E5 @ 10/8 for 2/8 vel 92,
  D5 @ 12/8 for 2/8 vel 90,
  C#5 @ 14/8 for 3/8 vel 92,
  B4 @ 17/8 for 2/8 vel 88,
  A4 @ 19/8 for 2/8 vel 86,
  D5 @ 21/8 for 7/8 vel 90
};
let ThemeC2 = notes span 7/2 whole {
  A4 @ 0 for 3/8 vel 90,
  C#5 @ 3/8 for 2/8 vel 92,
  E5 @ 5/8 for 2/8 vel 94,
  F#5 @ 7/8 for 3/8 vel 96,
  E5 @ 10/8 for 2/8 vel 92,
  D5 @ 12/8 for 2/8 vel 90,
  C#5 @ 14/8 for 3/8 vel 92,
  B4 @ 17/8 for 2/8 vel 88,
  A4 @ 19/8 for 2/8 vel 86,
  G#4 @ 21/8 for 7/8 vel 84
};

// Theme D: the final melody in G# minor. Dotted 3/8+1/8+1/4 cell, peak D#6 at 62.5%.
let ThemeD = notes span 4 bars {
  D#5 @ 0 for 3/8 vel 100,
  F#5 @ 3/8 for 1/8 vel 96,
  G#5 @ 1/2 for 1/4 vel 104,
  B4 @ 1 for 3/8 vel 94,
  D#5 @ 11/8 for 1/8 vel 96,
  E5 @ 3/2 for 1/4 vel 100,
  G#5 @ 2 for 3/8 vel 106,
  B5 @ 19/8 for 1/8 vel 104,
  D#6 @ 5/2 for 1/2 vel 112,
  C#6 @ 3 for 3/8 vel 110,
  A#5 @ 27/8 for 1/8 vel 104,
  D#5 @ 7/2 for 1/2 vel 100
};

// Final tag: the last four bars of the lift, broad cadence in G# minor.
let FinalTag = notes span 4 bars {
  B5 @ 0 for 1/1 whole vel 108,
  C#6 @ 1 for 1/1 whole vel 110,
  D#6 @ 2 for 1/1 whole vel 114,
  G#5 @ 3 for 1/1 whole vel 104
};

// Counterline: half notes, contrary motion to the hook, low strings.
let Counter8 = notes span 8 bars {
  A3 @ 0 for 1/2 vel 64,
  C#4 @ 1/2 for 1/2 vel 62,
  A3 @ 1 for 1/2 vel 62,
  F#3 @ 3/2 for 1/2 vel 60,
  E4 @ 2 for 1/2 vel 64,
  C#4 @ 5/2 for 1/2 vel 62,
  B3 @ 3 for 1/2 vel 62,
  G#3 @ 7/2 for 1/2 vel 60,
  F#3 @ 4 for 1/2 vel 62,
  D4 @ 9/2 for 1/2 vel 62,
  F3 @ 5 for 1/2 vel 60,
  D4 @ 11/2 for 1/2 vel 62,
  A3 @ 6 for 1/2 vel 64,
  C#4 @ 13/2 for 1/2 vel 62,
  B3 @ 7 for 1/2 vel 62,
  E3 @ 15/2 for 1/2 vel 60
};

// Short versions reused by the 4-bar and 12-bar sections.
let ThemeAHead = notes span 2 bars {
  C#5 @ 0 for 3/8 vel 92,
  E5 @ 3/8 for 1/8 vel 86,
  F#5 @ 1/2 for 1/4 vel 92,
  A4 @ 9/8 for 1/4 vel 88,
  B4 @ 11/8 for 1/8 vel 84,
  C#5 @ 3/2 for 1/4 vel 90
};

let IntroHalo = notes span 12 bars {
  C#6 @ 0 for 1 bars vel 48,
  G#5 @ 2 for 1/2 vel 44,
  C#6 @ 4 for 2 bars vel 58,
  G#5 @ 6 for 1/2 vel 54,
  F#5 @ 7 for 2 bars vel 56,
  A5 @ 9 for 1 bars vel 52,
  G#5 @ 10 for 1 bars vel 50
};

let GlassMotif = notes span 12 bars {
  F#6 @ 1 for 1/4 vel 44,
  C#6 @ 2 for 1/4 vel 42,
  A5 @ 5 for 1/4 vel 40,
  E6 @ 7 for 1/4 vel 42,
  C#6 @ 9 for 1/4 vel 40,
  G#5 @ 11 for 1/4 vel 38
};

// --- drums: 4/4 ------------------------------------------------------------
let KickV = notes span 1 bars {
  C2 @ 0 for 1/16 vel 120,
  C2 @ 1/2 for 1/16 vel 104
};
let KickD = notes span 1 bars {
  C2 @ 0 for 1/16 vel 124,
  C2 @ 5/8 for 1/16 vel 112,
  C2 @ 7/8 for 1/16 vel 98
};
let KickD2 = notes span 1 bars {
  C2 @ 0 for 1/16 vel 122,
  C2 @ 3/8 for 1/16 vel 98,
  C2 @ 1/2 for 1/16 vel 116,
  C2 @ 3/4 for 1/16 vel 104
};
let KickFill = notes span 1 bars {
  C2 @ 0 for 1/16 vel 124,
  C2 @ 3/8 for 1/16 vel 102,
  C2 @ 1/2 for 1/16 vel 118,
  C2 @ 5/8 for 1/16 vel 108,
  C2 @ 3/4 for 1/16 vel 114,
  C2 @ 7/8 for 1/16 vel 120
};
let Kick4 = sequence(KickD, KickD2, KickD, KickFill);
let Kick8 = repeat(Kick4, 2);
let Kick16 = repeat(Kick4, 4);
let Kick32 = repeat(Kick4, 8);
let KickV4 = sequence(KickV, KickV, KickV, KickFill);
let KickV8 = repeat(KickV4, 2);
let KickV16 = repeat(KickV4, 4);
let KickV12 = sequence(KickV4, KickV4, KickV4);

let ClickD = transpose(KickD, 24 st);
let Click4 = sequence(ClickD, ClickD, ClickD, ClickD);
let Click16 = repeat(Click4, 4);
let Click32 = repeat(Click4, 8);

let SnareV = notes span 1 bars {
  D2 @ 1/2 for 1/16 vel 110,
  D2 @ 7/8 for 1/32 vel 42
};
let SnareD = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 112,
  D2 @ 3/4 for 1/16 vel 108,
  D2 @ 7/8 for 1/32 vel 46
};
let SnareD2 = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 114,
  D2 @ 5/8 for 1/32 vel 58,
  D2 @ 3/4 for 1/16 vel 108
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
let Snare4 = sequence(SnareD, SnareD2, SnareD, SnareFill);
let Snare8 = repeat(Snare4, 2);
let Snare16 = repeat(Snare4, 4);
let Snare32 = repeat(Snare4, 8);
let SnareV4 = sequence(SnareV, SnareV, SnareV, SnareFill);
let SnareV8 = repeat(SnareV4, 2);
let SnareV16 = repeat(SnareV4, 4);
let SnareV12 = sequence(SnareV4, SnareV4, SnareV4);

let HatD = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 40, F#5 @ 1/16 for 1/16 vel 28,
  F#5 @ 1/8 for 1/16 vel 36, F#5 @ 3/16 for 1/16 vel 26,
  F#5 @ 1/4 for 1/16 vel 40, F#5 @ 5/16 for 1/16 vel 28,
  F#5 @ 3/8 for 1/16 vel 36, F#5 @ 7/16 for 1/16 vel 26,
  F#5 @ 1/2 for 1/16 vel 42, F#5 @ 9/16 for 1/16 vel 28,
  F#5 @ 5/8 for 1/16 vel 36, F#5 @ 11/16 for 1/16 vel 26,
  F#5 @ 3/4 for 1/16 vel 40, F#5 @ 13/16 for 1/16 vel 28,
  F#5 @ 7/8 for 1/16 vel 36, F#5 @ 15/16 for 1/16 vel 26
};
let HatD2 = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 36, F#5 @ 1/8 for 1/16 vel 30,
  F#5 @ 1/4 for 1/16 vel 38, F#5 @ 3/8 for 1/16 vel 30,
  F#5 @ 1/2 for 1/16 vel 40, F#5 @ 5/8 for 1/16 vel 30,
  F#5 @ 3/4 for 1/16 vel 38, F#5 @ 7/8 for 1/16 vel 30
};
let Hat4 = sequence(HatD, HatD2, HatD, HatD2);
let Hat8 = repeat(Hat4, 2);
let Hat16 = repeat(Hat4, 4);
let Hat32 = repeat(Hat4, 8);
let HatV = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 34, F#5 @ 1/8 for 1/16 vel 26,
  F#5 @ 1/4 for 1/16 vel 36, F#5 @ 3/8 for 1/16 vel 26,
  F#5 @ 1/2 for 1/16 vel 34, F#5 @ 5/8 for 1/16 vel 26,
  F#5 @ 3/4 for 1/16 vel 36, F#5 @ 7/8 for 1/16 vel 26
};
let HatV4 = repeat(HatV, 4);
let HatV8 = repeat(HatV, 8);

let OpenD = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 44,
  D6 @ 3/8 for 1/16 vel 42,
  D6 @ 5/8 for 1/16 vel 46,
  D6 @ 7/8 for 1/16 vel 42
};
let Open4 = repeat(OpenD, 4);
let Open8 = repeat(Open4, 2);
let Open16 = repeat(Open4, 4);

let RideD = notes span 1 bars {
  A5 @ 0 for 1/16 vel 38,
  A5 @ 1/8 for 1/16 vel 32,
  A5 @ 1/4 for 1/16 vel 38,
  A5 @ 3/8 for 1/16 vel 32,
  A5 @ 1/2 for 1/16 vel 40,
  A5 @ 5/8 for 1/16 vel 32,
  A5 @ 3/4 for 1/16 vel 38,
  A5 @ 7/8 for 1/16 vel 32
};
let Ride8 = repeat(RideD, 8);
let Ride16 = repeat(RideD, 16);

let ClapD = notes span 1 bars {
  D3 @ 1/4 for 1/16 vel 88,
  D3 @ 3/4 for 1/16 vel 86
};
let Clap4 = repeat(ClapD, 4);
let Clap8 = repeat(ClapD, 8);
let Clap16 = repeat(Clap4, 4);
let Clap32 = repeat(Clap4, 8);

let Crash4 = notes span 4 bars { C6 @ 0 for 1/2 vel 66 };
let Crash8 = repeat(Crash4, 2);
let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 126 };
let Riser2 = notes span 2 bars { C6 @ 0 for 2 bars vel 54 };
let Riser4 = notes span 4 bars { C6 @ 0 for 4 bars vel 56 };
let Riser3 = notes span 3 bars { C6 @ 0 for 3 bars vel 54 };

let Roll1 = notes span 1 bars {
  D2 @ 0 for 1/16 vel 46, D2 @ 1/16 for 1/16 vel 50,
  D2 @ 1/8 for 1/16 vel 54, D2 @ 3/16 for 1/16 vel 58,
  D2 @ 1/4 for 1/16 vel 62, D2 @ 5/16 for 1/16 vel 66,
  D2 @ 3/8 for 1/16 vel 70, D2 @ 7/16 for 1/16 vel 74,
  D2 @ 1/2 for 1/16 vel 78, D2 @ 9/16 for 1/16 vel 82,
  D2 @ 5/8 for 1/16 vel 86, D2 @ 11/16 for 1/16 vel 90,
  D2 @ 3/4 for 1/16 vel 94, D2 @ 13/16 for 1/16 vel 98,
  D2 @ 7/8 for 1/16 vel 102, D2 @ 15/16 for 1/16 vel 106
};
let Roll2 = repeat(Roll1, 2);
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
let Tom2 = repeat(TomFill, 2);

// --- drums: 7/8 ------------------------------------------------------------
let Kick7 = notes span 7/8 whole {
  C2 @ 0 for 1/16 vel 104,
  C2 @ 3/8 for 1/16 vel 82
};
let Rim7 = notes span 7/8 whole {
  D3 @ 5/8 for 1/16 vel 88,
  D3 @ 2/8 for 1/16 vel 38
};
let Hat7 = notes span 7/8 whole {
  F#5 @ 0 for 1/16 vel 30,
  F#5 @ 2/8 for 1/16 vel 22,
  F#5 @ 4/8 for 1/16 vel 26,
  F#5 @ 6/8 for 1/16 vel 22
};
let Tom7 = notes span 7/8 whole {
  A1 @ 3/8 for 1/16 vel 78,
  G1 @ 5/8 for 1/16 vel 92
};
let Impact7 = notes span 7/8 whole { C2 @ 0 for 1/2 vel 100 };
let Riser7 = notes span 7/2 whole { C6 @ 0 for 7/2 whole vel 54 };

// --- long spans ------------------------------------------------------------
let Drone12 = notes span 12 bars {
  F#1 @ 0 for 12 bars vel 28,
  C#2 @ 0 for 12 bars vel 22
};
let Drone7 = notes span 14 whole {
  F#2 @ 0 for 14 whole vel 24,
  C#3 @ 0 for 14 whole vel 18
};
let OutroPad12 = sequence(PadFsm, PadDmaj, PadA6, PadEsl, PadBm, PadDmaj,
                          repeat(PadFsm, 6));
let OutroChoir12 = sequence(ChoirFsm, ChoirDmaj, ChoirA6, ChoirEsl, ChoirBm,
                            ChoirDmaj, repeat(ChoirFsm, 6));
let OutroStr12 = sequence(StrFsm, StrDmaj, StrA6, StrEsl, StrBm, StrDmaj,
                          repeat(StrFsm, 6));
let OutroBass12 = notes span 12 bars {
  F#1 @ 0 for 3 bars vel 66,
  D2 @ 3 for 2 bars vel 60,
  A1 @ 5 for 1 bars vel 56,
  E2 @ 6 for 1 bars vel 54,
  F#1 @ 7 for 5 bars vel 62
};
let FinalHaloTag = notes span 4 bars {
  B5 @ 0 for 1/1 whole vel 58,
  C#6 @ 1 for 1/1 whole vel 60,
  D#6 @ 2 for 1/1 whole vel 62,
  A#5 @ 3 for 1/1 whole vel 56
};
let OutroHalo = notes span 4 bars {
  G#5 @ 0 for 4 bars vel 52,
  C#5 @ 0 for 4 bars vel 44
};

// --- derived material ------------------------------------------------------
let ThemeAOct = transpose(ThemeA, 12 st);
let ThemeBOct = transpose(ThemeB, 12 st);
let ThemeBAnswerOct = transpose(ThemeBAnswer, 12 st);
let ThemeB2Oct = transpose(ThemeB2, 12 st);
let ThemeAHeadOct = transpose(ThemeAHead, 12 st);
let FinalLead2 = transpose(ThemeB2, 2 st);
let ThemeDOct = transpose(ThemeD, 12 st);
let FinalLead = transpose(ThemeB, 2 st);
let FinalLeadOct = transpose(FinalLead, 12 st);
let FinalCounter8 = transpose(Counter8, 2 st);
let LiftArp16 = transpose(Arp16, 2 st);
let LiftHigh16 = transpose(High16, 2 st);
let LiftReese16 = repeat(transpose(DReese8, 2 st), 2);

let Counter4 = notes span 4 bars {
  A3 @ 0 for 1/2 vel 62,
  C#4 @ 1/2 for 1/2 vel 60,
  A3 @ 1 for 1/2 vel 60,
  F#3 @ 3/2 for 1/2 vel 58,
  E4 @ 2 for 1/2 vel 62,
  C#4 @ 5/2 for 1/2 vel 60,
  B3 @ 3 for 1/2 vel 60,
  G#3 @ 7/2 for 1/2 vel 58
};

let FinalCounter4 = notes span 4 bars {
  B3 @ 0 for 1/2 vel 62,
  D#4 @ 1/2 for 1/2 vel 60,
  B3 @ 1 for 1/2 vel 60,
  G#3 @ 3/2 for 1/2 vel 58,
  F#4 @ 2 for 1/2 vel 62,
  D#4 @ 5/2 for 1/2 vel 60,
  C#4 @ 3 for 1/2 vel 60,
  A#3 @ 7/2 for 1/2 vel 58
};

let FinalChord = notes span 2 bars {
  F#2 @ 0 for 2 bars vel 80,
  C#3 @ 0 for 2 bars vel 72,
  A3 @ 0 for 2 bars vel 66,
  F#4 @ 0 for 2 bars vel 64,
  G#4 @ 0 for 2 bars vel 60,
  C#5 @ 0 for 2 bars vel 62
};

let BridgeHalo = notes span 4 bars {
  C#6 @ 0 for 1 bars vel 52,
  A5 @ 1 for 1 bars vel 50,
  F#5 @ 2 for 1 bars vel 48,
  E5 @ 3 for 1 bars vel 46
};

let Hat12 = sequence(Hat4, Hat4, Hat4);

// Build: seven bars of material, then a deliberate one-bar hole before Drop2.
let BuildPad7 = sequence(PadFsm, PadDmaj, PadA6, PadEsl, PadBm, PadCs, PadDmaj711);
let BuildChoir7 = sequence(ChoirFsm, ChoirDmaj, ChoirA6, ChoirEsl, ChoirBm,
                           ChoirCs, ChoirDmaj711);
let BuildStr7 = sequence(StrFsm, StrDmaj, StrA6, StrEsl, StrBm, StrCs,
                         StrDmaj711);
let BuildArp7 = sequence(ArpFsm, ArpDmaj, ArpA6, ArpEsl, ArpBm, ArpCs,
                         ArpDmaj711);
let BuildFelt7 = sequence(FeltFsm, FeltDmaj, FeltA6, FeltEsl, FeltBm, FeltCs,
                          FeltDmaj711);
let BuildHigh7 = sequence(HighFsm, HighDmaj, HighA6, HighEsl, HighBm, HighCs,
                          HighDmaj711);
let BuildPiano7 = sequence(PianoFsm, PianoDmaj, PianoA6, PianoEsl, PianoBm,
                           PianoCs, PianoDmaj711);
let BuildKick7 = sequence(KickD, KickD2, KickD, KickFill, KickD, KickD2, KickD);
let BuildSnare7 = sequence(SnareD, SnareD2, SnareD, SnareFill, SnareD, SnareD2,
                           SnareD);
let BuildSnare3 = sequence(SnareD, SnareD2, SnareD);
let BuildHat7 = sequence(HatD, HatD2, HatD, HatD2, HatD, HatD2, HatD);
let BuildVeil7 = sequence(VeilFsm, VeilDmaj, VeilA6, VeilEsl, VeilBm, VeilCs,
                          VeilDmaj711);
let BuildBass7 = sequence(BassFsm, BassDmaj, BassA6, BassEsl, BassBm, BassCs,
                          BassDmaj711);

// --- extra processors ------------------------------------------------------
processor Lead2Drive = drive {
  drive = 5 dB;
  tone = 0.6;
  mix = 0.6;
};
processor EmberDrive = drive {
  drive = 4.5 dB;
  tone = 0.52;
  mix = 0.55;
};
processor ArpFlanger = flanger {
  rate = 0.22 Hz;
  depth = 0.68;
  feedback = 0.4;
  mix = 0.28;
};
processor ArpCrush = bitcrusher {
  bits = 12;
  downsample = 2;
  mix = 0.1;
};
processor BoxHp = biquad {
  mode = highpass;
  frequency = 720 Hz;
  q = 0.7;
};
processor GrowlComp = compressor {
  threshold = -20 dB;
  ratio = 3.5;
  attack = 6 ms;
  release = 90 ms;
  makeup = 2 dB;
};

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
  gain = -15 dB;
  insert ClickHp;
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
track Rim {
  asset = SnareSample;
  role = percussion;
  gain = -13 dB;
  pan = 0.12;
  insert HatHp;
  send 0.18 to Space;
}

track Sub {
  asset = AbyssInst;
  role = bass;
  gain = -6.5 dB;
  insert BassComp;
  sidechain BassComp from Kick;
}
track Reese {
  asset = RiftInst;
  role = bass;
  gain = -9 dB;
  insert BassDrive;
  insert BassComp2;
  sidechain BassComp2 from Kick;
}
track Growl {
  asset = MawInst;
  role = bass;
  gain = -15 dB;
  insert GrowlDrive;
  insert GrowlFilter;
  insert GrowlComp;
  sidechain GrowlComp from Kick;
}

track Piano {
  asset = ConcertPianoInst;
  role = melodic;
  gain = -6 dB;
  insert PianoHp;
  insert PianoEq;
  insert PianoChorus;
  insert PianoFilter;
  send 0.2 to Space;
  send 0.12 to PlateBus;
}
track PianoHigh {
  asset = ConcertPianoInst;
  role = melodic;
  gain = -13 dB;
  pan = -0.12;
  insert PianoHighHp;
  insert PianoChorus;
  send 0.25 to Space;
}
track Felt {
  asset = FeltPianoInst;
  role = harmony;
  gain = -11 dB;
  pan = 0.06;
  insert PianoChorus;
  send 0.22 to Space;
}
track Stab {
  asset = FeltPianoInst;
  role = harmony;
  gain = -14 dB;
  insert PianoChorus;
  send 0.25 to Space;
}

track Strings {
  asset = StringInst;
  role = harmony;
  gain = -14 dB;
  pan = -0.05;
  insert StringHp;
  insert StringChorus;
  insert StringWidth;
  insert StringDuck;
  sidechain StringDuck from Kick;
  send 0.3 to Space;
}
track Violin {
  asset = ViolinInst;
  role = melodic;
  gain = -8 dB;
  pan = -0.15;
  insert StringHp;
  insert StringChorus;
  send 0.22 to Space;
  send 0.14 to PlateBus;
}
track Cello {
  asset = CelloInst;
  role = harmony;
  gain = -10 dB;
  insert StringHp;
  insert StringChorus;
  send 0.24 to Space;
}

track Lead {
  asset = SeraphInst;
  role = melodic;
  gain = -6 dB;
  insert LeadDrive;
  insert LeadFilter;
  insert LeadWidth;
  send 0.25 to EchoBus;
  send 0.18 to Space;
}
track Lead2 {
  asset = PrismInst;
  role = melodic;
  gain = -9 dB;
  insert Lead2Drive;
  insert Lead2Filter;
  insert LeadWidth;
  send 0.2 to EchoBus;
  send 0.16 to Space;
}
track LeadOct {
  asset = WideSawInst;
  role = harmony;
  gain = -14 dB;
  insert PianoChorus;
  send 0.2 to Space;
}
track EmberLead {
  asset = EmberInst;
  role = melodic;
  gain = -12 dB;
  insert EmberDrive;
  send 0.2 to EchoBus;
  send 0.16 to Space;
}

track Arp {
  asset = CrystalInst;
  role = melodic;
  gain = -11 dB;
  insert ArpFlanger;
  insert ArpCrush;
  send 0.28 to EchoBus;
  send 0.16 to Space;
}
track Pad {
  asset = AuroraInst;
  role = harmony;
  gain = -15 dB;
  insert PadHp;
  insert PadPhaser;
  insert PadWidth;
  insert PadDuck;
  sidechain PadDuck from Kick;
  send 0.36 to Space;
}
track Veil {
  asset = VeilInst;
  role = texture;
  gain = -18 dB;
  insert PadWidth;
  send 0.42 to Space;
}
track Choir {
  asset = ChoirInst;
  role = harmony;
  gain = -16 dB;
  pan = 0.06;
  insert StringWidth;
  send 0.4 to Space;
}
track Nocturne {
  asset = NocturneInst;
  role = texture;
  gain = -14 dB;
  insert PadWidth;
  send 0.45 to Space;
}
track Halo {
  asset = HaloInst;
  role = melodic;
  gain = -10 dB;
  pan = 0.15;
  send 0.24 to EchoBus;
  send 0.3 to Space;
}
track Glass {
  asset = GlassBellInst;
  role = texture;
  gain = -17 dB;
  pan = 0.25;
  send 0.32 to Space;
}
track Box {
  asset = MusicBoxInst;
  role = texture;
  gain = -19 dB;
  pan = -0.2;
  insert BoxHp;
  send 0.3 to Space;
}

// --- sections --------------------------------------------------------------
section Intro(12 bars) {
  clip Pad "Intro Pad" { play Pad12; }
  clip Veil "Intro Veil" { play Veil12; }
  clip Nocturne "Intro Drone" { play Drone12; }
  clip Piano "Intro Piano" at 4 bars { play ThemeA; }
  clip Felt "Intro Felt" at 8 bars { play ThemeAHead; }
  clip Box "Intro Box" at 8 bars { play ThemeAHeadOct; }
  clip Halo "Intro Halo" { play IntroHalo; }
  clip Glass "Intro Glass" { play GlassMotif; }
  clip Kick "Intro Kick" at 8 bars { play KickV4; }
  clip Hats "Intro Hats" at 8 bars { play HatV4; }
  clip Riser "Intro Riser" at 10 bars { play Riser2; }
  clip Impact "Intro Impact" at 11 bars { play Impact1; }
}

section VerseA(16 bars) {
  clip Pad "Verse Pad" { play Pad16; }
  clip Choir "Verse Choir" { play Choir16; }
  clip Strings "Verse Strings" { play Str16; }
  clip Piano "Verse A1" { play sequence(ThemeA, ThemeAAnswer); }
  clip Piano "Verse A2" at 8 bars { play sequence(ThemeA, ThemeAAnswer); }
  clip PianoHigh "Verse High" { play High16; }
  clip Felt "Verse Felt" { play Felt16; }
  clip Stab "Verse Stab A" { play Stab8; }
  clip Stab "Verse Stab B" at 8 bars { play Stab8; }
  clip Arp "Verse Arp" at 8 bars { play Arp8; }
  clip Violin "Verse Violin A" at 4 bars { play ThemeAAnswer; }
  clip Violin "Verse Violin B" at 12 bars { play ThemeAAnswer; }
  clip Cello "Verse Cello A" { play Counter8; }
  clip Cello "Verse Cello B" at 8 bars { play Counter8; }
  clip Halo "Verse Halo" at 8 bars { play ThemeAOct; }
  clip Sub "Verse Sub" { play Bass16; }
  clip Kick "Verse Kick" { play KickV16; }
  clip Snare "Verse Snare" { play SnareV16; }
  clip Hats "Verse Hats" { play Hat16; }
  clip Crash "Verse Crash" { play Crash4; }
}

section Lift(8 bars) {
  clip Pad "Lift Pad" { play Pad8; }
  clip Choir "Lift Choir" { play Choir8; }
  clip Strings "Lift Strings" { play Str8; }
  clip Arp "Lift Arp" { play Arp8; }
  clip PianoHigh "Lift High" { play High8; }
  clip Felt "Lift Felt" { play Felt8; }
  clip Stab "Lift Stab" { play Stab8; }
  clip Piano "Lift Piano" { play ThemeA; }
  clip Violin "Lift Violin" at 4 bars { play ThemeB2; }
  clip Cello "Lift Cello" { play Counter8; }
  clip Halo "Lift Halo" at 4 bars { play ThemeB2Oct; }
  clip Sub "Lift Sub" { play Bass8; }
  clip Kick "Lift Kick" { play Kick8; }
  clip Click "Lift Click" { play Click4; }
  clip Snare "Lift Snare" { play Snare4; }
  clip Snare "Lift Roll" at 4 bars { play Roll4; }
  clip Hats "Lift Hats" { play Hat8; }
  clip Open "Lift Open" { play Open8; }
  clip Clap "Lift Clap" { play Clap4; }
  clip Toms "Lift Toms" at 6 bars { play Tom2; }
  clip Riser "Lift Riser" at 4 bars { play Riser4; }
  clip Crash "Lift Crash" { play Crash4; }
}

section Drop1(32 bars) {
  clip Impact "Drop1 Impact" { play Impact1; }
  clip Crash "Drop1 Crash A" { play Crash8; }
  clip Crash "Drop1 Crash B" at 8 bars { play Crash8; }
  clip Crash "Drop1 Crash C" at 16 bars { play Crash8; }
  clip Crash "Drop1 Crash D" at 24 bars { play Crash8; }
  clip Pad "Drop1 Pad" { play Pad32; }
  clip Choir "Drop1 Choir" { play Choir32; }
  clip Strings "Drop1 Strings" { play Str32; }
  clip Piano "Drop1 Piano" { play Piano32; }
  clip PianoHigh "Drop1 High" { play High32; }
  clip Felt "Drop1 Felt" { play Felt32; }
  clip Arp "Drop1 Arp" at 16 bars { play Arp16; }
  clip Lead "Drop1 Lead A" { play sequence(ThemeB, ThemeB2); }
  clip Lead "Drop1 Lead B" at 8 bars { play sequence(ThemeB, ThemeBAnswer); }
  clip Lead "Drop1 Lead C" at 16 bars { play sequence(ThemeB, ThemeB2); }
  clip Lead "Drop1 Lead D" at 24 bars { play sequence(ThemeB, ThemeBAnswer); }
  clip Violin "Drop1 Violin A" at 8 bars { play ThemeBOct; }
  clip Violin "Drop1 Violin B" at 28 bars { play ThemeBAnswerOct; }
  clip Cello "Drop1 Cello A" { play Counter8; }
  clip Cello "Drop1 Cello B" at 8 bars { play Counter8; }
  clip Cello "Drop1 Cello C" at 16 bars { play Counter8; }
  clip Cello "Drop1 Cello D" at 24 bars { play Counter8; }
  clip Sub "Drop1 Sub" { play DSub32; }
  clip Reese "Drop1 Reese" { play DReese32; }
  clip Kick "Drop1 Kick" { play Kick32; }
  clip Click "Drop1 Click" { play Click32; }
  clip Snare "Drop1 Snare" { play Snare32; }
  clip Clap "Drop1 Clap" { play Clap32; }
  clip Hats "Drop1 Hats" { play Hat32; }
  clip Open "Drop1 Open" { play Open16; }
  clip Ride "Drop1 Ride" at 16 bars { play Ride16; }
  clip Toms "Drop1 Toms" at 30 bars { play Tom2; }
  clip Riser "Drop1 Riser" at 28 bars { play Riser4; }
}

section Break(16 bars) meter 7/8 grouping 3+2+2 {
  clip Pad "Break Pad" { play BreakPad16; }
  clip Choir "Break Choir" { play BreakChoir16; }
  clip Nocturne "Break Drone" { play Drone7; }
  clip Impact "Break Impact" { play Impact7; }
  clip Piano "Break Piano A" { play ThemeC; }
  clip Piano "Break Piano B" at 4 bars { play ThemeC2; }
  clip Piano "Break Piano C" at 8 bars { play ThemeC; }
  clip Piano "Break Piano D" at 12 bars { play ThemeCLast; }
  clip Halo "Break Halo A" { play ThemeC2; }
  clip Halo "Break Halo B" at 8 bars { play ThemeC; }
  clip PianoHigh "Break High A" { play transpose(ThemeC, 12 st); }
  clip PianoHigh "Break High B" at 8 bars { play transpose(ThemeC2, 12 st); }
  clip Violin "Break Violin A" at 4 bars { play ThemeC; }
  clip Violin "Break Violin B" at 12 bars { play ThemeCLast; }
  clip Sub "Break Bass" { play BreakBass16; }
  clip Kick "Break Kick" { play repeat(Kick7, 16); }
  clip Rim "Break Rim" { play repeat(Rim7, 16); }
  clip Hats "Break Hats" { play repeat(Hat7, 16); }
  clip Toms "Break Toms" at 14 bars { play repeat(Tom7, 2); }
  clip Riser "Break Riser" at 12 bars { play Riser7; }
}

section Bridge(12 bars) {
  clip Pad "Bridge Pad" { play Pad12; }
  clip Veil "Bridge Veil" { play Veil12; }
  clip Choir "Bridge Choir" { play Choir12; }
  clip Strings "Bridge Strings" { play Str12; }
  clip Piano "Bridge A" { play ThemeA; }
  clip Piano "Bridge B" at 4 bars { play ThemeAAnswer; }
  clip Piano "Bridge C" at 8 bars { play ThemeA; }
  clip Violin "Bridge Violin" at 8 bars { play ThemeAOct; }
  clip Cello "Bridge Cello A" { play Counter8; }
  clip Cello "Bridge Cello B" at 8 bars { play Counter4; }
  clip Halo "Bridge Halo" at 8 bars { play BridgeHalo; }
  clip Sub "Bridge Sub" { play Bass12; }
  clip Kick "Bridge Kick" { play KickV12; }
  clip Snare "Bridge Snare" { play SnareV12; }
  clip Hats "Bridge Hats" { play Hat12; }
  clip Open "Bridge Open" at 8 bars { play Open4; }
  clip Crash "Bridge Crash" { play Crash4; }
  clip Riser "Bridge Riser" at 10 bars { play Riser2; }
}

section Build(8 bars) {
  clip Pad "Build Pad" { play BuildPad7; }
  clip Veil "Build Veil" { play BuildVeil7; }
  clip Choir "Build Choir" { play BuildChoir7; }
  clip Strings "Build Strings" { play BuildStr7; }
  clip Arp "Build Arp" { play BuildArp7; }
  clip Felt "Build Felt" { play BuildFelt7; }
  clip PianoHigh "Build High" { play BuildHigh7; }
  clip Piano "Build Piano" { play BuildPiano7; }
  clip Sub "Build Sub" { play BuildBass7; }
  clip Kick "Build Kick" { play BuildKick7; }
  clip Snare "Build Snare" { play BuildSnare3; }
  clip Hats "Build Hats" { play BuildHat7; }
  clip Snare "Build Roll" at 3 bars { play Roll4; }
  clip Toms "Build Toms" at 5 bars { play Tom2; }
  clip Riser "Build Riser" at 3 bars { play Riser4; }
  clip Crash "Build Crash" { play Crash4; }
}

section Drop2(32 bars) {
  clip Impact "Drop2 Impact" { play Impact1; }
  clip Crash "Drop2 Crash A" { play Crash8; }
  clip Crash "Drop2 Crash B" at 8 bars { play Crash8; }
  clip Crash "Drop2 Crash C" at 16 bars { play Crash8; }
  clip Crash "Drop2 Crash D" at 24 bars { play Crash8; }
  clip Pad "Drop2 Pad" { play PadD2_32; }
  clip Choir "Drop2 Choir" { play Choir32; }
  clip Strings "Drop2 Strings" { play Str32; }
  clip Piano "Drop2 Piano" { play Piano32; }
  clip PianoHigh "Drop2 High" { play High32; }
  clip Felt "Drop2 Felt" { play Felt32; }
  clip Arp "Drop2 Arp A" at 8 bars { play Arp8; }
  clip Arp "Drop2 Arp B" at 24 bars { play Arp8; }
  clip Lead "Drop2 Lead A" { play sequence(ThemeB, ThemeB2); }
  clip Lead "Drop2 Lead B" at 8 bars { play sequence(ThemeB, ThemeBAnswer); }
  clip Lead "Drop2 Lead C" at 16 bars { play sequence(ThemeB, ThemeBAnswer); }
  clip Lead "Drop2 Lead D" at 24 bars { play sequence(ThemeB, ThemeB2); }
  clip Lead2 "Drop2 Prism A" at 8 bars { play sequence(ThemeBOct, ThemeB2Oct); }
  clip Lead2 "Drop2 Prism B" at 24 bars { play sequence(ThemeBOct, ThemeB2Oct); }
  clip LeadOct "Drop2 Octave" at 16 bars { play transpose(sequence(ThemeB, ThemeB2), 12 st); }
  clip EmberLead "Drop2 Ember" at 20 bars { play ThemeBAnswer; }
  clip Violin "Drop2 Violin A" at 8 bars { play ThemeBOct; }
  clip Violin "Drop2 Violin B" at 28 bars { play ThemeBAnswerOct; }
  clip Cello "Drop2 Cello A" { play Counter8; }
  clip Cello "Drop2 Cello B" at 8 bars { play Counter8; }
  clip Cello "Drop2 Cello C" at 16 bars { play Counter8; }
  clip Cello "Drop2 Cello D" at 24 bars { play Counter8; }
  clip Sub "Drop2 Sub" { play DSub32; }
  clip Reese "Drop2 Reese" { play DReese32; }
  clip Growl "Drop2 Growl" at 16 bars { play repeat(GrowlBar, 8); }
  clip Kick "Drop2 Kick A" { play Kick16; }
  clip Kick "Drop2 Kick B" at 16 bars { play KickV8; }
  clip Kick "Drop2 Kick C" at 24 bars { play Kick8; }
  clip Click "Drop2 Click A" { play Click16; }
  clip Click "Drop2 Click B" at 16 bars { play Click4; }
  clip Click "Drop2 Click C" at 20 bars { play Click4; }
  clip Snare "Drop2 Snare A" { play Snare16; }
  clip Snare "Drop2 Snare B" at 16 bars { play SnareV8; }
  clip Snare "Drop2 Snare C" at 24 bars { play Snare8; }
  clip Clap "Drop2 Clap A" { play Clap16; }
  clip Clap "Drop2 Clap B" at 16 bars { play Clap8; }
  clip Hats "Drop2 Hats A" { play Hat16; }
  clip Hats "Drop2 Hats B" at 16 bars { play Hat8; }
  clip Hats "Drop2 Hats C" at 24 bars { play Hat8; }
  clip Open "Drop2 Open A" { play Open16; }
  clip Open "Drop2 Open B" at 16 bars { play Open8; }
  clip Ride "Drop2 Ride A" at 8 bars { play Ride16; }
  clip Ride "Drop2 Ride B" at 24 bars { play Ride8; }
  clip Toms "Drop2 Toms" at 30 bars { play Tom2; }
  clip Riser "Drop2 Riser" at 28 bars { play Riser4; }
}

section Final(16 bars) {
  clip Impact "Final Impact" { play Impact1; }
  clip Crash "Final Crash A" { play Crash8; }
  clip Crash "Final Crash B" at 8 bars { play Crash8; }
  clip Pad "Final Pad" { play LiftPad16; }
  clip Choir "Final Choir" { play LiftChoir16; }
  clip Strings "Final Strings" { play LiftStr16; }
  clip Piano "Final Piano" { play LiftPiano16; }
  clip PianoHigh "Final High" { play LiftHigh16; }
  clip Felt "Final Felt" { play LiftFelt16; }
  clip Arp "Final Arp" { play LiftArp16; }
  clip Lead "Final Lead A" { play sequence(FinalLead, FinalLead2); }
  clip Lead "Final Lead B" at 8 bars { play ThemeD; }
  clip Lead "Final Lead C" at 12 bars { play FinalTag; }
  clip Lead2 "Final Prism" at 8 bars { play ThemeD; }
  clip LeadOct "Final Octave" { play repeat(transpose(FinalLead, 12 st), 2); }
  clip EmberLead "Final Ember" at 12 bars { play FinalTag; }
  clip Violin "Final Violin A" { play FinalCounter8; }
  clip Violin "Final Violin B" at 8 bars { play ThemeD; }
  clip Cello "Final Cello A" { play FinalCounter8; }
  clip Cello "Final Cello B" at 8 bars { play FinalCounter4; }
  clip Halo "Final Halo" at 12 bars { play FinalHaloTag; }
  clip Sub "Final Sub" { play LiftBass16; }
  clip Reese "Final Reese" { play LiftReese16; }
  clip Kick "Final Kick" { play Kick16; }
  clip Click "Final Click" { play Click16; }
  clip Snare "Final Snare" { play Snare16; }
  clip Clap "Final Clap" { play Clap16; }
  clip Hats "Final Hats" { play Hat16; }
  clip Open "Final Open" { play Open16; }
  clip Ride "Final Ride" { play Ride16; }
  clip Toms "Final Toms" at 14 bars { play Tom2; }
  clip Riser "Final Riser" at 12 bars { play Riser4; }
}

section Outro(12 bars) {
  clip Pad "Outro Pad" { play OutroPad12; }
  clip Choir "Outro Choir" { play OutroChoir12; }
  clip Strings "Outro Strings" { play OutroStr12; }
  clip Piano "Outro A" { play ThemeA; }
  clip Piano "Outro B" at 4 bars { play ThemeAAnswer; }
  clip Piano "Outro C" at 8 bars { play ThemeAHead; }
  clip Piano "Outro Coda" at 10 bars { play FinalChord; }
  clip Violin "Outro Violin" at 8 bars { play ThemeAOct; }
  clip Halo "Outro Halo" at 8 bars { play OutroHalo; }
  clip Box "Outro Box" at 4 bars { play ThemeAHead; }
  clip Sub "Outro Sub" { play OutroBass12; }
  clip Kick "Outro Kick" { play KickV4; }
}

arrangement {
  play Intro;
  play VerseA;
  play Lift;
  play Drop1;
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
// 162 whole notes of musical time.
curve MasterArc on musical for 162 whole = keyframes {
  0: 0.68 linear,
  12: 0.78 linear,
  28: 0.85 linear,
  36: 1.0 linear,
  60: 0.96 linear,
  68: 0.92 linear,
  82: 0.78 linear,
  94: 0.9 linear,
  102: 1.0 linear,
  134: 1.0 linear,
  150: 0.96 linear,
  156: 0.82 smoothstep,
  160: 0.55 smoothstep,
  162: 0.22 smoothstep
};
curve LeadSweep on musical for 162 whole = keyframes {
  0: 900 linear,
  28: 2400 smoothstep,
  36: 16000 smoothstep,
  60: 9000 linear,
  68: 3000 smoothstep,
  82: 1200 smoothstep,
  94: 3000 smoothstep,
  102: 16000 smoothstep,
  134: 12000 linear,
  150: 4000 smoothstep,
  162: 1200 smoothstep
};
curve Lead2Sweep on musical for 162 whole = keyframes {
  0: 1200 linear,
  94: 3000 smoothstep,
  102: 14000 smoothstep,
  134: 10000 linear,
  162: 1600 smoothstep
};
curve PianoSweep on musical for 162 whole = keyframes {
  0: 700 smoothstep,
  12: 1400 smoothstep,
  28: 6000 smoothstep,
  36: 18000 smoothstep,
  82: 9000 smoothstep,
  94: 18000 smoothstep,
  150: 7000 smoothstep,
  162: 1200 smoothstep
};
curve RiserSweep on musical for 162 whole = keyframes {
  0: 400 linear,
  10: 400 linear,
  12: 11000 smoothstep,
  13: 400 smoothstep,
  34: 400 linear,
  36: 14000 smoothstep,
  37: 400 smoothstep,
  66: 400 linear,
  68: 12000 smoothstep,
  69: 400 smoothstep,
  78: 400 linear,
  163/2: 12000 smoothstep,
  82: 400 smoothstep,
  92: 400 linear,
  94: 400 linear,
  101: 14000 smoothstep,
  102: 400 smoothstep,
  132: 400 linear,
  134: 400 linear,
  150: 14000 smoothstep,
  151: 400 smoothstep
};
curve PadPhaserArc on musical for 162 whole = keyframes {
  0: 0.1 linear,
  36: 0.28 linear,
  68: 0.18 linear,
  82: 0.12 linear,
  102: 0.42 linear,
  134: 0.38 linear,
  150: 0.16 linear,
  162: 0.08 linear
};

automation master.volume = MasterArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Lead2.Lead2Filter.frequency = Lead2Sweep;
automation Arp.ArpCrush.mix = PadPhaserArc;
automation Pad.PadPhaser.mix = PadPhaserArc;
automation Piano.PianoFilter.frequency = PianoSweep;
automation Riser.RiserFilter.frequency = RiserSweep;

export wav("vesperline.wav");








