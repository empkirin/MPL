// MPL Studio starter — "Neon Cartridge"
// A two-minute 8-bit arcade piece with a designed kick, noise kit, filter
// automation, a breakdown and a proper intro/outro.
//
// 75 bars of 4/4 at 150 BPM = 2:00 before the render tail.
// Arrangement: Intro(4) + A-H (8×8) + Outro(7) = 75 bars.

project NeonCartridge {
  tempo = 150 bpm;
  meter = 4/4;
  key = E minor;
}

// --- percussion design ----------------------------------------------------
// The drum voices are separate synthesized samples, not one generic noise hit.
asset KickBodySample = sample("KickBody");
asset KickClickSample = sample("KickClick");
asset SnareSample = sample("SnareDesign");
asset HatSample = sample("HatDesign");
asset TomSample = sample("TomDesign");
asset RiserSample = sample("RiserDrums");

asset LeadPulse = instrument("PulseLead");
asset ArpLead = instrument("PulseLead");
asset PadSynth = instrument("WarmPad");
asset BassSine = instrument("TriangleBass");

// --- one-bar arpeggio cells ------------------------------------------------
let R16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16
};

let ArpEm = cycle(R16, [E4, G4, B4, E5], 58);
let ArpC = cycle(R16, [C4, E4, G4, C5], 58);
let ArpG = cycle(R16, [G3, B3, D4, G4], 58);
let ArpD = cycle(R16, [D4, F#4, A4, D5], 60);
let ArpAm = cycle(R16, [A3, C4, E4, A4], 58);
let ArpF = cycle(R16, [F3, A3, C4, F4], 58);

let EmHarmony = notes span 1 bars {
  B4 @ 0 for 1/2 vel 58,
  E5 @ 1/2 for 1/2 vel 62
};
let HarmonyChorus = notes span 1 bars {
  E5 @ 0 for 1/2 vel 60,
  B5 @ 1/2 for 1/2 vel 64
};
let ArpVerse = repeat(sequence(ArpEm, ArpC, ArpG, ArpD), 2);
let ArpChorus = repeat(sequence(ArpAm, ArpF, ArpC, ArpG), 2);
let ArpBridge = repeat(sequence(ArpF, ArpG, ArpAm, ArpEm), 2);

// --- melody cells ---------------------------------------------------------
let VersePhrase = notes span 4 bars {
  B4 @ 0 for 1/4 vel 94,
  E5 @ 1/4 for 1/8 vel 88,
  G5 @ 3/8 for 1/8 vel 92,
  B5 @ 1/2 for 1/4 vel 98,
  A5 @ 3/4 for 1/4 vel 90,
  G5 @ 1 for 1/4 vel 90,
  E5 @ 5/4 for 1/8 vel 86,
  C5 @ 11/8 for 1/8 vel 82,
  E5 @ 3/2 for 1/2 vel 88,
  D5 @ 2 for 1/4 vel 92,
  B4 @ 9/4 for 1/8 vel 84,
  G4 @ 19/8 for 1/8 vel 80,
  B4 @ 5/2 for 1/4 vel 86,
  D5 @ 11/4 for 1/4 vel 90,
  F#5 @ 3 for 1/4 vel 96,
  A5 @ 13/4 for 1/8 vel 92,
  D6 @ 27/8 for 1/8 vel 100,
  A5 @ 7/2 for 1/2 vel 92
};
let VerseLead = repeat(VersePhrase, 2);

let ChorusPhrase = notes span 4 bars {
  E5 @ 0 for 1/4 vel 102,
  A5 @ 1/4 for 1/4 vel 106,
  C6 @ 1/2 for 1/2 vel 110,
  B5 @ 1 for 1/4 vel 100,
  G5 @ 5/4 for 1/8 vel 94,
  E5 @ 11/8 for 1/8 vel 90,
  F5 @ 3/2 for 1/2 vel 98,
  C5 @ 2 for 1/4 vel 90,
  E5 @ 9/4 for 1/4 vel 96,
  G5 @ 5/2 for 1/2 vel 102,
  D5 @ 3 for 1/4 vel 94,
  G5 @ 13/4 for 1/8 vel 98,
  B5 @ 27/8 for 1/8 vel 104,
  D6 @ 7/2 for 1/2 vel 108
};
let ChorusLead = repeat(ChorusPhrase, 2);

let BridgePhrase = notes span 4 bars {
  A4 @ 0 for 1/2 vel 72,
  C5 @ 1/2 for 1/4 vel 70,
  E5 @ 3/4 for 1/4 vel 74,
  G5 @ 1 for 1/2 vel 78,
  E5 @ 3/2 for 1/4 vel 70,
  D5 @ 7/4 for 1/4 vel 68,
  F5 @ 2 for 1/2 vel 76,
  A5 @ 5/2 for 1/4 vel 82,
  C6 @ 11/4 for 1/4 vel 86,
  B5 @ 3 for 1/4 vel 80,
  A5 @ 13/4 for 1/4 vel 78,
  G5 @ 7/2 for 1/2 vel 76
};
let BridgeLead = repeat(BridgePhrase, 2);

// --- bass -----------------------------------------------------------------
let BassEm = notes span 1 bars {
  E2 @ 0 for 1/8 vel 104, E3 @ 1/8 for 1/8 vel 78,
  E2 @ 1/4 for 1/8 vel 94, B2 @ 3/8 for 1/8 vel 82,
  E2 @ 1/2 for 1/8 vel 100, E3 @ 5/8 for 1/8 vel 78,
  E2 @ 3/4 for 1/8 vel 94, B2 @ 7/8 for 1/8 vel 82
};
let BassC = notes span 1 bars {
  C2 @ 0 for 1/8 vel 104, C3 @ 1/8 for 1/8 vel 78,
  C2 @ 1/4 for 1/8 vel 94, G2 @ 3/8 for 1/8 vel 82,
  C2 @ 1/2 for 1/8 vel 100, C3 @ 5/8 for 1/8 vel 78,
  C2 @ 3/4 for 1/8 vel 94, G2 @ 7/8 for 1/8 vel 82
};
let BassG = notes span 1 bars {
  G1 @ 0 for 1/8 vel 104, G2 @ 1/8 for 1/8 vel 78,
  G1 @ 1/4 for 1/8 vel 94, D2 @ 3/8 for 1/8 vel 82,
  G1 @ 1/2 for 1/8 vel 100, G2 @ 5/8 for 1/8 vel 78,
  G1 @ 3/4 for 1/8 vel 94, D2 @ 7/8 for 1/8 vel 82
};
let BassD = notes span 1 bars {
  D2 @ 0 for 1/8 vel 104, D3 @ 1/8 for 1/8 vel 78,
  D2 @ 1/4 for 1/8 vel 94, A2 @ 3/8 for 1/8 vel 82,
  D2 @ 1/2 for 1/8 vel 100, D3 @ 5/8 for 1/8 vel 78,
  D2 @ 3/4 for 1/8 vel 94, A2 @ 7/8 for 1/8 vel 82
};
let BassAm = transpose(BassEm, -5 st);
let BassF = notes span 1 bars {
  F1 @ 0 for 1/8 vel 104, F2 @ 1/8 for 1/8 vel 78,
  F1 @ 1/4 for 1/8 vel 94, C2 @ 3/8 for 1/8 vel 82,
  F1 @ 1/2 for 1/8 vel 100, F2 @ 5/8 for 1/8 vel 78,
  F1 @ 3/4 for 1/8 vel 94, C2 @ 7/8 for 1/8 vel 82
};
let BassVerse = repeat(sequence(BassEm, BassC, BassG, BassD), 2);
let BassChorus = repeat(sequence(BassAm, BassF, BassC, BassG), 2);
let BassBridge = repeat(sequence(BassF, BassG, BassAm, BassEm), 2);

// --- designed kick, snare, hats, toms -------------------------------------
let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 118,
  C2 @ 1/4 for 1/16 vel 110,
  C2 @ 1/2 for 1/16 vel 116,
  C2 @ 3/4 for 1/16 vel 108,
  C2 @ 7/8 for 1/32 vel 62
};
let KickB = notes span 1 bars {
  C2 @ 0 for 1/16 vel 118,
  C2 @ 3/8 for 1/16 vel 96,
  C2 @ 1/2 for 1/16 vel 112,
  C2 @ 7/8 for 1/16 vel 88
};
let KickD = notes span 1 bars {
  C2 @ 0 for 1/16 vel 114,
  C2 @ 1/2 for 1/16 vel 104
};
let KickE = notes span 1 bars {
  C2 @ 0 for 1/16 vel 120,
  C2 @ 1/8 for 1/16 vel 92,
  C2 @ 1/4 for 1/16 vel 112,
  C2 @ 3/8 for 1/16 vel 96,
  C2 @ 1/2 for 1/16 vel 118,
  C2 @ 5/8 for 1/16 vel 94,
  C2 @ 3/4 for 1/16 vel 112,
  C2 @ 7/8 for 1/16 vel 100
};
let KickFill = notes span 1 bars {
  C2 @ 0 for 1/16 vel 118,
  C2 @ 1/4 for 1/16 vel 106,
  C2 @ 1/2 for 1/16 vel 112,
  C2 @ 5/8 for 1/16 vel 90,
  C2 @ 3/4 for 1/16 vel 116,
  C2 @ 13/16 for 1/16 vel 92,
  C2 @ 7/8 for 1/16 vel 110
};

let SnareA = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 98,
  D2 @ 3/4 for 1/16 vel 92,
  D2 @ 7/8 for 1/32 vel 48
};
let SnareB = notes span 1 bars {
  D2 @ 1/4 for 1/16 vel 104,
  D2 @ 5/8 for 1/16 vel 78,
  D2 @ 3/4 for 1/16 vel 100,
  D2 @ 7/8 for 1/32 vel 56
};
let SnareD = notes span 1 bars {
  D2 @ 3/4 for 1/16 vel 96
};

let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 44, F#5 @ 1/8 for 1/16 vel 36,
  F#5 @ 1/4 for 1/16 vel 40, F#5 @ 3/8 for 1/16 vel 34,
  F#5 @ 1/2 for 1/16 vel 44, F#5 @ 5/8 for 1/16 vel 36,
  F#5 @ 3/4 for 1/16 vel 40, F#5 @ 7/8 for 1/16 vel 34
};
let HatB = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 46, F#5 @ 1/16 for 1/16 vel 30,
  F#5 @ 1/8 for 1/16 vel 40, F#5 @ 3/16 for 1/16 vel 28,
  F#5 @ 1/4 for 1/16 vel 44, F#5 @ 5/16 for 1/16 vel 30,
  F#5 @ 3/8 for 1/16 vel 38, F#5 @ 7/16 for 1/16 vel 26,
  F#5 @ 1/2 for 1/16 vel 46, F#5 @ 9/16 for 1/16 vel 30,
  F#5 @ 5/8 for 1/16 vel 40, F#5 @ 11/16 for 1/16 vel 28,
  F#5 @ 3/4 for 1/16 vel 44, F#5 @ 13/16 for 1/16 vel 30,
  F#5 @ 7/8 for 1/16 vel 38, F#5 @ 15/16 for 1/16 vel 26
};
let TomFill = notes span 1 bars {
  A1 @ 1/2 for 1/8 vel 76,
  A1 @ 5/8 for 1/8 vel 86,
  G1 @ 3/4 for 1/8 vel 94,
  G1 @ 7/8 for 1/8 vel 104
};
let RiserCell = transpose(ArpEm, 24 st);

let KickA8 = repeat(KickA, 8);
let KickB8 = repeat(KickB, 8);
let KickD8 = repeat(KickD, 8);
let KickE8 = repeat(KickE, 8);
let KickH8 = sequence(repeat(KickE, 7), KickFill);
let ClickA8 = transpose(KickA8, 24 st);
let ClickB8 = transpose(KickB8, 24 st);
let ClickD8 = transpose(KickD8, 24 st);
let ClickE8 = transpose(KickE8, 24 st);
let ClickH8 = transpose(KickH8, 24 st);
let SnareA8 = repeat(SnareA, 8);
let SnareB8 = repeat(SnareB, 8);
let SnareD8 = repeat(SnareD, 8);
let HatA8 = repeat(HatA, 8);
let HatB8 = repeat(HatB, 8);

let Riser4 = repeat(RiserCell, 4);
let Riser8 = repeat(RiserCell, 8);

// --- processors -----------------------------------------------------------
processor KickEq = biquad {
  mode = lowshelf;
  frequency = 70 Hz;
  q = 0.7;
  gain = 5 dB;
};
processor KickComp = compressor {
  threshold = -18 dB;
  ratio = 5;
  attack = 2 ms;
  release = 80 ms;
  makeup = 3 dB;
};
processor ClickHp = biquad {
  mode = highpass;
  frequency = 2400 Hz;
  q = 0.7;
};
processor SnareHp = biquad {
  mode = highpass;
  frequency = 700 Hz;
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
  release = 120 ms;
  makeup = 2 dB;
};
processor LeadFilter = biquad {
  mode = lowpass;
  frequency = 7000 Hz;
  q = 0.9;
};
processor ArpFilter = biquad {
  mode = lowpass;
  frequency = 4800 Hz;
  q = 1.1;
};
processor LeadEcho = delay {
  time = 200 ms;
  feedback = 0.3;
  mix = 0.2;
};
processor Hall = reverb {
  room = 0.6;
  damping = 0.45;
  mix = 0.25;
};
processor MasterComp = compressor {
  threshold = -14 dB;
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

bus Echo {
  insert LeadEcho;
  gain = -9 dB;
}
bus Room {
  insert Hall;
  gain = -13 dB;
}

// --- tracks ---------------------------------------------------------------
track KickBody {
  asset = KickBodySample;
  role = percussion;
  gain = -2 dB;
  insert KickEq;
  insert KickComp;
}
track KickClick {
  asset = KickClickSample;
  role = percussion;
  gain = -11 dB;
  insert ClickHp;
}
track Snare {
  asset = SnareSample;
  role = percussion;
  gain = -5 dB;
  insert SnareHp;
  send 0.14 to Room;
}
track Hats {
  asset = HatSample;
  role = percussion;
  gain = -12 dB;
  pan = 0.18;
  insert HatHp;
}
track Toms {
  asset = TomSample;
  role = percussion;
  gain = -8 dB;
  pan = -0.3;
}
track Bass {
  asset = BassSine;
  role = bass;
  gain = -4 dB;
  insert BassComp;
  sidechain BassComp from KickBody;
}
track Lead {
  asset = LeadPulse;
  role = melodic;
  gain = -6 dB;
  pan = -0.08;
  insert LeadFilter;
  send 0.2 to Echo;
  send 0.08 to Room;
}
track Arp {
  asset = ArpLead;
  role = harmony;
  gain = -13 dB;
  pan = 0.22;
  insert ArpFilter;
  send 0.12 to Echo;
}
track Pad {
  asset = PadSynth;
  role = harmony;
  gain = -18 dB;
  pan = 0.32;
  send 0.28 to Room;
}
track Riser {
  asset = RiserSample;
  role = texture;
  gain = -19 dB;
  pan = -0.18;
}
master {
  insert MasterComp;
  insert MasterLimit;
  gain = -0.5 dB;
}

// --- macro dynamics -------------------------------------------------------
curve MasterArc on musical for 75 bars = keyframes {
  0: 0.55 linear,
  4: 0.62 linear,
  12: 0.8 linear,
  20: 0.84 linear,
  28: 0.72 linear,
  36: 0.96 linear,
  44: 1.0 linear,
  52: 0.7 linear,
  60: 0.94 linear,
  68: 1.0 linear,
  75: 0.0 smoothstep
};
curve LeadSweep on musical for 75 bars = keyframes {
  0: 700 linear,
  4: 1800 linear,
  12: 5200 linear,
  20: 7600 linear,
  28: 2400 linear,
  36: 6500 linear,
  44: 9000 linear,
  52: 1600 linear,
  60: 6200 linear,
  68: 9000 linear,
  75: 800 linear
};
curve RoomSize on musical for 75 bars = keyframes {
  0: 0.18 linear,
  12: 0.25 linear,
  28: 0.42 linear,
  44: 0.28 linear,
  52: 0.6 smoothstep,
  68: 0.2 linear,
  75: 0.55 smoothstep
};

// --- 4 + 8×8 + 7 = 75 bars ------------------------------------------------
section Intro(4 bars) {
  clip Arp "Intro arp" { play repeat(ArpEm, 4); }
  clip Pad "Intro pad" { play repeat(EmHarmony, 4); }
  clip Riser "Intro riser" { play Riser4; }
}

section A(8 bars) {
  clip Lead "Verse" { play VerseLead; }
  clip Arp "Verse arp" { play ArpVerse; }
  clip Bass "Verse bass" { play BassVerse; }
  clip KickBody "Kick A" { play KickA8; }
  clip KickClick "Click A" { play ClickA8; }
  clip Snare "Snare A" { play SnareA8; }
  clip Hats "Hats A" { play HatA8; }
}

section B(8 bars) {
  clip Lead "Chorus" { play ChorusLead; }
  clip Arp "Chorus arp" { play ArpChorus; }
  clip Bass "Chorus bass" { play BassChorus; }
  clip KickBody "Kick B" { play KickB8; }
  clip KickClick "Click B" { play ClickB8; }
  clip Snare "Snare B" { play SnareB8; }
  clip Hats "Hats B" { play HatB8; }
  clip Pad "Chorus pad" { play repeat(HarmonyChorus, 8); }
}

section C(8 bars) {
  clip Lead "Verse 2" { play VerseLead; }
  clip Arp "Verse arp 2" { play ArpVerse; }
  clip Bass "Verse bass 2" { play BassVerse; }
  clip KickBody "Kick C" { play KickB8; }
  clip KickClick "Click C" { play ClickB8; }
  clip Snare "Snare C" { play SnareB8; }
  clip Hats "Hats C" { play HatA8; }
}

section D(8 bars) {
  clip Arp "Bridge arp" { play ArpBridge; }
  clip Pad "Bridge pad" { play repeat(EmHarmony, 8); }
  clip Bass "Bridge bass" { play BassBridge; }
  clip KickBody "Kick D" { play KickD8; }
  clip KickClick "Click D" { play ClickD8; }
  clip Snare "Snare D" { play SnareD8; }
  clip Lead "Bridge" { play BridgeLead; }
}

section E(8 bars) {
  clip Lead "Drop" { play ChorusLead; }
  clip Arp "Drop arp" { play ArpChorus; }
  clip Bass "Drop bass" { play BassChorus; }
  clip KickBody "Kick E" { play KickE8; }
  clip KickClick "Click E" { play ClickE8; }
  clip Snare "Snare E" { play SnareB8; }
  clip Hats "Hats E" { play HatB8; }
  clip Pad "Drop pad" { play repeat(HarmonyChorus, 8); }
}

section F(8 bars) {
  clip Lead "Chorus reprise" { play ChorusLead; }
  clip Arp "Chorus arp 2" { play ArpChorus; }
  clip Bass "Chorus bass 2" { play BassChorus; }
  clip KickBody "Kick F" { play KickB8; }
  clip KickClick "Click F" { play ClickB8; }
  clip Snare "Snare F" { play SnareB8; }
  clip Hats "Hats F" { play HatB8; }
  clip Pad "Chorus pad 2" { play repeat(HarmonyChorus, 8); }
}

section G(8 bars) {
  clip Arp "Break arp" { play ArpBridge; }
  clip Pad "Break pad" { play repeat(EmHarmony, 8); }
  clip Bass "Break bass" { play BassVerse; }
  clip Lead "Break lead" { play BridgeLead; }
  clip Riser "Break riser" { play Riser8; }
  clip KickBody "Break kick" { play KickD8; }
  clip KickClick "Break click" { play ClickD8; }
}

section H(8 bars) {
  clip Lead "Final" { play ChorusLead; }
  clip Arp "Final arp" { play ArpChorus; }
  clip Bass "Final bass" { play BassChorus; }
  clip KickBody "Final kick" { play KickH8; }
  clip KickClick "Final click" { play ClickH8; }
  clip Snare "Final snare" { play SnareB8; }
  clip Hats "Final hats" { play HatB8; }
  clip Toms "Final toms" at 7 bars { play TomFill; }
  clip Pad "Final pad" { play repeat(HarmonyChorus, 8); }
}

section Outro(7 bars) {
  clip Lead "Outro lead" { play repeat(ArpEm, 7); }
  clip Arp "Outro arp" { play repeat(ArpEm, 7); }
  clip Pad "Outro pad" { play repeat(EmHarmony, 7); }
  clip Bass "Outro bass" { play repeat(BassEm, 7); }
  clip Riser "Outro riser" { play repeat(RiserCell, 7); }
}

arrangement {
  play Intro;
  play A;
  play B;
  play C;
  play D;
  play E;
  play F;
  play G;
  play H;
  play Outro;
}

automation Lead.LeadFilter.frequency = LeadSweep;
automation Arp.ArpFilter.frequency = LeadSweep;
automation master.volume = MasterArc;
automation Room.Hall.mix = RoomSize;

export midi("neon-cartridge.mid");
export wav("neon-cartridge.wav");
