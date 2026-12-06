// Intro/outro pattern study - 191 BPM, E minor, 64 bars = 80.42 s.
//
// Eight 8-bar sections, four intro approaches and four outro approaches.
// The harmonic/melodic material is deliberately simple so the arrangement
// shape is what you hear.

import "std/harmony.mpl";

project IntroOutroStudy {
  tempo = 191 bpm;
  meter = 4/4;
  key = E minor;
}

asset PianoInst = instrument("ConcertPiano");
asset FeltInst = instrument("FeltPiano");
asset StringInst = instrument("StringEnsemble");
asset ChoirInst = instrument("VitalChoir");
asset PadInst = instrument("VitalAurora");
asset DarkInst = instrument("VitalNocturne");
asset HaloInst = instrument("VitalHalo");
asset LeadInst = instrument("VitalSeraph");
asset SubInst = instrument("VitalAbyss");
asset KickSample = sample("DubstepKick");
asset SnareSample = sample("DubstepSnareClean");
asset HatSample = sample("HatDesign");
asset OpenSample = sample("OpenHat");
asset CrashSample = sample("CrashCymbal");
asset ImpactSample = sample("ImpactHit");
asset RiserSample = sample("RiserDrums");

processor PianoHp = biquad { mode = highpass; frequency = 80 Hz; q = 0.7; };
processor PianoChorus = chorus { rate = 0.28 Hz; depth = 0.28; mix = 0.14; };
processor StringHp = biquad { mode = highpass; frequency = 100 Hz; q = 0.7; };
processor StringChorus = chorus { rate = 0.2 Hz; depth = 0.34; mix = 0.2; };
processor StringWidth = stereowidth { width = 1.28; mono = 0.14; };
processor PadPhaser = phaser { rate = 0.13 Hz; depth = 0.7; feedback = 0.34; mix = 0.28; };
processor PadWidth = stereowidth { width = 1.38; mono = 0.2; };
processor LeadFilter = biquad { mode = lowpass; frequency = 11000 Hz; q = 0.75; };
processor LeadDrive = drive { drive = 2 dB; tone = 0.72; mix = 0.3; };
processor BassComp = compressor { threshold = -20 dB; ratio = 3.5; attack = 10 ms; release = 110 ms; makeup = 2.5 dB; };
processor KickEq = biquad { mode = lowshelf; frequency = 70 Hz; q = 0.7; gain = 4 dB; };
processor KickComp = compressor { threshold = -14 dB; ratio = 4; attack = 1.5 ms; release = 60 ms; makeup = 3 dB; };
processor HatHp = biquad { mode = highpass; frequency = 6200 Hz; q = 0.7; };
processor CrashHp = biquad { mode = highpass; frequency = 500 Hz; q = 0.7; };
processor RiserFilter = biquad { mode = highpass; frequency = 340 Hz; q = 0.7; };
processor Hall = reverb { room = 0.86; damping = 0.28; mix = 0.68; };
processor Plate = reverb { room = 0.52; damping = 0.48; mix = 0.5; };
processor MasterComp = compressor { threshold = -20 dB; ratio = 2.2; attack = 26 ms; release = 240 ms; makeup = 7 dB; };
processor MasterLimit = limiter { ceiling = -5 dB; attack = 5 ms; release = 120 ms; };
bus Space { insert Hall; gain = -10 dB; }
bus PlateBus { insert Plate; gain = -12 dB; }

let RWhole = rhythm { hit 1 whole };
let R8 = rhythm { hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8 };
let RStab = rhythm { rest 1/8, hit 1/8, rest 1/8, hit 1/8, rest 1/8, hit 1/8, rest 1/8, hit 1/8 };

let PadEm = cycle(RWhole, chordNotes("Em9", E3, E5, 5, 0), 48);
let PadC = cycle(RWhole, chordNotes("Cmaj9", C3, C5, 5, 0), 48);
let PadG = cycle(RWhole, chordNotes("G6", G2, G4, 5, 1), 48);
let PadD = cycle(RWhole, chordNotes("D/F#", D3, D5, 5, 0), 48);
let Pad4 = sequence(PadEm, PadC, PadG, PadD);
let Pad8 = repeat(Pad4, 2);

let ChoirEm = cycle(RWhole, chordNotes("Em9", E3, E5, 5, 1), 42);
let ChoirC = cycle(RWhole, chordNotes("Cmaj9", C3, C5, 5, 0), 42);
let ChoirG = cycle(RWhole, chordNotes("G6", G2, G4, 5, 0), 42);
let ChoirD = cycle(RWhole, chordNotes("D/F#", D3, D5, 5, 1), 42);
let Choir4 = sequence(ChoirEm, ChoirC, ChoirG, ChoirD);
let Choir8 = repeat(Choir4, 2);

let StrEm = cycle(RWhole, chordNotes("Em9", E2, E4, 4, 0), 40);
let StrC = cycle(RWhole, chordNotes("Cmaj9", C2, C4, 4, 0), 40);
let StrG = cycle(RWhole, chordNotes("G6", G1, G3, 4, 0), 40);
let StrD = cycle(RWhole, chordNotes("D/F#", D2, D4, 4, 0), 40);
let Str4 = sequence(StrEm, StrC, StrG, StrD);
let Str8 = repeat(Str4, 2);
let Str2 = sequence(StrG, StrD);

let SubEm = cycle(RWhole, chordNotes("Em9", E1, E2, 2, 0), 94);
let SubC = cycle(RWhole, chordNotes("Cmaj9", C2, C3, 2, 0), 94);
let SubG = cycle(RWhole, chordNotes("G6", G1, G2, 2, 0), 94);
let SubD = cycle(RWhole, chordNotes("D/F#", D2, D3, 2, 0), 94);
let Sub4 = sequence(SubEm, SubC, SubG, SubD);
let Sub8 = repeat(Sub4, 2);

let StudyTheme = notes span 4 bars {
  E5 @ 0 for 3/8 vel 88,
  G5 @ 3/8 for 1/8 vel 82,
  B5 @ 1/2 for 1/4 vel 90,
  A5 @ 3/4 for 1/8 vel 84,
  G5 @ 7/8 for 1/8 vel 82,
  F#5 @ 1 for 1/2 vel 86,
  E5 @ 3/2 for 1/4 vel 84,
  D5 @ 7/4 for 1/4 vel 82,
  E5 @ 2 for 1/4 vel 86,
  G5 @ 9/4 for 1/4 vel 88,
  C6 @ 5/2 for 1/2 vel 92,
  B5 @ 3 for 1/2 vel 88,
  E5 @ 7/2 for 1/2 vel 84
};
let StudyTheme2 = notes span 4 bars {
  B4 @ 0 for 1/4 vel 82,
  E5 @ 1/4 for 1/8 vel 84,
  G5 @ 3/8 for 1/8 vel 86,
  A5 @ 1/2 for 1/2 vel 90,
  G5 @ 1 for 1/4 vel 86,
  F#5 @ 5/4 for 1/4 vel 84,
  E5 @ 3/2 for 1/2 vel 86,
  D5 @ 2 for 1/4 vel 82,
  B4 @ 9/4 for 1/4 vel 80,
  E5 @ 5/2 for 1/2 vel 86,
  G5 @ 3 for 1/2 vel 88,
  E5 @ 7/2 for 1/2 vel 84
};

let Dark8 = notes span 8 bars {
  E1 @ 0 for 8 bars vel 38,
  B1 @ 0 for 8 bars vel 32
};
let Frag2 = notes span 2 bars {
  B5 @ 0 for 1/8 vel 58,
  E6 @ 1 for 1/8 vel 54
};
let Frag = notes span 8 bars {
  B5 @ 0 for 1/8 vel 58,
  E6 @ 1 for 1/8 vel 54,
  G6 @ 2 for 1/8 vel 52,
  B5 @ 3 for 1/8 vel 56,
  A5 @ 5 for 1/8 vel 52,
  E6 @ 6 for 1/8 vel 56,
  D6 @ 7 for 1/8 vel 50
};

let EndEm = notes span 1 bars {
  E2 @ 0 for 1 whole vel 70,
  B2 @ 0 for 1 whole vel 60,
  E3 @ 0 for 1 whole vel 58,
  G3 @ 0 for 1 whole vel 56,
  B3 @ 0 for 1 whole vel 54
};
let EndB = notes span 1 bars {
  B1 @ 0 for 1 whole vel 70,
  D#2 @ 0 for 1 whole vel 60,
  F#2 @ 0 for 1 whole vel 58,
  A2 @ 0 for 1 whole vel 56,
  C3 @ 0 for 1 whole vel 52
};

let KickA = notes span 1 bars {
  C2 @ 0 for 1/16 vel 124,
  C2 @ 3/8 for 1/16 vel 104,
  C2 @ 3/4 for 1/16 vel 112,
  C2 @ 7/8 for 1/16 vel 96
};
let Kick4 = repeat(KickA, 4);
let Kick8 = repeat(KickA, 8);
let SnareA = notes span 1 bars {
  D2 @ 1/2 for 1/8 vel 124,
  D2 @ 7/8 for 1/32 vel 44
};
let Snare4 = repeat(SnareA, 4);
let Snare8 = repeat(SnareA, 8);
let HatA = notes span 1 bars {
  F#5 @ 0 for 1/16 vel 30, F#5 @ 1/16 for 1/16 vel 20,
  F#5 @ 1/8 for 1/16 vel 26, F#5 @ 3/16 for 1/16 vel 18,
  F#5 @ 1/4 for 1/16 vel 30, F#5 @ 5/16 for 1/16 vel 20,
  F#5 @ 3/8 for 1/16 vel 26, F#5 @ 7/16 for 1/16 vel 18,
  F#5 @ 1/2 for 1/16 vel 32, F#5 @ 9/16 for 1/16 vel 20,
  F#5 @ 5/8 for 1/16 vel 26, F#5 @ 11/16 for 1/16 vel 18,
  F#5 @ 3/4 for 1/16 vel 30, F#5 @ 13/16 for 1/16 vel 20,
  F#5 @ 7/8 for 1/16 vel 26, F#5 @ 15/16 for 1/16 vel 18
};
let Hat8 = repeat(HatA, 8);
let OpenA = notes span 1 bars {
  D6 @ 1/8 for 1/16 vel 38,
  D6 @ 3/8 for 1/16 vel 36,
  D6 @ 5/8 for 1/16 vel 40,
  D6 @ 7/8 for 1/16 vel 36
};
let Open8 = repeat(OpenA, 8);
let Crash8 = notes span 8 bars { C6 @ 0 for 1/2 vel 68 };
let Crash1 = notes span 1 bars { C6 @ 0 for 1/2 vel 68 };
let Impact1 = notes span 1 bars { C1 @ 0 for 1/2 vel 126 };
let Riser4 = notes span 4 bars { C6 @ 0 for 4 bars vel 54 };

track Piano { asset = PianoInst; role = melodic; gain = -7 dB; insert PianoHp; insert PianoChorus; send 0.2 to Space; send 0.12 to PlateBus; }
track Felt { asset = FeltInst; role = harmony; gain = -12 dB; send 0.24 to Space; }
track Strings { asset = StringInst; role = harmony; gain = -10 dB; insert StringHp; insert StringChorus; insert StringWidth; send 0.3 to Space; }
track Choir { asset = ChoirInst; role = harmony; gain = -12 dB; send 0.38 to Space; }
track Pad { asset = PadInst; role = harmony; gain = -11 dB; insert PadPhaser; insert PadWidth; send 0.34 to Space; }
track Dark { asset = DarkInst; role = texture; gain = -14 dB; send 0.45 to Space; }
track Halo { asset = HaloInst; role = melodic; gain = -11 dB; send 0.3 to Space; }
track Lead { asset = LeadInst; role = melodic; gain = -6 dB; insert LeadDrive; insert LeadFilter; send 0.22 to Space; }
track Sub { asset = SubInst; role = bass; gain = -3 dB; insert BassComp; }
track Kick { asset = KickSample; role = percussion; gain = -2 dB; insert KickEq; insert KickComp; }
track Snare { asset = SnareSample; role = percussion; gain = -4 dB; send 0.12 to PlateBus; }
track Hats { asset = HatSample; role = percussion; gain = -15 dB; insert HatHp; }
track Open { asset = OpenSample; role = percussion; gain = -19 dB; insert HatHp; }
track Crash { asset = CrashSample; role = percussion; gain = -16 dB; insert CrashHp; send 0.3 to Space; }
track Impact { asset = ImpactSample; role = percussion; gain = -4 dB; send 0.22 to Space; }
track Riser { asset = RiserSample; role = texture; gain = -15 dB; insert RiserFilter; send 0.2 to Space; }

// 1. SOLO STATEMENT: one piano, complete phrase, no pad, no drums.
section IntroSolo(8 bars) {
  clip Piano "Solo A" { play StudyTheme; }
  clip Piano "Solo B" at 4 bars { play StudyTheme2; }
}

// 2. PULSE BUILD: kick/hat/sub from bar 1; strings enter at 2, lead at 4.
section IntroPulse(8 bars) {
  clip Kick "Pulse Kick" { play Kick8; }
  clip Hats "Pulse Hats" { play Hat8; }
  clip Sub "Pulse Sub" { play Sub8; }
  clip Strings "Pulse Strings A" at 2 bars { play Str4; }
  clip Strings "Pulse Strings B" at 6 bars { play Str2; }
  clip Lead "Pulse Lead" at 4 bars { play StudyTheme; }
  clip Crash "Pulse Crash" at 7 bars { play Crash1; }
  clip Impact "Pulse Impact" at 7 bars { play Impact1; }
}

// 3. FRAGMENTED MEMORY: isolated bell notes, noise bed, no drums until impact.
section IntroFragmented(8 bars) {
  clip Dark "Frag Dark" { play Dark8; }
  clip Halo "Frag Halo" { play Frag; }
  clip Riser "Frag Riser" at 4 bars { play Riser4; }
  clip Impact "Frag Impact" at 7 bars { play Impact1; }
}

// 4. DRONE BLOOM: no melody until bar 6, no drums at all.
section IntroDrone(8 bars) {
  clip Pad "Drone Pad" { play Pad8; }
  clip Choir "Drone Choir" { play Choir8; }
  clip Dark "Drone Dark" { play Dark8; }
  clip Halo "Drone Halo" at 6 bars { play Frag2; }
  clip Impact "Drone Impact" at 7 bars { play Impact1; }
}

// 5. DISSOLVE: full band for 4 bars, then strip to piano/strings/felt.
section OutroDissolve(8 bars) {
  clip Kick "Dissolve Kick" { play Kick4; }
  clip Snare "Dissolve Snare" { play Snare4; }
  clip Hats "Dissolve Hats" { play Hat8; }
  clip Sub "Dissolve Sub" { play Sub4; }
  clip Pad "Dissolve Pad" { play Pad4; }
  clip Choir "Dissolve Choir" { play Choir4; }
  clip Piano "Dissolve Piano A" { play StudyTheme; }
  clip Piano "Dissolve Piano B" at 4 bars { play StudyTheme2; }
  clip Strings "Dissolve Strings" at 4 bars { play Str4; }
  clip Felt "Dissolve Felt" at 4 bars { play StudyTheme2; }
  clip Choir "Dissolve End" at 7 bars { play EndEm; }
}

// 6. SUDDEN CUT: full band for 7 bars, impact on bar 7, nothing after.
section OutroCut(8 bars) {
  clip Kick "Cut Kick" { play Kick8; }
  clip Snare "Cut Snare" { play Snare8; }
  clip Hats "Cut Hats" { play Hat8; }
  clip Open "Cut Open" { play Open8; }
  clip Sub "Cut Sub" { play Sub8; }
  clip Pad "Cut Pad" { play Pad8; }
  clip Choir "Cut Choir" { play Choir8; }
  clip Lead "Cut Lead A" { play StudyTheme; }
  clip Lead "Cut Lead B" at 4 bars { play StudyTheme2; }
  clip Impact "Cut Impact" at 7 bars { play Impact1; }
}

// 7. UNRESOLVED LOOP: full 4 bars, then piano/choir, end on B7b9 (no tonic).
section OutroUnresolved(8 bars) {
  clip Kick "Unresolved Kick" { play Kick4; }
  clip Snare "Unresolved Snare" { play Snare4; }
  clip Hats "Unresolved Hats" { play Hat8; }
  clip Sub "Unresolved Sub" { play Sub4; }
  clip Pad "Unresolved Pad" { play Pad4; }
  clip Choir "Unresolved Choir" { play Choir4; }
  clip Piano "Unresolved Piano A" { play StudyTheme; }
  clip Piano "Unresolved Piano B" at 4 bars { play StudyTheme2; }
  clip Strings "Unresolved Strings" at 4 bars { play Str4; }
  clip Choir "Unresolved End" at 7 bars { play EndB; }
}

// 8. RETURN TO INTRO: solo piano, strings/choir enter, final E minor chord.
section OutroReturn(8 bars) {
  clip Piano "Return Piano A" { play StudyTheme; }
  clip Piano "Return Piano B" at 4 bars { play StudyTheme2; }
  clip Strings "Return Strings" at 4 bars { play Str4; }
  clip Choir "Return Choir" at 4 bars { play Choir4; }
  clip Felt "Return Felt" at 4 bars { play StudyTheme2; }
  clip Choir "Return End" at 7 bars { play EndEm; }
}

arrangement {
  play IntroSolo;
  play IntroPulse;
  play IntroFragmented;
  play IntroDrone;
  play OutroDissolve;
  play OutroCut;
  play OutroUnresolved;
  play OutroReturn;
}

master {
  insert MasterComp;
  insert MasterLimit;
  gain = 1.8 dB;
}

export wav("intro-outro-study.wav");
