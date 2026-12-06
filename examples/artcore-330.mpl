// MPL Studio starter — "Glass Horizon"
// A three-and-a-half-minute artcore arrangement at 172 BPM.
//
// 150 bars = 3:29.3 before render tails. Ten 15-bar sections:
// Intro, Verse, Lift, Drop, Break, Bridge, Drop2, Final, Coda, Outro.
// The harmony is Bm9 / Gmaj7 / Dmaj7 / A7, with a four-bar theme that is
// sequenced, reversed and counterpointed. Forty-plus library and legacy
// timbres plus piano, strings, guitars, mallets, drums and effects are layered.

import "std/harmony.mpl";

project GlassHorizon {
  tempo = 172 bpm;
  meter = 4/4;
  key = B minor;
}

// --- percussion -----------------------------------------------------------
asset KickSample = sample("KickBody");
asset ClickSample = sample("KickClick");
asset SnareSample = sample("SnareDesign");
asset HatSample = sample("HatDesign");
asset TomSample = sample("TomDesign");
asset CrashSample = sample("CrashDrums");
asset RiserSample = sample("RiserDrums");

// --- legacy and library instruments --------------------------------------
asset SubBass = instrument("SubBass");
asset GrandPiano = instrument("GrandPiano");
asset WarmPad = instrument("WarmPad");
asset LeadSynth = instrument("LeadSynth");
asset SquareLead = instrument("SquareLead");

asset ConcertPiano = instrument("ConcertPiano");
asset FeltPiano = instrument("FeltPiano");
asset GlassBell = instrument("GlassBell");
asset MusicBox = instrument("MusicBox");
asset Marimba = instrument("Marimba");
asset Kalimba = instrument("Kalimba");
asset Celesta = instrument("Celesta");
asset ToyPiano = instrument("ToyPiano");
asset BellPad = instrument("BellPad");

asset StringEnsemble = instrument("StringEnsemble");
asset StringPadSlow = instrument("StringPadSlow");
asset OctaveStrings = instrument("OctaveStrings");
asset Violin = instrument("Violin");
asset Viola = instrument("Viola");
asset Cello = instrument("Cello");

asset NylonGuitar = instrument("NylonGuitar");
asset SteelGuitar = instrument("SteelGuitar");
asset Koto = instrument("Koto");
asset Harp = instrument("Harp");
asset Banjo = instrument("Banjo");
asset Ukulele = instrument("Ukulele");
asset Dulcimer = instrument("Dulcimer");

asset HyperSynth = instrument("HyperSynth");
asset NeonLead = instrument("NeonLead");
asset WideSaw = instrument("WideSaw");
asset SoftSaw = instrument("SoftSaw");
asset GlassSaw = instrument("GlassSaw");
asset FifthSaw = instrument("FifthSaw");
asset TranceGate = instrument("TranceGate");
asset DetunedStack = instrument("DetunedStack");
asset ReeseBass = instrument("ReeseBass");

// --- effects --------------------------------------------------------------
processor Chorus = chorus {
  rate = 0.38 Hz;
  depth = 0.58;
  mix = 0.34;
};
processor Drive = drive {
  drive = 8 dB;
  tone = 0.62;
  mix = 0.72;
};
processor Trem = tremolo {
  rate = 6.2 Hz;
  depth = 0.28;
};
processor LeadFilter = biquad {
  mode = lowpass;
  frequency = 7000 Hz;
  q = 0.9;
};
processor FxFilter = biquad {
  mode = highpass;
  frequency = 300 Hz;
  q = 0.6;
};
processor KickEq = biquad {
  mode = lowshelf;
  frequency = 72 Hz;
  q = 0.75;
  gain = 4 dB;
};
processor KickComp = compressor {
  threshold = -17 dB;
  ratio = 5;
  attack = 2 ms;
  release = 80 ms;
  makeup = 3 dB;
};
processor SnareHp = biquad {
  mode = highpass;
  frequency = 900 Hz;
  q = 0.8;
};
processor HatHp = biquad {
  mode = highpass;
  frequency = 6200 Hz;
  q = 0.8;
};
processor BassComp = compressor {
  threshold = -18 dB;
  ratio = 4;
  attack = 10 ms;
  release = 110 ms;
  makeup = 2 dB;
};
processor Hall = reverb {
  room = 0.75;
  damping = 0.38;
  mix = 0.32;
};
processor Echo = delay {
  time = 175 ms;
  feedback = 0.3;
  mix = 0.2;
};
processor MasterComp = compressor {
  threshold = -13 dB;
  ratio = 2.5;
  attack = 20 ms;
  release = 240 ms;
  makeup = 1 dB;
};
processor MasterLimit = limiter {
  ceiling = -1 dB;
  attack = 5 ms;
  release = 100 ms;
};

bus Space {
  insert Hall;
  gain = -11 dB;
}
bus EchoBus {
  insert Echo;
  gain = -10 dB;
}

// --- 4/4 cells ------------------------------------------------------------
let RPad4 = rhythm { hit 1 whole };
let RComp4 = rhythm {
  hit 1/4 accent 3,
  rest 1/4,
  hit 1/4 accent 2,
  rest 1/4
};
let R8 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8, hit 1/8
};

// --- harmony --------------------------------------------------------------
let ChBm = cycle(RPad4, chordNotes("Bm9", B2, B4, 4, 0), 46);
let ChG = cycle(RPad4, chordNotes("Gmaj7", G2, G4, 4, 1), 46);
let ChD = cycle(RPad4, chordNotes("Dmaj7", D3, D5, 4, 0), 48);
let ChA = cycle(RPad4, chordNotes("A7", A2, A4, 4, 1), 48);
let Pad15 = sequence(repeat(sequence(ChBm, ChG, ChD, ChA), 3), ChBm, ChG, ChA);

let CompBm = cycle(RComp4, chordNotes("Bm9", B2, B4, 4, 0), 56);
let CompG = cycle(RComp4, chordNotes("Gmaj7", G2, G4, 4, 0), 56);
let CompD = cycle(RComp4, chordNotes("Dmaj7", D3, D5, 4, 1), 58);
let CompA = cycle(RComp4, chordNotes("A7", A2, A4, 4, 0), 58);
let Prog15 = sequence(repeat(sequence(CompBm, CompG, CompD, CompA), 3), CompBm, CompG, CompA);

let ArpBm = cycle(R8, chordNotes("Bm9", B3, B5, 4, 0), 58);
let ArpG = cycle(R8, chordNotes("Gmaj7", G3, G5, 4, 1), 58);
let ArpD = cycle(R8, chordNotes("Dmaj7", D3, D5, 4, 0), 60);
let ArpA = cycle(R8, chordNotes("A7", A3, A5, 4, 1), 60);
let Arp15 = sequence(repeat(sequence(ArpBm, ArpG, ArpD, ArpA), 3), ArpBm, ArpG, ArpA);
let ArpHigh15 = transpose(Arp15, 12 st);
let ArpLow15 = transpose(Arp15, -12 st);

// --- theme and development ------------------------------------------------
let Theme1 = notes span 4 bars {
  F#5 @ 0 for 1/8 vel 96,
  A5 @ 1/8 for 1/16 vel 86,
  B5 @ 3/16 for 1/16 vel 92,
  D6 @ 1/4 for 1/4 vel 100,
  C#6 @ 1/2 for 1/8 vel 92,
  B5 @ 5/8 for 1/8 vel 88,
  A5 @ 3/4 for 1/4 vel 94,
  G5 @ 1 for 1/8 vel 86,
  B5 @ 9/8 for 1/8 vel 92,
  D6 @ 5/4 for 1/4 vel 100,
  E6 @ 3/2 for 1/4 vel 102,
  D6 @ 7/4 for 1/4 vel 94,
  F#5 @ 2 for 1/4 vel 92,
  A5 @ 9/4 for 1/8 vel 88,
  D6 @ 19/8 for 1/8 vel 98,
  C#6 @ 5/2 for 1/4 vel 96,
  A5 @ 11/4 for 1/4 vel 90,
  E5 @ 3 for 1/4 vel 88,
  G5 @ 13/4 for 1/8 vel 94,
  B5 @ 27/8 for 1/8 vel 98,
  C#6 @ 7/2 for 1/2 vel 102
};
let Theme2 = diatonicTranspose(Theme1, 1);
let Theme3 = reverse(Theme1);
let ThemeTail = notes span 3 bars {
  F#5 @ 0 for 1/4 vel 94,
  E5 @ 1/4 for 1/8 vel 88,
  D5 @ 3/8 for 1/8 vel 90,
  B4 @ 1/2 for 1/2 vel 86,
  A4 @ 1 for 1/2 vel 82,
  F#4 @ 3/2 for 1 whole vel 80,
  D5 @ 2 for 1/4 vel 88,
  E5 @ 9/4 for 1/4 vel 90,
  F#5 @ 5/2 for 1/2 vel 96
};
let ThemeSection = sequence(Theme1, Theme2, Theme3, ThemeTail);

let ThemeB1 = notes span 4 bars {
  D6 @ 0 for 1/8 vel 104,
  F#6 @ 1/8 for 1/8 vel 98,
  A6 @ 1/4 for 1/4 vel 106,
  G6 @ 1/2 for 1/2 vel 96,
  F#6 @ 1 for 1/8 vel 96,
  E6 @ 9/8 for 1/8 vel 92,
  D6 @ 5/4 for 1/4 vel 100,
  C#6 @ 3/2 for 1/4 vel 96,
  B5 @ 2 for 1/4 vel 90,
  D6 @ 9/4 for 1/8 vel 96,
  F#6 @ 19/8 for 1/8 vel 100,
  A6 @ 5/2 for 1/4 vel 108,
  G6 @ 11/4 for 1/4 vel 98,
  E6 @ 3 for 1/4 vel 94,
  D6 @ 13/4 for 1/8 vel 92,
  C#6 @ 27/8 for 1/8 vel 96,
  A5 @ 7/2 for 1/2 vel 90
};
let ThemeB2 = reverse(ThemeB1);
let ThemeB3 = diatonicTranspose(ThemeB1, -1);
let ThemeB4 = reverse(ThemeB3);
let ThemeBTail = notes span 3 bars {
  A5 @ 0 for 1/4 vel 92,
  F#5 @ 1/4 for 1/4 vel 88,
  D5 @ 1/2 for 1/2 vel 84,
  E5 @ 1 for 1/4 vel 86,
  F#5 @ 5/4 for 1/4 vel 90,
  A5 @ 3/2 for 1/2 vel 94,
  B5 @ 2 for 1/2 vel 98,
  C#6 @ 5/2 for 1/2 vel 100
};
let ThemeBSection = sequence(ThemeB1, ThemeB2, ThemeB3, ThemeBTail);

let Counter1 = notes span 4 bars {
  B4 @ 0 for 1/2 vel 66,
  D5 @ 1/2 for 1/4 vel 62,
  F#5 @ 3/4 for 1/4 vel 64,
  E5 @ 1 for 1/2 vel 62,
  D5 @ 3/2 for 1/2 vel 60,
  A4 @ 2 for 1/2 vel 58,
  B4 @ 5/2 for 1/2 vel 62,
  D5 @ 3 for 1/2 vel 64,
  C#5 @ 7/2 for 1/2 vel 60
};
let CounterTail = notes span 3 bars {
  B4 @ 0 for 1/2 vel 62,
  D5 @ 1/2 for 1/4 vel 64,
  F#5 @ 3/4 for 1/4 vel 66,
  E5 @ 1 for 1/2 vel 62,
  D5 @ 3/2 for 1/2 vel 60,
  B4 @ 2 for 1/2 vel 58,
  A4 @ 5/2 for 1/2 vel 56
};
let CounterSection = sequence(
  Counter1,
  reverse(Counter1),
  diatonicTranspose(Counter1, 1),
  CounterTail
);

// --- bass -----------------------------------------------------------------
let BassBm = cycle(R8, [B1, B2, F#2, B2], 100);
let BassG = cycle(R8, [G1, G2, D2, G2], 104);
let BassD = cycle(R8, [D2, D3, A2, D3], 102);
let BassA = cycle(R8, [A1, A2, E2, A2], 104);
let Bass15 = sequence(repeat(sequence(BassBm, BassG, BassD, BassA), 3), BassBm, BassG, BassA);

// --- drums ----------------------------------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 122,
  C2 @ 3/16 for 1/16 vel 92,
  C2 @ 1/2 for 1/16 vel 114,
  C2 @ 11/16 for 1/16 vel 96,
  C2 @ 7/8 for 1/16 vel 104
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 120,
  C2 @ 1/4 for 1/16 vel 102,
  C2 @ 3/8 for 1/16 vel 88,
  C2 @ 5/8 for 1/16 vel 110,
  C2 @ 3/4 for 1/16 vel 90,
  C2 @ 7/8 for 1/16 vel 106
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
let SnareA = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 106,
  D2 @ 3/4 for 1/16 vel 96,
  D2 @ 7/8 for 1/32 vel 46
};
let SnareB = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 110,
  D2 @ 5/8 for 1/32 vel 52,
  D2 @ 3/4 for 1/16 vel 102
};
let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 36, F#5 @ 1/16 for 1/16 vel 28,
  F#5 @ 1/8 for 1/16 vel 32, F#5 @ 3/16 for 1/16 vel 26,
  F#5 @ 1/4 for 1/16 vel 36, F#5 @ 5/16 for 1/16 vel 28,
  F#5 @ 3/8 for 1/16 vel 32, F#5 @ 7/16 for 1/16 vel 26,
  F#5 @ 1/2 for 1/16 vel 36, F#5 @ 9/16 for 1/16 vel 28,
  F#5 @ 5/8 for 1/16 vel 32, F#5 @ 11/16 for 1/16 vel 26,
  F#5 @ 3/4 for 1/16 vel 36, F#5 @ 13/16 for 1/16 vel 28,
  F#5 @ 7/8 for 1/16 vel 32, F#5 @ 15/16 for 1/16 vel 26
};
let HatB = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 30, F#5 @ 1/4 for 1/16 vel 26,
  F#5 @ 1/2 for 1/16 vel 32, F#5 @ 3/4 for 1/16 vel 26
};
let TomFill = notes span 1 bars {
  A1 @ 1/2 for 1/8 vel 82,
  A1 @ 5/8 for 1/8 vel 90,
  G1 @ 3/4 for 1/8 vel 100,
  G1 @ 7/8 for 1/8 vel 112
};
let CrashCell = notes span 4 bars {
  C6 @ 0 for 1/2 vel 62
};
let CrashTail = notes span 3 bars {
  C6 @ 0 for 1/2 vel 58
};
let RiserCell = notes span 1 bars {
  C6 @ 0 for 1/16 vel 32,
  C6 @ 1/16 for 1/16 vel 34,
  C6 @ 1/8 for 1/16 vel 36,
  C6 @ 3/16 for 1/16 vel 38,
  C6 @ 1/4 for 1/16 vel 40,
  C6 @ 5/16 for 1/16 vel 42,
  C6 @ 3/8 for 1/16 vel 44,
  C6 @ 7/16 for 1/16 vel 46,
  C6 @ 1/2 for 1/16 vel 48,
  C6 @ 9/16 for 1/16 vel 50,
  C6 @ 5/8 for 1/16 vel 52,
  C6 @ 11/16 for 1/16 vel 54,
  C6 @ 3/4 for 1/16 vel 56,
  C6 @ 13/16 for 1/16 vel 58,
  C6 @ 7/8 for 1/16 vel 60,
  C6 @ 15/16 for 1/16 vel 62
};
let Riser4 = repeat(RiserCell, 4);
let ImpactHit = notes span 1 bars {
  C1 @ 0 for 1/2 vel 124
};

let Kick4 = sequence(KickA, KickB, KickA, KickFill);
let Kick15 = sequence(repeat(Kick4, 3), KickA, KickB, KickFill);
let Click15 = transpose(Kick15, 24 st);
let Snare4 = sequence(SnareA, SnareB, SnareA, SnareB);
let Snare15 = sequence(repeat(Snare4, 3), SnareA, SnareB, SnareA);
let Hat4 = sequence(HatA, HatB, HatA, HatB);
let Hat15 = sequence(repeat(Hat4, 3), HatA, HatB, HatA);
let Toms15 = sequence(repeat(TomFill, 12), TomFill, TomFill, TomFill);
let Crash15 = sequence(repeat(CrashCell, 3), CrashTail);

// --- tracks ---------------------------------------------------------------
track Kick { asset = KickSample; role = percussion; gain = -3 dB; insert KickEq; insert KickComp; }
track Click { asset = ClickSample; role = percussion; gain = -10 dB; insert HatHp; }
track Snare { asset = SnareSample; role = percussion; gain = -5 dB; insert SnareHp; send 0.14 to Space; }
track Hats { asset = HatSample; role = percussion; gain = -13 dB; pan = 0.22; insert HatHp; }
track Toms { asset = TomSample; role = percussion; gain = -8 dB; pan = -0.25; }
track Crash { asset = CrashSample; role = percussion; gain = -15 dB; send 0.2 to Space; }
track Sub { asset = SubBass; role = bass; gain = -4 dB; insert BassComp; sidechain BassComp from Kick; }
track Reese { asset = ReeseBass; role = bass; gain = -10 dB; insert Drive; }
track Piano { asset = ConcertPiano; role = melodic; gain = -5 dB; send 0.22 to Space; }
track Felt { asset = FeltPiano; role = harmony; gain = -9 dB; insert Chorus; send 0.18 to Space; }
track Grand { asset = GrandPiano; role = melodic; gain = -8 dB; send 0.2 to Space; }
track Bells { asset = GlassBell; role = melodic; gain = -12 dB; send 0.3 to Space; }
track Box { asset = MusicBox; role = texture; gain = -18 dB; insert Trem; send 0.25 to Space; }
track Mallets { asset = Marimba; role = melodic; gain = -14 dB; insert Trem; }
track Kal { asset = Kalimba; role = texture; gain = -17 dB; insert Trem; send 0.2 to Space; }
track Celeste { asset = Celesta; role = melodic; gain = -14 dB; send 0.25 to Space; }
track Toy { asset = ToyPiano; role = texture; gain = -18 dB; insert Trem; }
track AirBell { asset = BellPad; role = texture; gain = -19 dB; insert Chorus; send 0.3 to Space; }
track Strings { asset = StringEnsemble; role = harmony; gain = -12 dB; insert Chorus; send 0.3 to Space; }
track SlowStrings { asset = StringPadSlow; role = harmony; gain = -15 dB; insert Chorus; send 0.4 to Space; }
track Octaves { asset = OctaveStrings; role = harmony; gain = -15 dB; insert Chorus; send 0.3 to Space; }
track ViolinTrack { asset = Violin; role = melodic; gain = -10 dB; send 0.35 to Space; }
track ViolaTrack { asset = Viola; role = harmony; gain = -13 dB; send 0.35 to Space; }
track CelloTrack { asset = Cello; role = harmony; gain = -12 dB; send 0.3 to Space; }
track Nylon { asset = NylonGuitar; role = melodic; gain = -8 dB; insert Trem; send 0.2 to Space; }
track Steel { asset = SteelGuitar; role = melodic; gain = -6 dB; insert Drive; }
track KotoTrack { asset = Koto; role = melodic; gain = -10 dB; insert Trem; }
track HarpTrack { asset = Harp; role = harmony; gain = -12 dB; send 0.3 to Space; }
track BanjoTrack { asset = Banjo; role = texture; gain = -15 dB; insert Trem; }
track Uke { asset = Ukulele; role = texture; gain = -15 dB; insert Trem; }
track DulcimerTrack { asset = Dulcimer; role = texture; gain = -14 dB; insert Trem; send 0.2 to Space; }
track Hyper { asset = HyperSynth; role = melodic; gain = -7 dB; insert Drive; insert Chorus; send 0.2 to EchoBus; }
track Neon { asset = NeonLead; role = melodic; gain = -7 dB; insert Drive; send 0.18 to EchoBus; }
track Wide { asset = WideSaw; role = harmony; gain = -12 dB; insert Chorus; send 0.25 to Space; }
track Soft { asset = SoftSaw; role = harmony; gain = -14 dB; insert Chorus; send 0.25 to Space; }
track Glass { asset = GlassSaw; role = melodic; gain = -10 dB; insert Chorus; send 0.2 to EchoBus; }
track Fifth { asset = FifthSaw; role = harmony; gain = -12 dB; insert Chorus; send 0.2 to Space; }
track Trance { asset = TranceGate; role = melodic; gain = -11 dB; insert Drive; insert Trem; }
track Detuned { asset = DetunedStack; role = harmony; gain = -13 dB; insert Chorus; send 0.2 to Space; }
track Warm { asset = WarmPad; role = texture; gain = -18 dB; insert Chorus; send 0.35 to Space; }
track Lead { asset = NeonLead; role = melodic; gain = -5 dB; insert LeadFilter; insert Chorus; insert Drive; send 0.22 to EchoBus; }
track LeadWide { asset = WideSaw; role = harmony; gain = -13 dB; pan = 0.24; insert Chorus; send 0.18 to Space; }
track Riser { asset = RiserSample; role = texture; gain = -14 dB; insert FxFilter; send 0.2 to Space; }
track Impact { asset = KickSample; role = percussion; gain = -4 dB; insert Drive; send 0.2 to Space; }
track Square { asset = SquareLead; role = texture; gain = -16 dB; insert Trem; }

// --- arrangements ---------------------------------------------------------
section Intro(15 bars) {
  clip Riser "Intro riser" at 11 bars { play Riser4; }
  clip Felt "Felt Intro" { play Pad15; }
  clip Grand "Grand Intro" { play Prog15; }
  clip Bells "Bells Intro" { play ArpHigh15; }
  clip Box "Box Intro" { play ArpHigh15; }
  clip AirBell "AirBell Intro" { play Pad15; }
  clip SlowStrings "SlowStrings Intro" { play Pad15; }
  clip HarpTrack "HarpTrack Intro" { play ArpHigh15; }
  clip Warm "Warm Intro" { play Pad15; }
}

section Verse(15 bars) {
  clip LeadWide "LeadWide Verse" { play ThemeSection; }
  clip Kick "Kick Verse" { play Kick15; }
  clip Click "Click Verse" { play Click15; }
  clip Snare "Snare Verse" { play Snare15; }
  clip Hats "Hats Verse" { play Hat15; }
  clip Sub "Sub Verse" { play Bass15; }
  clip Piano "Piano Verse" { play Prog15; }
  clip Strings "Strings Verse" { play Pad15; }
  clip ViolinTrack "ViolinTrack Verse" { play CounterSection; }
  clip Nylon "Nylon Verse" { play Arp15; }
  clip Lead "Lead Verse" { play ThemeSection; }
}

section Lift(15 bars) {
  clip LeadWide "LeadWide Lift" { play ThemeSection; }
  clip Riser "Lift riser" at 11 bars { play Riser4; }
  clip Kick "Kick Lift" { play Kick15; }
  clip Click "Click Lift" { play Click15; }
  clip Snare "Snare Lift" { play Snare15; }
  clip Hats "Hats Lift" { play Hat15; }
  clip Toms "Toms Lift" { play Toms15; }
  clip Sub "Sub Lift" { play Bass15; }
  clip Piano "Piano Lift" { play Prog15; }
  clip Grand "Grand Lift" { play Prog15; }
  clip Octaves "Octaves Lift" { play Pad15; }
  clip ViolaTrack "ViolaTrack Lift" { play CounterSection; }
  clip CelloTrack "CelloTrack Lift" { play CounterSection; }
  clip KotoTrack "KotoTrack Lift" { play Arp15; }
  clip BanjoTrack "BanjoTrack Lift" { play ArpHigh15; }
  clip Trance "Trance Lift" { play ThemeSection; }
  clip Lead "Lead Lift" { play ThemeSection; }
}

section Drop(15 bars) {
  clip Impact "Drop impact" at 0 bars { play ImpactHit; }
  clip LeadWide "LeadWide Drop" { play ThemeBSection; }
  clip Riser "Drop riser" at 11 bars { play Riser4; }
  clip Kick "Kick Drop" { play Kick15; }
  clip Click "Click Drop" { play Click15; }
  clip Snare "Snare Drop" { play Snare15; }
  clip Hats "Hats Drop" { play Hat15; }
  clip Crash "Crash Drop" { play Crash15; }
  clip Sub "Sub Drop" { play Bass15; }
  clip Reese "Reese Drop" { play Bass15; }
  clip Piano "Piano Drop" { play Prog15; }
  clip Strings "Strings Drop" { play Pad15; }
  clip Steel "Steel Drop" { play Arp15; }
  clip Hyper "Hyper Drop" { play ThemeBSection; }
  clip Neon "Neon Drop" { play ThemeBSection; }
  clip Wide "Wide Drop" { play ThemeBSection; }
  clip Soft "Soft Drop" { play Pad15; }
  clip Detuned "Detuned Drop" { play Pad15; }
}

section Break(15 bars) {
  clip Riser "Break riser" at 11 bars { play Riser4; }
  clip Sub "Sub Break" { play Bass15; }
  clip Piano "Piano Break" { play Prog15; }
  clip Felt "Felt Break" { play Pad15; }
  clip Grand "Grand Break" { play Prog15; }
  clip Bells "Bells Break" { play ArpHigh15; }
  clip Box "Box Break" { play ArpHigh15; }
  clip Mallets "Mallets Break" { play Arp15; }
  clip Kal "Kal Break" { play ArpHigh15; }
  clip Celeste "Celeste Break" { play Pad15; }
  clip SlowStrings "SlowStrings Break" { play Pad15; }
  clip CelloTrack "CelloTrack Break" { play CounterSection; }
  clip KotoTrack "KotoTrack Break" { play Arp15; }
  clip HarpTrack "HarpTrack Break" { play ArpHigh15; }
  clip Uke "Uke Break" { play ArpHigh15; }
}

section Bridge(15 bars) {
  clip LeadWide "LeadWide Bridge" { play ThemeBSection; }
  clip Riser "Bridge riser" at 11 bars { play Riser4; }
  clip Kick "Kick Bridge" { play Kick15; }
  clip Click "Click Bridge" { play Click15; }
  clip Snare "Snare Bridge" { play Snare15; }
  clip Hats "Hats Bridge" { play Hat15; }
  clip Toms "Toms Bridge" { play Toms15; }
  clip Sub "Sub Bridge" { play Bass15; }
  clip Piano "Piano Bridge" { play Prog15; }
  clip Strings "Strings Bridge" { play Pad15; }
  clip ViolinTrack "ViolinTrack Bridge" { play CounterSection; }
  clip ViolaTrack "ViolaTrack Bridge" { play CounterSection; }
  clip CelloTrack "CelloTrack Bridge" { play CounterSection; }
  clip Glass "Glass Bridge" { play ThemeSection; }
  clip Fifth "Fifth Bridge" { play Pad15; }
  clip Trance "Trance Bridge" { play ThemeSection; }
  clip Detuned "Detuned Bridge" { play Pad15; }
  clip Lead "Lead Bridge" { play ThemeBSection; }
}

section Drop2(15 bars) {
  clip Impact "Drop2 impact" at 0 bars { play ImpactHit; }
  clip Riser "Drop2 riser" at 11 bars { play Riser4; }
  clip Kick "Kick Drop2" { play Kick15; }
  clip Click "Click Drop2" { play Click15; }
  clip Snare "Snare Drop2" { play Snare15; }
  clip Hats "Hats Drop2" { play Hat15; }
  clip Sub "Sub Drop2" { play Bass15; }
  clip Reese "Reese Drop2" { play Bass15; }
  clip Piano "Piano Drop2" { play Prog15; }
  clip Strings "Strings Drop2" { play Pad15; }
  clip Steel "Steel Drop2" { play Arp15; }
  clip Hyper "Hyper Drop2" { play ThemeBSection; }
  clip Neon "Neon Drop2" { play ThemeBSection; }
  clip Wide "Wide Drop2" { play ThemeBSection; }
  clip Glass "Glass Drop2" { play ThemeBSection; }
  clip Fifth "Fifth Drop2" { play Pad15; }
  clip Trance "Trance Drop2" { play ThemeBSection; }
}

section Final(15 bars) {
  clip Impact "Final impact" at 0 bars { play ImpactHit; }
  clip Kick "Kick Final" { play Kick15; }
  clip Click "Click Final" { play Click15; }
  clip Snare "Snare Final" { play Snare15; }
  clip Hats "Hats Final" { play Hat15; }
  clip Toms "Toms Final" { play Toms15; }
  clip Crash "Crash Final" { play Crash15; }
  clip Sub "Sub Final" { play Bass15; }
  clip Reese "Reese Final" { play Bass15; }
  clip Mallets "Mallets Final" { play Arp15; }
  clip Kal "Kal Final" { play ArpHigh15; }
  clip Toy "Toy Final" { play ArpHigh15; }
  clip AirBell "AirBell Final" { play Pad15; }
  clip Strings "Strings Final" { play Pad15; }
  clip Octaves "Octaves Final" { play Pad15; }
  clip ViolinTrack "ViolinTrack Final" { play CounterSection; }
  clip CelloTrack "CelloTrack Final" { play CounterSection; }
  clip Nylon "Nylon Final" { play Arp15; }
  clip Steel "Steel Final" { play Arp15; }
  clip KotoTrack "KotoTrack Final" { play Arp15; }
  clip BanjoTrack "BanjoTrack Final" { play ArpHigh15; }
  clip Uke "Uke Final" { play ArpHigh15; }
  clip DulcimerTrack "DulcimerTrack Final" { play ArpHigh15; }
  clip Hyper "Hyper Final" { play ThemeBSection; }
  clip Neon "Neon Final" { play ThemeBSection; }
  clip Wide "Wide Final" { play ThemeBSection; }
  clip Soft "Soft Final" { play Pad15; }
  clip Glass "Glass Final" { play ThemeBSection; }
  clip Fifth "Fifth Final" { play Pad15; }
  clip Trance "Trance Final" { play ThemeBSection; }
  clip Detuned "Detuned Final" { play Pad15; }
}

section Coda(15 bars) {
  clip LeadWide "LeadWide Coda" { play CounterSection; }
  clip Riser "Coda riser" at 11 bars { play Riser4; }
  clip Sub "Sub Coda" { play Bass15; }
  clip Piano "Piano Coda" { play Prog15; }
  clip Felt "Felt Coda" { play Pad15; }
  clip Bells "Bells Coda" { play ArpHigh15; }
  clip Celeste "Celeste Coda" { play Pad15; }
  clip Strings "Strings Coda" { play Pad15; }
  clip CelloTrack "CelloTrack Coda" { play CounterSection; }
  clip Nylon "Nylon Coda" { play Arp15; }
  clip HarpTrack "HarpTrack Coda" { play ArpHigh15; }
  clip Lead "Lead Coda" { play CounterSection; }
  clip Square "Square Coda" { play CounterSection; }
}

section Outro(15 bars) {
  clip Sub "Sub Outro" { play Bass15; }
  clip Felt "Felt Outro" { play Pad15; }
  clip Bells "Bells Outro" { play ArpHigh15; }
  clip Box "Box Outro" { play ArpHigh15; }
  clip Toy "Toy Outro" { play ArpHigh15; }
  clip SlowStrings "SlowStrings Outro" { play Pad15; }
  clip HarpTrack "HarpTrack Outro" { play ArpHigh15; }
  clip Warm "Warm Outro" { play Pad15; }
}

arrangement {
  play Intro;
  play Verse;
  play Lift;
  play Drop;
  play Break;
  play Bridge;
  play Drop2;
  play Final;
  play Coda;
  play Outro;
}

master {
  insert MasterComp;
  insert MasterLimit;
  gain = -0.5 dB;
}

curve MasterArc on musical for 150 whole = keyframes {
  0: 0.45 linear,
  15: 0.62 linear,
  30: 0.8 linear,
  45: 0.72 linear,
  60: 0.96 linear,
  75: 0.6 linear,
  90: 0.84 linear,
  105: 1.0 linear,
  120: 0.82 linear,
  135: 0.9 linear,
  150: 0.0 smoothstep
};
curve LeadSweep on musical for 150 whole = keyframes {
  0: 1800 linear,
  15: 3200 linear,
  30: 7000 linear,
  45: 10000 linear,
  60: 3000 linear,
  75: 6000 linear,
  90: 10000 linear,
  105: 10000 linear,
  120: 4000 linear,
  135: 1800 linear,
  150: 800 linear
};
curve FxSweep on musical for 150 whole = keyframes {
  0: 200 linear,
  10: 200 linear,
  15: 9000 linear,
  30: 200 linear,
  40: 200 linear,
  45: 9000 linear,
  60: 200 linear,
  70: 200 linear,
  75: 9000 linear,
  90: 200 linear,
  100: 200 linear,
  105: 9000 linear,
  120: 200 linear,
  130: 200 linear,
  135: 7000 linear,
  150: 200 linear
};

automation master.volume = MasterArc;
automation Lead.LeadFilter.frequency = LeadSweep;
automation Riser.FxFilter.frequency = FxSweep;
export wav("glass-horizon.wav");
