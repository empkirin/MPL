// LUMENFALL / 光坠
// A piano-only artcore piece. 188 BPM, F# minor, 4/4 with a 16-bar 7/8 break,
// final lift +2 semitones to G# minor. 568 beats = 142 whole notes = 181.3 s.
//
// There is one instrument family in the whole piece: the piano. Every role that
// an artcore arrangement normally gives to a synth, a string section or a drum
// kit is played by the piano itself:
//   bass       -> low concert piano, octave eighths
//   drums      -> prepared felt piano, bitcrushed, gated short
//   pad/choir  -> felt piano, wide voicings, long hall
//   lead       -> concert piano, bright register, plate + ping-pong throw
//   harmonica  -> high concert piano, very low velocity, long hall
//
// Form:
//   Intro (12)      first light: wrong-key A-major fragment, then F# minor
//   VerseA (16)     glass thread: theme A, 3-against-4 hemiola
//   VerseA2 (16)    counterthread: canon at the octave, contrary counterline
//   Lift (8)        arpeggio acceleration, cluster roll, one silent bar
//   Drop1 (16)      hammerfall: theme B, prepared-piano kit
//   Break (16 x 7/8) seven: theme C in 3+2+2, metric rupture
//   Bridge (8)      underwater: augmented theme A, pedal point
//   Build (8)       filament: acceleration and a one-beat hole
//   Drop2 (16)      shatterlight: stretto canon, theme A counterline
//   Final (16)      lift: G# minor, theme D, contrary counterline
//   Outro (12)      afterlight: dissolve, unresolved 9th

project Lumenfall {
  tempo = 188 bpm;
  meter = 4/4;
  key = F# minor;
}

// --- instruments: piano family only ----------------------------------------
asset GrandInst  = instrument("ConcertPiano");
asset FeltInst   = instrument("FeltPiano");

// --- processors ------------------------------------------------------------
processor GrandHp = biquad { mode = highpass; frequency = 62 Hz; q = 0.7; };
processor GrandTone = biquad { mode = peaking; frequency = 2900 Hz; q = 0.85; gain = 2.4 dB; };
processor GrandWarm = biquad { mode = peaking; frequency = 240 Hz; q = 0.9; gain = -1.4 dB; };
processor GrandChorus = chorus { rate = 0.27 Hz; depth = 0.24; mix = 0.12; };
processor GrandLp = biquad { mode = lowpass; frequency = 12000 Hz; q = 0.72; };

processor WeaveHp = biquad { mode = highpass; frequency = 190 Hz; q = 0.7; };
processor WeaveLp = biquad { mode = lowpass; frequency = 7200 Hz; q = 0.7; };
processor WeaveScoop = biquad { mode = peaking; frequency = 1600 Hz; q = 1.1; gain = -1.6 dB; };

processor FeltHp = biquad { mode = highpass; frequency = 105 Hz; q = 0.7; };
processor DeepHp = biquad { mode = highpass; frequency = 36 Hz; q = 0.65; };
processor DeepLp = biquad { mode = lowpass; frequency = 1900 Hz; q = 0.7; };
processor FeltLp = biquad { mode = lowpass; frequency = 4300 Hz; q = 0.7; };
processor FeltTone = biquad { mode = peaking; frequency = 620 Hz; q = 0.8; gain = 2.0 dB; };

processor BassHp = biquad { mode = highpass; frequency = 38 Hz; q = 0.65; };
processor BassLp = biquad { mode = lowpass; frequency = 320 Hz; q = 0.7; };
processor BassShelf = biquad { mode = lowshelf; frequency = 90 Hz; q = 0.7; gain = 1.2 dB; };
processor BassComp = compressor { threshold = -18 dB; ratio = 3.2; attack = 12 ms; release = 140 ms; makeup = 1.5 dB; };

processor PrepCrush = bitcrusher { bits = 6; downsample = 3; mix = 0.5; };
processor PrepBand = biquad { mode = highpass; frequency = 65 Hz; q = 0.8; };
processor PrepBody = biquad { mode = peaking; frequency = 220 Hz; q = 1.2; gain = 2.4 dB; };
processor PrepComp = compressor { threshold = -20 dB; ratio = 4.0; attack = 2 ms; release = 70 ms; makeup = 3.6 dB; };
processor PrepLp = biquad { mode = lowpass; frequency = 5200 Hz; q = 0.75; };

processor SparkHp = biquad { mode = highpass; frequency = 900 Hz; q = 0.7; };
processor SparkChorus = chorus { rate = 0.19 Hz; depth = 0.3; mix = 0.2; };

processor GhostLp = biquad { mode = lowpass; frequency = 5200 Hz; q = 0.7; };
processor GhostDelay = pingpong { time = 245 ms; feedback = 0.34; mix = 0.3; };
processor MirrorLp = biquad { mode = lowpass; frequency = 6400 Hz; q = 0.7; };
processor MirrorChorus = chorus { rate = 0.15 Hz; depth = 0.28; mix = 0.16; };

processor ClusterLp = biquad { mode = lowpass; frequency = 3000 Hz; q = 0.8; };
processor ClusterHp = biquad { mode = highpass; frequency = 100 Hz; q = 0.7; };
processor ClusterTone = biquad { mode = peaking; frequency = 230 Hz; q = 1.1; gain = -2.6 dB; };
processor ClusterDrive = drive { drive = 5 dB; tone = 0.55; mix = 0.45; };

processor Hall = reverb { room = 0.87; damping = 0.26; mix = 0.62; };
processor Plate = reverb { room = 0.52; damping = 0.46; mix = 0.48; };
processor BigHall = reverb { room = 0.94; damping = 0.2; mix = 0.72; };
processor EchoBusProc = pingpong { time = 245 ms; feedback = 0.3; mix = 0.22; };

processor MasterGlue = compressor { threshold = -23 dB; ratio = 2.8; attack = 22 ms; release = 210 ms; makeup = 3.6 dB; };
processor MasterTone = biquad { mode = highshelf; frequency = 8200 Hz; q = 0.7; gain = -1.4 dB; };
processor MasterWarm = biquad { mode = peaking; frequency = 260 Hz; q = 0.8; gain = 0.8 dB; };
processor MasterWidth = stereowidth { width = 1.14; mono = 0.13; };
processor MasterLimit = limiter { ceiling = -9.95 dB; attack = 4 ms; release = 110 ms; };

bus Space { insert Hall; gain = -11 dB; }
bus PlateBus { insert Plate; gain = -14 dB; }
bus Cavern { insert BigHall; gain = -15 dB; }
bus EchoBus { insert EchoBusProc; gain = -16 dB; }

// --- expression curves -----------------------------------------------------
curve SoftOpen on relative = smoothstep(0.55, 0.92);
curve CloseSoft on relative = smoothstep(1.0, 0.58);
curve Breath on relative = linear(0.86, 1.0);
curve Hum on relative = keyframes {
  0: 0.0 linear,
  1/3: 0.012 linear,
  2/3: -0.01 linear,
  1: 0.0 linear
};
curve ShortGate on relative = linear(0.32, 0.3);
curve VeryShortGate on relative = linear(0.14, 0.12);
curve SwellIntro on relative = linear(1.9, 1.7);
curve SwellBreak on relative = linear(1.3, 1.26);
curve SwellBridge on relative = linear(1.9, 1.72);
curve SwellOutro on relative = linear(1.58, 1.18);

// --- rhythm bank -----------------------------------------------------------
let R8 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8,
  hit 1/8, hit 1/8, hit 1/8, hit 1/8
};
let R8A = rhythm {
  hit 1/8 accent 3, hit 1/8, hit 1/8 accent 1, hit 1/8,
  hit 1/8 accent 2, hit 1/8, hit 1/8 accent 1, hit 1/8
};
let R16A = rhythm {
  hit 1/16 accent 3, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16 accent 2, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16 accent 3, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16 accent 2, hit 1/16, hit 1/16, hit 1/16
};
let R16S = rhythm {
  hit 1/16 accent 3, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16 accent 2, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16 accent 3, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16 accent 1, hit 1/16, hit 1/16, hit 1/16
};
let R3 = rhythm { hit 3/8, hit 3/8, hit 1/4 };

// ===========================================================================
// HARMONY, VERSES AND DROPS (F# minor)
//   A: F#m9 | Dmaj9 | A6 | E6/G# | Bm11 | C#7b9 | Dmaj7#11 | E6add9
//   B: F#m9 | Dmaj9 | Bm11 | C#7b9 | Gmaj7#11 | Dmaj7#11 | E6 | C#7b9
// ===========================================================================

// --- wide broken-chord piano, low/mid band ---------------------------------
let ArpFsm9 = cycle(R16A, [F#2, C#3, F#3, A3, C#4, E4, C#4, A3], 58);
let ArpDmaj9 = cycle(R16A, [D2, A2, D3, F#3, A3, C#4, A3, F#3], 58);
let ArpA6 = cycle(R16A, [A2, E3, A3, C#4, E4, F#4, E4, C#4], 60);
let ArpE6 = cycle(R16A, [G#2, B2, E3, G#3, C#4, E4, C#4, G#3], 58);
let ArpBm11 = cycle(R16A, [B2, F#3, B3, D4, F#4, E4, D4, A3], 58);
let ArpCs7b9 = cycle(R16A, [C#3, G#3, C#4, E#4, G#4, E#4, C#4, D4], 58);
let ArpDmaj7s11 = cycle(R16A, [D3, A3, D4, F#4, G#4, F#4, D4, A3], 58);
let ArpE6add9 = cycle(R16A, [E2, B2, E3, G#3, C#4, G#3, E3, B2], 58);

let WeaveA = sequence(
  ArpFsm9, ArpDmaj9, ArpA6, ArpE6,
  ArpBm11, ArpCs7b9, ArpDmaj7s11, ArpE6add9
);
let WeaveA16 = sequence(WeaveA, WeaveA);
let WeaveAHi = transpose(WeaveA, 12 st);

// --- high broken-chord piano, drop band ------------------------------------
let DArpFsm9 = cycle(R16A, [F#3, C#4, F#4, A4, C#5, E5, C#5, A4], 54);
let DArpDmaj9 = cycle(R16A, [D3, A3, D4, F#4, A4, C#5, A4, F#4], 54);
let DArpBm11 = cycle(R16A, [B3, F#4, B4, D5, F#5, E5, D5, A4], 54);
let DArpCs7b9 = cycle(R16A, [C#4, G#4, C#5, E#5, G#5, E#5, C#5, D5], 54);
let DArpGmaj7s11 = cycle(R16A, [G3, D4, F#4, B4, C#5, B4, G4, D4], 54);
let DArpDmaj7s11 = cycle(R16A, [D3, A3, D4, F#4, G#4, F#4, D4, A3], 54);
let DArpE6 = cycle(R16A, [E3, B3, E4, G#4, C#5, G#4, E4, B3], 54);

let DropArpA = sequence(
  DArpFsm9, DArpDmaj9, DArpBm11, DArpCs7b9,
  DArpGmaj7s11, DArpDmaj7s11, DArpE6, DArpCs7b9
);
let DropArpA16 = sequence(DropArpA, DropArpA);
// H_B: the same 8 bars with the Neapolitan at bar 5 and the dominant held.
let DropArpB = sequence(
  DArpFsm9, DArpDmaj9, DArpBm11, DArpCs7b9,
  DArpGmaj7s11, DArpCs7b9, DArpDmaj7s11, DArpE6
);
let DropArpB16 = sequence(DropArpB, DropArpB);

// --- bass: verse (whole-note roots, fifth on beat 3) ------------------------
let BassA8 = notes span 8 bars {
  F#1 @ 0 for 1 whole vel 94,   C#2 @ 1/2 for 1/2 vel 76,
  D2  @ 1 for 1 whole vel 92,   A1  @ 3/2 for 1/2 vel 76,
  A1  @ 2 for 1 whole vel 92,   E2  @ 5/2 for 1/2 vel 76,
  E1  @ 3 for 1 whole vel 94,   B1  @ 7/2 for 1/2 vel 76,
  B1  @ 4 for 1 whole vel 92,   F#2 @ 9/2 for 1/2 vel 76,
  C#2 @ 5 for 1 whole vel 94,   G#2 @ 11/2 for 1/2 vel 76,
  D2  @ 6 for 1 whole vel 92,   A1  @ 13/2 for 1/2 vel 76,
  E1  @ 7 for 1 whole vel 94,   B1  @ 15/2 for 1/2 vel 76
};
let BassA16 = sequence(BassA8, BassA8);

// --- bass: drop (octave eighths) -------------------------------------------
let BassDropFsm = cycle(R8A, [F#1, F#2], 96);
let BassDropD = cycle(R8A, [D2, D3], 94);
let BassDropA = cycle(R8A, [A1, A2], 92);
let BassDropE = cycle(R8A, [E1, E2], 96);
let BassDropB = cycle(R8A, [B1, B2], 94);
let BassDropCs = cycle(R8A, [C#2, C#3], 96);
let BassDropG = cycle(R8A, [G2, G3], 92);

let DropBassA8 = sequence(
  BassDropFsm, BassDropD, BassDropB, BassDropCs,
  BassDropG, BassDropD, BassDropE, BassDropCs
);
let DropBassA16 = sequence(DropBassA8, DropBassA8);

// ===========================================================================
// THEMES
// ===========================================================================

// Theme A: longing. Neighbour cell C#-D-C#, m6 leap G#4 -> F#5 in bar 4,
// question unresolved on the 9th, answer cadences on A.
let ThemeA = notes span 8 bars {
  C#5 @ 0 for 1/4 vel 88,   D5 @ 1/4 for 1/8 vel 78,
  C#5 @ 3/8 for 1/8 vel 82, A4 @ 1/2 for 1/2 vel 86,
  F#4 @ 1 for 1/4 vel 84,   A4 @ 5/4 for 1/8 vel 82,
  B4 @ 11/8 for 1/8 vel 80, C#5 @ 3/2 for 1/2 vel 84,
  E5 @ 2 for 1/4 vel 90,    C#5 @ 9/4 for 1/8 vel 82,
  B4 @ 19/8 for 1/8 vel 78, A4 @ 5/2 for 1/2 vel 84,
  G#4 @ 3 for 1/4 vel 82,   B4 @ 13/4 for 1/4 vel 84,
  F#5 @ 7/2 for 1/2 vel 90,
  D5 @ 4 for 1/4 vel 88,    C#5 @ 17/4 for 1/8 vel 80,
  B4 @ 35/8 for 1/8 vel 84, F#4 @ 9/2 for 1/2 vel 82,
  E#5 @ 5 for 1/4 vel 92,   D5 @ 21/4 for 1/8 vel 80,
  C#5 @ 43/8 for 1/8 vel 84, G#4 @ 11/2 for 1/2 vel 84,
  A4 @ 6 for 1/4 vel 82,    B4 @ 25/4 for 1/8 vel 78,
  C#5 @ 51/8 for 1/8 vel 82, E5 @ 13/2 for 1/2 vel 86,
  F#5 @ 7 for 1/2 vel 94,   E5 @ 15/2 for 1/8 vel 84,
  C#5 @ 61/8 for 1/8 vel 82, A4 @ 31/4 for 1/4 vel 80
};

// Theme A2: same head, new tail; the answer sinks to the tonic region.
let ThemeA2 = notes span 8 bars {
  C#5 @ 0 for 1/4 vel 86,   D5 @ 1/4 for 1/8 vel 76,
  C#5 @ 3/8 for 1/8 vel 80, A4 @ 1/2 for 1/2 vel 84,
  F#4 @ 1 for 1/4 vel 82,   A4 @ 5/4 for 1/8 vel 80,
  B4 @ 11/8 for 1/8 vel 78, C#5 @ 3/2 for 1/2 vel 82,
  E5 @ 2 for 1/4 vel 88,    C#5 @ 9/4 for 1/8 vel 80,
  B4 @ 19/8 for 1/8 vel 76, A4 @ 5/2 for 1/2 vel 82,
  G#4 @ 3 for 1/4 vel 80,   B4 @ 13/4 for 1/4 vel 82,
  F#5 @ 7/2 for 1/2 vel 88,
  D5 @ 4 for 1/4 vel 86,    E5 @ 17/4 for 1/8 vel 82,
  D5 @ 35/8 for 1/8 vel 80, B4 @ 9/2 for 1/2 vel 84,
  C#5 @ 5 for 1/4 vel 88,   B4 @ 21/4 for 1/8 vel 78,
  A4 @ 43/8 for 1/8 vel 82, E#4 @ 11/2 for 1/2 vel 86,
  F#4 @ 6 for 1/4 vel 82,   A4 @ 25/4 for 1/8 vel 78,
  C#5 @ 51/8 for 1/8 vel 82, D5 @ 13/2 for 1/2 vel 86,
  E5 @ 7 for 1/4 vel 90,    C#5 @ 29/4 for 1/8 vel 82,
  B4 @ 59/8 for 1/8 vel 80, G#4 @ 15/2 for 1/4 vel 82,
  F#4 @ 31/4 for 1/4 vel 84
};

// Theme B: defiance. Syncopated pairs, peak on C#6, question on the dominant,
// answer cadences low on F#4.
let ThemeB = notes span 8 bars {
  F#5 @ 0 for 1/8 vel 100,   A5 @ 1/8 for 1/8 vel 92,
  C#6 @ 1/4 for 1/2 vel 104, B5 @ 3/4 for 1/8 vel 90,
  A5 @ 7/8 for 1/8 vel 88,
  D6 @ 1 for 1/4 vel 106,    C#6 @ 5/4 for 1/8 vel 92,
  A5 @ 11/8 for 1/8 vel 88,  F#5 @ 3/2 for 1/2 vel 96,
  F#5 @ 2 for 1/8 vel 96,    A5 @ 17/8 for 1/8 vel 88,
  D6 @ 9/4 for 1/4 vel 102,  C#6 @ 5/2 for 1/8 vel 90,
  B5 @ 21/8 for 1/8 vel 88,  A5 @ 11/4 for 1/2 vel 94,
  G#5 @ 3 for 1/4 vel 96,    F#5 @ 13/4 for 1/8 vel 90,
  E#5 @ 27/8 for 1/8 vel 92, C#5 @ 7/2 for 1/2 vel 98,
  D5 @ 4 for 1/4 vel 94,     F#5 @ 17/4 for 1/8 vel 90,
  B5 @ 35/8 for 1/8 vel 94,  A5 @ 9/2 for 1/2 vel 92,
  E#5 @ 5 for 1/4 vel 96,    G#5 @ 21/4 for 1/8 vel 90,
  B5 @ 43/8 for 1/8 vel 92,  C#6 @ 11/2 for 1/2 vel 100,
  A5 @ 6 for 1/4 vel 94,     F#5 @ 25/4 for 1/8 vel 88,
  E5 @ 51/8 for 1/8 vel 86,  D5 @ 13/2 for 1/2 vel 90,
  E5 @ 7 for 1/4 vel 90,     C#5 @ 29/4 for 1/8 vel 84,
  B4 @ 59/8 for 1/8 vel 82,  F#4 @ 15/2 for 1/2 vel 86
};

// Theme B2: rhythmic diminution of the same identity, one 16th turn per beat.
let ThemeB2 = notes span 8 bars {
  F#5 @ 0 for 1/8 vel 98,    G#5 @ 1/8 for 1/16 vel 86,
  A5 @ 3/16 for 1/16 vel 88, C#6 @ 1/4 for 1/4 vel 104,
  B5 @ 1/2 for 1/8 vel 90,   A5 @ 5/8 for 1/8 vel 88,
  F#5 @ 3/4 for 1/4 vel 92,
  D6 @ 1 for 1/4 vel 104,    C#6 @ 5/4 for 1/8 vel 90,
  B5 @ 11/8 for 1/8 vel 88,  A5 @ 3/2 for 1/8 vel 90,
  F#5 @ 13/8 for 1/8 vel 88, E5 @ 7/4 for 1/4 vel 84,
  F#5 @ 2 for 1/8 vel 94,    A5 @ 17/8 for 1/8 vel 88,
  D6 @ 9/4 for 1/4 vel 100,  C#6 @ 5/2 for 1/8 vel 90,
  B5 @ 21/8 for 1/8 vel 88,  A5 @ 11/4 for 1/2 vel 92,
  G#5 @ 3 for 1/8 vel 94,    E#5 @ 25/8 for 1/8 vel 86,
  C#6 @ 13/4 for 1/4 vel 100, B5 @ 7/2 for 1/4 vel 90,
  G#5 @ 15/4 for 1/4 vel 88,
  D5 @ 4 for 1/4 vel 92,     F#5 @ 17/4 for 1/8 vel 88,
  B5 @ 35/8 for 1/8 vel 92,  A5 @ 9/2 for 1/2 vel 90,
  E#5 @ 5 for 1/4 vel 94,    G#5 @ 21/4 for 1/8 vel 88,
  C#6 @ 43/8 for 1/8 vel 92, B5 @ 11/2 for 1/4 vel 90,
  E#5 @ 23/4 for 1/4 vel 88,
  A5 @ 6 for 1/8 vel 92,     F#5 @ 49/8 for 1/8 vel 86,
  D6 @ 25/4 for 1/2 vel 98,  C#6 @ 27/4 for 1/4 vel 90,
  B5 @ 7 for 1/2 vel 94,     A5 @ 15/2 for 1/4 vel 88,
  F#5 @ 31/4 for 1/4 vel 92
};

// Theme C: fragility in 7/8, grouping 3+2+2. Four bars = 7/2 whole.
let ThemeC1 = notes span 7/2 whole {
  F#4 @ 0 for 3/8 vel 78,    A4 @ 3/8 for 1/4 vel 72,
  C#5 @ 5/8 for 1/4 vel 74,
  D5 @ 7/8 for 3/8 vel 82,   C#5 @ 10/8 for 1/4 vel 74,
  A4 @ 12/8 for 1/4 vel 72,
  B4 @ 14/8 for 3/8 vel 80,  D5 @ 17/8 for 1/4 vel 74,
  F#4 @ 19/8 for 1/4 vel 72,
  G#4 @ 21/8 for 3/8 vel 76, E#4 @ 24/8 for 1/4 vel 70,
  C#5 @ 26/8 for 1/4 vel 74
};
let ThemeC2 = notes span 7/2 whole {
  A4 @ 0 for 3/8 vel 84,     C#5 @ 3/8 for 1/4 vel 78,
  F#5 @ 5/8 for 1/4 vel 80,
  D5 @ 7/8 for 3/8 vel 86,   F#5 @ 10/8 for 1/4 vel 80,
  E5 @ 12/8 for 1/4 vel 78,
  B4 @ 14/8 for 3/8 vel 84,  D5 @ 17/8 for 1/4 vel 78,
  F#5 @ 19/8 for 1/4 vel 82,
  E#5 @ 21/8 for 3/8 vel 88, G#5 @ 24/8 for 1/4 vel 84,
  D6 @ 26/8 for 1/4 vel 90
};
let ThemeC1Low = transpose(ThemeC1, -12 st);
let ThemeC2Low = transpose(ThemeC2, -12 st);

// Theme D: catharsis in G# minor. Broad pulses, rising to B5 in bar 7.
let ThemeD = notes span 8 bars {
  G#4 @ 0 for 1/2 vel 88,    B4 @ 1/2 for 1/4 vel 84,
  D#5 @ 3/4 for 1/4 vel 86,
  E5 @ 1 for 1/2 vel 90,     D#5 @ 3/2 for 1/4 vel 84,
  C#5 @ 7/4 for 1/4 vel 82,
  D#5 @ 2 for 1/2 vel 88,    F#5 @ 5/2 for 1/4 vel 86,
  G#5 @ 11/4 for 1/4 vel 90,
  F#5 @ 3 for 1/2 vel 90,    E5 @ 7/2 for 1/4 vel 84,
  C#5 @ 15/4 for 1/4 vel 82,
  B4 @ 4 for 1/2 vel 86,     D#5 @ 9/2 for 1/4 vel 84,
  F#5 @ 19/4 for 1/4 vel 88,
  A#4 @ 5 for 1/2 vel 86,    C#5 @ 11/2 for 1/4 vel 82,
  E5 @ 23/4 for 1/4 vel 86,
  G#5 @ 6 for 1/2 vel 94,    F#5 @ 13/2 for 1/4 vel 88,
  B5 @ 27/4 for 1/4 vel 98,
  A#5 @ 7 for 1/2 vel 96,    G#5 @ 15/2 for 1/4 vel 90,
  F#5 @ 31/4 for 1/4 vel 88
};
let ThemeD2 = notes span 8 bars {
  D#5 @ 0 for 1/2 vel 92,    F#5 @ 1/2 for 1/4 vel 88,
  G#5 @ 3/4 for 1/4 vel 90,
  B5 @ 1 for 1/2 vel 96,     A#5 @ 3/2 for 1/4 vel 88,
  G#5 @ 7/4 for 1/4 vel 86,
  F#5 @ 2 for 1/2 vel 92,    D#5 @ 5/2 for 1/4 vel 86,
  B4 @ 11/4 for 1/4 vel 84,
  C#5 @ 3 for 1/2 vel 88,    A#4 @ 7/2 for 1/4 vel 82,
  F#4 @ 15/4 for 1/4 vel 84,
  B4 @ 4 for 1/2 vel 88,     E5 @ 9/2 for 1/4 vel 86,
  G#5 @ 19/4 for 1/4 vel 90,
  A#5 @ 5 for 1/2 vel 94,    C#5 @ 11/2 for 1/4 vel 84,
  E5 @ 23/4 for 1/4 vel 88,
  B5 @ 6 for 1/2 vel 98,     A#5 @ 13/2 for 1/4 vel 90,
  F#5 @ 27/4 for 1/4 vel 88,
  G#5 @ 7 for 1/2 vel 92,    E5 @ 15/2 for 1/4 vel 84,
  C#5 @ 31/4 for 1/4 vel 86
};

// ===========================================================================
// COUNTERLINES
// ===========================================================================
let CounterA = notes span 8 bars {
  F#4 @ 0 for 1/2 vel 70,    E4 @ 1/2 for 1/2 vel 68,
  D4 @ 1 for 1/2 vel 70,     A3 @ 3/2 for 1/2 vel 66,
  C#4 @ 2 for 1/2 vel 70,    B3 @ 5/2 for 1/2 vel 66,
  G#3 @ 3 for 1/2 vel 68,    E3 @ 7/2 for 1/2 vel 66,
  F#3 @ 4 for 1/2 vel 70,    D4 @ 9/2 for 1/2 vel 68,
  E#4 @ 5 for 1/2 vel 72,    C#4 @ 11/2 for 1/2 vel 68,
  A3 @ 6 for 1/2 vel 66,     D4 @ 13/2 for 1/2 vel 68,
  E4 @ 7 for 1/2 vel 70,     B3 @ 15/2 for 1/2 vel 66
};

let CounterDrop = notes span 8 bars {
  C#4 @ 0 for 1/4 vel 76,    A3 @ 1/4 for 1/4 vel 72,
  F#3 @ 1/2 for 1/2 vel 74,
  A3 @ 1 for 1/4 vel 74,     F#3 @ 5/4 for 1/4 vel 70,
  D3 @ 3/2 for 1/2 vel 72,
  E3 @ 2 for 1/4 vel 74,     C#4 @ 9/4 for 1/4 vel 72,
  A3 @ 5/2 for 1/2 vel 70,
  B3 @ 3 for 1/4 vel 72,     G#3 @ 13/4 for 1/4 vel 70,
  E3 @ 7/2 for 1/2 vel 68,
  F#3 @ 4 for 1/4 vel 74,    D4 @ 17/4 for 1/4 vel 72,
  B3 @ 9/2 for 1/2 vel 70,
  E#4 @ 5 for 1/4 vel 76,    C#4 @ 21/4 for 1/4 vel 72,
  G#3 @ 11/2 for 1/2 vel 70,
  A3 @ 6 for 1/4 vel 72,     D4 @ 25/4 for 1/4 vel 74,
  F#3 @ 13/2 for 1/2 vel 70,
  E4 @ 7 for 1/4 vel 72,     B3 @ 29/4 for 1/4 vel 70,
  E3 @ 15/2 for 1/2 vel 68
};

let CounterFinal = notes span 8 bars {
  D#4 @ 0 for 1/2 vel 74,    B3 @ 1/2 for 1/2 vel 70,
  A#3 @ 1 for 1/2 vel 72,    G#3 @ 3/2 for 1/2 vel 68,
  F#3 @ 2 for 1/2 vel 72,    E3 @ 5/2 for 1/2 vel 68,
  C#3 @ 3 for 1/2 vel 70,    F#3 @ 7/2 for 1/2 vel 72,
  G#3 @ 4 for 1/2 vel 72,    B3 @ 9/2 for 1/2 vel 70,
  A#3 @ 5 for 1/2 vel 74,    C#4 @ 11/2 for 1/2 vel 72,
  E4 @ 6 for 1/2 vel 76,     D#4 @ 13/2 for 1/2 vel 72,
  C#4 @ 7 for 1/2 vel 72,    A#3 @ 15/2 for 1/2 vel 70
};

// ===========================================================================
// PREPARED-PIANO PERCUSSION AND FIGURES
// ===========================================================================
let KickBar = notes span 1 bars {
  F#1 @ 0 for 1/16 vel 122,
  F#1 @ 5/8 for 1/16 vel 112,
  C#2 @ 7/8 for 1/16 vel 96
};
let KickBar2 = notes span 1 bars {
  F#1 @ 0 for 1/16 vel 124,
  F#1 @ 3/8 for 1/16 vel 104,
  F#1 @ 5/8 for 1/16 vel 116,
  C#2 @ 7/8 for 1/16 vel 100
};
let SnareBar = notes span 1 bars {
  F#4 @ 1/4 for 1/16 vel 104,
  G#4 @ 1/4 for 1/16 vel 96,
  A4 @ 1/4 for 1/16 vel 86,
  F#4 @ 3/4 for 1/16 vel 108,
  G#4 @ 3/4 for 1/16 vel 100,
  A4 @ 3/4 for 1/16 vel 88,
  F#4 @ 7/16 for 1/16 vel 54,
  D4 @ 15/16 for 1/16 vel 50
};
let HatBar = notes span 1 bars {
  F#6 @ 0 for 1/16 vel 52,    F#6 @ 1/16 for 1/16 vel 38,
  F#6 @ 1/8 for 1/16 vel 44,  F#6 @ 3/16 for 1/16 vel 36,
  F#6 @ 1/4 for 1/16 vel 48,  F#6 @ 5/16 for 1/16 vel 38,
  F#6 @ 3/8 for 1/16 vel 42,  F#6 @ 7/16 for 1/16 vel 36,
  F#6 @ 1/2 for 1/16 vel 50,  F#6 @ 9/16 for 1/16 vel 38,
  F#6 @ 5/8 for 1/16 vel 44,  F#6 @ 11/16 for 1/16 vel 36,
  F#6 @ 3/4 for 1/16 vel 48,  F#6 @ 13/16 for 1/16 vel 38,
  F#6 @ 7/8 for 1/16 vel 46,  F#6 @ 15/16 for 1/16 vel 40
};
let OpenBar = notes span 1 bars {
  F#6 @ 1/8 for 1/8 vel 46,
  F#6 @ 3/8 for 1/8 vel 44,
  F#6 @ 5/8 for 1/8 vel 48,
  F#6 @ 7/8 for 1/8 vel 44
};
let RideBar = notes span 1 bars {
  A6 @ 0 for 1/16 vel 44,  A6 @ 1/4 for 1/16 vel 38,
  A6 @ 1/2 for 1/16 vel 42, A6 @ 3/4 for 1/16 vel 38
};
let CrashHit = notes span 1 bars {
  F#1 @ 0 for 1/2 vel 112,
  C#2 @ 0 for 1/2 vel 96,
  F#5 @ 0 for 1/2 vel 92,
  C#6 @ 0 for 1/2 vel 76,
  F#6 @ 0 for 1/2 vel 64
};
let ImpactHit2 = notes span 1 bars {
  F#1 @ 0 for 1 whole vel 118,
  G#1 @ 0 for 1 whole vel 104,
  C#5 @ 0 for 1 whole vel 84
};

// Stab voicings: prepared/felt piano offbeats.
let StabFsm = notes span 1 bars {
  F#3 @ 1/8 for 1/8 vel 84, A3 @ 1/8 for 1/8 vel 78,
  G#3 @ 1/8 for 1/8 vel 74, E4 @ 1/8 for 1/8 vel 72,
  F#3 @ 5/8 for 1/8 vel 88, A3 @ 5/8 for 1/8 vel 80,
  G#3 @ 5/8 for 1/8 vel 76, E4 @ 5/8 for 1/8 vel 74
};
let StabDmaj = notes span 1 bars {
  D3 @ 1/8 for 1/8 vel 84, A3 @ 1/8 for 1/8 vel 78,
  C#4 @ 1/8 for 1/8 vel 74, F#4 @ 1/8 for 1/8 vel 72,
  D3 @ 5/8 for 1/8 vel 88, A3 @ 5/8 for 1/8 vel 80,
  C#4 @ 5/8 for 1/8 vel 76, F#4 @ 5/8 for 1/8 vel 74
};
let StabBm = notes span 1 bars {
  B3 @ 1/8 for 1/8 vel 86, D4 @ 1/8 for 1/8 vel 78,
  F#4 @ 1/8 for 1/8 vel 74, A4 @ 1/8 for 1/8 vel 70,
  B3 @ 5/8 for 1/8 vel 90, D4 @ 5/8 for 1/8 vel 80,
  F#4 @ 5/8 for 1/8 vel 76, A4 @ 5/8 for 1/8 vel 72
};
let StabCs = notes span 1 bars {
  C#4 @ 1/8 for 1/8 vel 86, E#4 @ 1/8 for 1/8 vel 80,
  G#4 @ 1/8 for 1/8 vel 74, D5 @ 1/8 for 1/8 vel 72,
  C#4 @ 5/8 for 1/8 vel 90, E#4 @ 5/8 for 1/8 vel 82,
  G#4 @ 5/8 for 1/8 vel 76, D5 @ 5/8 for 1/8 vel 74
};
let StabGmaj = notes span 1 bars {
  G3 @ 1/8 for 1/8 vel 84, B3 @ 1/8 for 1/8 vel 78,
  D4 @ 1/8 for 1/8 vel 74, C#4 @ 1/8 for 1/8 vel 70,
  G3 @ 5/8 for 1/8 vel 88, B3 @ 5/8 for 1/8 vel 80,
  D4 @ 5/8 for 1/8 vel 76, C#4 @ 5/8 for 1/8 vel 72
};
let StabE = notes span 1 bars {
  E3 @ 1/8 for 1/8 vel 84, G#3 @ 1/8 for 1/8 vel 78,
  B3 @ 1/8 for 1/8 vel 74, F#4 @ 1/8 for 1/8 vel 70,
  E3 @ 5/8 for 1/8 vel 88, G#3 @ 5/8 for 1/8 vel 80,
  B3 @ 5/8 for 1/8 vel 76, F#4 @ 5/8 for 1/8 vel 72
};

let StabDropA8 = sequence(
  StabFsm, StabDmaj, StabBm, StabCs,
  StabGmaj, StabDmaj, StabE, StabCs
);
let StabDropB8 = sequence(
  StabFsm, StabDmaj, StabBm, StabCs,
  StabGmaj, StabCs, StabDmaj, StabE
);

// --- hemiola: eight attacks every 3/8 = three bars, then a landing bar ------
let HemiolaCell = notes span 3 whole {
  F#4 @ 0 for 3/8 vel 72,
  C#5 @ 3/8 for 3/8 vel 68,
  A4 @ 3/4 for 3/8 vel 70,
  E5 @ 9/8 for 3/8 vel 66,
  C#5 @ 3/2 for 3/8 vel 70,
  G#4 @ 15/8 for 3/8 vel 68,
  A4 @ 9/4 for 3/8 vel 72,
  C#5 @ 21/8 for 3/8 vel 68
};
let HemiolaLanding = notes span 1 bars {
  F#3 @ 0 for 1/4 vel 76, A3 @ 0 for 1/4 vel 72,
  C#4 @ 0 for 1/4 vel 70, G#4 @ 0 for 1/4 vel 68,
  F#3 @ 1/2 for 1/2 vel 72, A3 @ 1/2 for 1/2 vel 68,
  C#4 @ 1/2 for 1/2 vel 66, E4 @ 1/2 for 1/2 vel 64
};
let Hemiola4 = sequence(HemiolaCell, HemiolaLanding);
let Hemiola16 = repeat(Hemiola4, 4);

// ===========================================================================
// 7/8 MATERIAL (break)
// ===========================================================================
let R7 = rhythm {
  hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8, hit 1/8
};
let R7a = rhythm {
  hit 1/8 accent 3, hit 1/8, hit 1/8,
  hit 1/8 accent 2, hit 1/8,
  hit 1/8 accent 1, hit 1/8
};
let B7Bm = cycle(R7a, [B2, F#3, A3, D4, F#4, E4, D4], 52);
let B7Dmaj = cycle(R7a, [D3, A3, C#4, F#4, G#4, F#4, C#4], 52);
let B7Gsm = cycle(R7a, [G#2, D3, F#3, B3, D4, B3, F#3], 50);
let B7Cs = cycle(R7a, [C#3, G#3, B3, E#4, G#4, E#4, C#4], 52);
let B7Fsm = cycle(R7a, [F#2, C#3, A3, C#4, E4, C#4, A3], 50);
let B7Gmaj = cycle(R7a, [G3, D4, F#4, B4, C#5, B4, F#4], 50);
let BreakWeave8 = sequence(B7Bm, B7Dmaj, B7Gsm, B7Cs, B7Bm, B7Dmaj, B7Gsm, B7Cs);

let Rim7 = notes span 7/8 whole {
  F#3 @ 0 for 1/16 vel 46,
  D4 @ 5/8 for 1/16 vel 42
};

let BreakPedal1 = notes span 7 whole {
  B1 @ 0 for 7/4 vel 70,
  D2 @ 7/4 for 7/4 vel 68,
  G#1 @ 7/2 for 7/4 vel 68,
  C#2 @ 21/4 for 7/4 vel 70
};
let BreakPedal2 = notes span 7 whole {
  B1 @ 0 for 7/4 vel 68,
  F#1 @ 7/4 for 7/4 vel 66,
  G2 @ 7/2 for 7/4 vel 64,
  C#2 @ 21/4 for 7/4 vel 68
};
let BreakPedal3 = notes span 7 whole {
  B1 @ 0 for 7/4 vel 70,
  G1 @ 7/4 for 7/4 vel 66,
  F#1 @ 7/2 for 7/4 vel 68,
  C#2 @ 21/4 for 7/4 vel 70
};

// 14 sixteenths = one 7/8 bar.
let R7_16 = rhythm {
  hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16,
  hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16, hit 1/16
};

// Bars 17-20: the theme C rhythm as a three-voice chorale.
// Bm9 | Gmaj7#11 | Dmaj7#11 | C#7b9, top line F#4-A4-C#5 / D5-B4-G4 /
// A4-C#5-E5 / G#4-E#4-C#5.
let BreakChorale4 = notes span 7/2 whole {
  B2 @ 0 for 3/8 vel 74,      D4 @ 0 for 3/8 vel 70,
  F#4 @ 0 for 3/8 vel 76,
  B2 @ 3/8 for 2/8 vel 70,    F#3 @ 3/8 for 2/8 vel 68,
  A4 @ 3/8 for 2/8 vel 74,
  B2 @ 5/8 for 2/8 vel 70,    F#3 @ 5/8 for 2/8 vel 68,
  C#5 @ 5/8 for 2/8 vel 76,
  G2 @ 7/8 for 3/8 vel 72,    B3 @ 7/8 for 3/8 vel 68,
  D5 @ 7/8 for 3/8 vel 78,
  G2 @ 10/8 for 2/8 vel 70,   D4 @ 10/8 for 2/8 vel 68,
  B4 @ 10/8 for 2/8 vel 74,
  G2 @ 12/8 for 2/8 vel 68,   B3 @ 12/8 for 2/8 vel 66,
  G4 @ 12/8 for 2/8 vel 72,
  D3 @ 14/8 for 3/8 vel 74,   F#4 @ 14/8 for 3/8 vel 70,
  A4 @ 14/8 for 3/8 vel 76,
  D3 @ 17/8 for 2/8 vel 70,   A3 @ 17/8 for 2/8 vel 66,
  C#5 @ 17/8 for 2/8 vel 74,
  D3 @ 19/8 for 2/8 vel 70,   F#4 @ 19/8 for 2/8 vel 68,
  E5 @ 19/8 for 2/8 vel 78,
  C#3 @ 21/8 for 3/8 vel 74,  B3 @ 21/8 for 3/8 vel 68,
  G#4 @ 21/8 for 3/8 vel 76,
  C#3 @ 24/8 for 2/8 vel 70,  G#3 @ 24/8 for 2/8 vel 66,
  E#4 @ 24/8 for 2/8 vel 72,
  C#3 @ 26/8 for 2/8 vel 70,  G#3 @ 26/8 for 2/8 vel 66,
  C#5 @ 26/8 for 2/8 vel 74
};

// Bars 21-23: sixteenth arpeggios dissolve; bar 24 is left to the pedal and
// one high harmonic.
let B7_16Fsm = cycle(R7_16, [F#2, C#3, F#3, A3, C#3, E4, C#4, A3], 56);
let B7_16Gmaj = cycle(R7_16, [G2, D3, G3, B3, D3, F#4, D4, B3], 54);
let B7_8Cs = cycle(R7a, [C#3, G#3, C#4, E#4, G#4, E#4, C#4], 52);
let BreakDissolveWeave3 = sequence(B7_16Fsm, B7_16Gmaj, B7_8Cs);

let BreakDissolveGrand3 = notes span 21/8 whole {
  F#4 @ 0 for 3/8 vel 70,     A4 @ 3/8 for 2/8 vel 68,
  C#5 @ 5/8 for 2/8 vel 72,
  D5 @ 7/8 for 3/8 vel 74,    B4 @ 10/8 for 2/8 vel 68,
  G4 @ 12/8 for 2/8 vel 66,
  G#5 @ 14/8 for 3/8 vel 76,  E#5 @ 17/8 for 2/8 vel 70,
  C#5 @ 19/8 for 2/8 vel 68
};

let BreakHarmEnd = notes span 7 whole {
  F#6 @ 0 for 3/8 vel 28,     A6 @ 7/8 for 2/8 vel 24,
  C#7 @ 14/8 for 3/8 vel 22,  G#6 @ 21/8 for 2/8 vel 26,
  E6 @ 28/8 for 3/8 vel 26,   C#7 @ 35/8 for 2/8 vel 22,
  A6 @ 42/8 for 3/8 vel 24,   C#6 @ 49/8 for 7/8 vel 34
};

// --- intro / lift / build figures ------------------------------------------
let IArpFsm = cycle(R8A, [F#2, C#3, F#3, A3, C#4, E4, C#4, A3], 54);
let IArpDmaj = cycle(R8A, [D2, A2, D3, F#3, A3, C#4, A3, F#3], 54);
let IArpE = cycle(R8A, [E2, B2, E3, G#3, C#4, G#3, E3, B2], 54);
let IArpBm = cycle(R8A, [B2, F#3, B3, D4, F#4, E4, D4, A3], 50);
let IArpCs = cycle(R8A, [C#3, G#3, C#4, E#4, G#4, E#4, C#4, D4], 54);
let IArpDmajHi = cycle(R8A, [D3, A3, D4, F#4, G#4, F#4, D4, A3], 56);

let LiftArp = sequence(
  IArpFsm, IArpFsm, IArpBm, IArpCs,
  cycle(R16A, [D3, A3, D4, F#4, G#4, F#4, D4, A3], 58),
  cycle(R16A, [E3, B3, E4, G#4, C#5, G#4, E4, B3], 60)
);

// Chromatic 1/32 sweep, C#4 -> C#6, then E6 held.
let GlissBar = notes span 1 bars {
  C#4 @ 0/32 for 1/32 vel 62,   D4 @ 1/32 for 1/32 vel 64,
  D#4 @ 2/32 for 1/32 vel 66,   E4 @ 3/32 for 1/32 vel 68,
  F4 @ 4/32 for 1/32 vel 70,    F#4 @ 5/32 for 1/32 vel 72,
  G4 @ 6/32 for 1/32 vel 74,    G#4 @ 7/32 for 1/32 vel 76,
  A4 @ 8/32 for 1/32 vel 78,    A#4 @ 9/32 for 1/32 vel 80,
  B4 @ 10/32 for 1/32 vel 82,   C5 @ 11/32 for 1/32 vel 84,
  C#5 @ 12/32 for 1/32 vel 86,  D5 @ 13/32 for 1/32 vel 88,
  D#5 @ 14/32 for 1/32 vel 90,  E5 @ 15/32 for 1/32 vel 92,
  F5 @ 16/32 for 1/32 vel 94,   F#5 @ 17/32 for 1/32 vel 96,
  G5 @ 18/32 for 1/32 vel 98,   G#5 @ 19/32 for 1/32 vel 100,
  A5 @ 20/32 for 1/32 vel 102,  A#5 @ 21/32 for 1/32 vel 104,
  B5 @ 22/32 for 1/32 vel 106,  C6 @ 23/32 for 1/32 vel 108
};

let LiftBass = sequence(
  cycle(R8A, [F#1, F#2], 90),
  cycle(R8A, [F#1, F#2], 92),
  cycle(R8A, [B1, B2], 92),
  cycle(R8A, [C#2, C#3], 94),
  cycle(R8A, [D2, D3], 94),
  cycle(R8A, [E2, E3], 96),
  cycle(R8A, [F#2, F#3], 96),
  cycle(R8A, [C#2, C#3], 98)
);

let LiftRollLow = sequence(
  repeat(cycle(R8A, [F#3], 60), 2),
  repeat(cycle(R8A, [F#3], 68), 2),
  repeat(cycle(R16A, [F#3], 76), 2)
);
let LiftRollHigh = sequence(
  repeat(cycle(R8A, [G#3], 54), 2),
  repeat(cycle(R8A, [G#3], 62), 2),
  repeat(cycle(R16A, [G#3], 70), 2)
);

let BuildArp = sequence(
  IArpFsm, IArpFsm,
  cycle(R16A, [B2, F#3, B3, D4, F#4, E4, D4, A3], 58),
  cycle(R16A, [G3, D4, F#4, B4, C#5, B4, F#4], 62),
  cycle(R16A, [C#3, G#3, C#4, E#4, G#4, E#4, C#4, D4], 66),
  cycle(R16A, [F#2, C#3, F#3, A3, C#4, E4, C#4, A3], 70),
  GlissBar
);
let BuildRollLow = sequence(
  repeat(cycle(R8A, [F#3], 62), 2),
  repeat(cycle(R16A, [F#3], 72), 2),
  repeat(cycle(R16A, [F#3], 84), 2),
  cycle(R8A, [F#3], 96)
);
let BuildRollHigh = sequence(
  repeat(cycle(R8A, [G#3], 56), 2),
  repeat(cycle(R16A, [G#3], 66), 2),
  repeat(cycle(R16A, [G#3], 80), 2),
  cycle(R8A, [G#3], 92)
);
let BuildBass = sequence(
  cycle(R8A, [F#1, F#2], 94),
  cycle(R8A, [F#1, F#2], 94),
  cycle(R8A, [B1, B2], 96),
  cycle(R8A, [G2, G3], 96),
  cycle(R8A, [C#2, C#3], 98),
  cycle(R8A, [F#2, F#3], 100),
  cycle(R8A, [C#2, C#3], 102)
);

// --- bridge: augmented theme A head -----------------------------------------
let ThemeAAug4 = notes span 4 bars {
  C#5 @ 0 for 1/2 vel 66,    D5 @ 1/2 for 1/4 vel 58,
  C#5 @ 3/4 for 1/4 vel 60,  A4 @ 1 for 1 whole vel 64,
  F#4 @ 2 for 1/2 vel 62,    A4 @ 5/2 for 1/4 vel 58,
  B4 @ 11/4 for 1/4 vel 60,  C#5 @ 3 for 1 whole vel 66
};
let ThemeAAug4b = notes span 4 bars {
  E5 @ 0 for 1/2 vel 68,     C#5 @ 1/2 for 1/4 vel 60,
  B4 @ 3/4 for 1/4 vel 58,   A4 @ 1 for 1 whole vel 64,
  G#4 @ 2 for 1/2 vel 62,    B4 @ 5/2 for 1/4 vel 60,
  F#5 @ 11/4 for 1/4 vel 66, E5 @ 3 for 1 whole vel 70
};
let BridgeArpDesc = sequence(
  cycle(R8A, [A3, E4, C#4, A3, F#3, C#3, F#3, A3], 46),
  cycle(R8A, [F#3, C#4, A3, F#3, D3, A2, D3, F#3], 46),
  cycle(R8A, [E3, B3, G#3, E3, C#3, G#2, C#3, E3], 46),
  cycle(R8A, [C#3, G#3, E#3, C#3, B2, F#2, B2, C#3], 46)
);

// --- final: G# minor material ----------------------------------------------
let GArpGsm9 = cycle(R16A, [G#2, D#3, G#3, B3, D#4, F#4, D#4, B3], 56);
let GArpEmaj9 = cycle(R16A, [E2, B2, E3, G#3, B3, D#4, B3, G#3], 56);
let GArpB6 = cycle(R16A, [B2, F#3, B3, D#4, F#4, G#4, F#4, D#4], 56);
let GArpFs7 = cycle(R16A, [A#2, C#3, F#3, A#3, E4, C#4, A#3, F#3], 56);
let GArpCsm11 = cycle(R16A, [C#3, G#3, C#4, E4, B4, G#4, E4, C#4], 56);
let GArpDs7b9 = cycle(R16A, [D#3, A#3, D#4, G4, C#4, A#3, E4, C#4], 56);
let GArpEmaj7s11 = cycle(R16A, [E3, B3, E4, G#4, A#4, G#4, E4, B3], 56);
let GArpFs6add9 = cycle(R16A, [F#2, C#3, F#3, A#3, D#4, G#4, D#4, A#3], 56);
let GArpA = sequence(
  GArpGsm9, GArpEmaj9, GArpB6, GArpFs7,
  GArpCsm11, GArpDs7b9, GArpEmaj7s11, GArpFs6add9
);
let GArpA16 = sequence(GArpA, GArpA);

let GBassGsm = cycle(R8A, [G#1, G#2], 96);
let GBassE = cycle(R8A, [E1, E2], 94);
let GBassB = cycle(R8A, [B1, B2], 94);
let GBassFs = cycle(R8A, [F#1, F#2], 96);
let GBassCs = cycle(R8A, [C#2, C#3], 96);
let GBassDs = cycle(R8A, [D#2, D#3], 96);
let GBassA8 = sequence(
  GBassGsm, GBassE, GBassB, GBassFs,
  GBassCs, GBassDs, GBassE, GBassFs
);
let GBassA16 = sequence(GBassA8, GBassA8);

let StabGsm = notes span 1 bars {
  G#3 @ 1/8 for 1/8 vel 86, B3 @ 1/8 for 1/8 vel 78,
  D#4 @ 1/8 for 1/8 vel 74, F#4 @ 1/8 for 1/8 vel 70,
  G#3 @ 5/8 for 1/8 vel 90, B3 @ 5/8 for 1/8 vel 80,
  D#4 @ 5/8 for 1/8 vel 76, F#4 @ 5/8 for 1/8 vel 72
};
let StabEmaj = notes span 1 bars {
  E3 @ 1/8 for 1/8 vel 86, B3 @ 1/8 for 1/8 vel 78,
  D#4 @ 1/8 for 1/8 vel 74, G#4 @ 1/8 for 1/8 vel 70,
  E3 @ 5/8 for 1/8 vel 90, B3 @ 5/8 for 1/8 vel 80,
  D#4 @ 5/8 for 1/8 vel 76, G#4 @ 5/8 for 1/8 vel 72
};
let StabB6 = notes span 1 bars {
  B3 @ 1/8 for 1/8 vel 86, D#4 @ 1/8 for 1/8 vel 78,
  F#4 @ 1/8 for 1/8 vel 74, G#4 @ 1/8 for 1/8 vel 70,
  B3 @ 5/8 for 1/8 vel 90, D#4 @ 5/8 for 1/8 vel 80,
  F#4 @ 5/8 for 1/8 vel 76, G#4 @ 5/8 for 1/8 vel 72
};
let StabFs7 = notes span 1 bars {
  A#3 @ 1/8 for 1/8 vel 86, C#4 @ 1/8 for 1/8 vel 80,
  E4 @ 1/8 for 1/8 vel 74, F#4 @ 1/8 for 1/8 vel 70,
  A#3 @ 5/8 for 1/8 vel 90, C#4 @ 5/8 for 1/8 vel 82,
  E4 @ 5/8 for 1/8 vel 76, F#4 @ 5/8 for 1/8 vel 72
};
let StabCsm = notes span 1 bars {
  C#4 @ 1/8 for 1/8 vel 86, E4 @ 1/8 for 1/8 vel 78,
  G#4 @ 1/8 for 1/8 vel 74, B4 @ 1/8 for 1/8 vel 70,
  C#4 @ 5/8 for 1/8 vel 90, E4 @ 5/8 for 1/8 vel 80,
  G#4 @ 5/8 for 1/8 vel 76, B4 @ 5/8 for 1/8 vel 72
};
let StabDs = notes span 1 bars {
  D#4 @ 1/8 for 1/8 vel 86, G4 @ 1/8 for 1/8 vel 80,
  A#4 @ 1/8 for 1/8 vel 74, C#4 @ 1/8 for 1/8 vel 70,
  D#4 @ 5/8 for 1/8 vel 90, G4 @ 5/8 for 1/8 vel 82,
  A#4 @ 5/8 for 1/8 vel 76, C#4 @ 5/8 for 1/8 vel 72
};
let StabFinalA8 = sequence(
  StabGsm, StabEmaj, StabB6, StabFs7,
  StabCsm, StabDs, StabEmaj, StabFs7
);

let SnareHalf = notes span 1 bars {
  F#4 @ 1/2 for 1/16 vel 104,
  G#4 @ 1/2 for 1/16 vel 96,
  A4 @ 1/2 for 1/16 vel 86,
  F#4 @ 7/8 for 1/16 vel 52
};
let Hat8 = notes span 1 bars {
  F#6 @ 0 for 1/16 vel 44, F#6 @ 1/8 for 1/16 vel 34,
  F#6 @ 1/4 for 1/16 vel 40, F#6 @ 3/8 for 1/16 vel 34,
  F#6 @ 1/2 for 1/16 vel 44, F#6 @ 5/8 for 1/16 vel 34,
  F#6 @ 3/4 for 1/16 vel 40, F#6 @ 7/8 for 1/16 vel 36
};

let OutroPedal = notes span 8 bars {
  G#1 @ 0 for 2 whole vel 64,
  E1 @ 2 for 2 whole vel 62,
  B1 @ 4 for 2 whole vel 60,
  G#1 @ 6 for 2 whole vel 60
};
let OutroChords = notes span 6 bars {
  G#3 @ 0 for 1 whole vel 54, B3 @ 0 for 1 whole vel 48,
  D#4 @ 0 for 1 whole vel 44, F#4 @ 0 for 1 whole vel 40,
  E3 @ 1 for 1 whole vel 52, B3 @ 1 for 1 whole vel 46,
  D#4 @ 1 for 1 whole vel 44, G#4 @ 1 for 1 whole vel 40,
  B2 @ 2 for 1 whole vel 52, F#3 @ 2 for 1 whole vel 46,
  D#4 @ 2 for 1 whole vel 44, G#4 @ 2 for 1 whole vel 40,
  F#2 @ 3 for 1 whole vel 52, C#3 @ 3 for 1 whole vel 46,
  E3 @ 3 for 1 whole vel 44, A#3 @ 3 for 1 whole vel 40,
  C#3 @ 4 for 1 whole vel 52, G#3 @ 4 for 1 whole vel 46,
  E4 @ 4 for 1 whole vel 44, B3 @ 4 for 1 whole vel 40,
  D#3 @ 5 for 1 whole vel 50, A#3 @ 5 for 1 whole vel 46,
  G3 @ 5 for 1 whole vel 42, C#4 @ 5 for 1 whole vel 40
};
// Two-bar G#m9: the 9th (A#) is held on top by the melody, so the piece ends
// open rather than closed.
let OutroFinalChord = notes span 2 bars {
  G#1 @ 0 for 2 whole vel 74, G#2 @ 0 for 2 whole vel 62,
  B2 @ 0 for 2 whole vel 56, D#3 @ 0 for 2 whole vel 52,
  F#3 @ 0 for 2 whole vel 48, A#3 @ 0 for 2 whole vel 46
};

// ===========================================================================
// TRACKS: ten piano strips, no other instrument family
// ===========================================================================
track Grand {
  asset = GrandInst;
  role = melodic;
  gain = -9 dB;
  pan = -0.06;
  insert GrandHp;
  insert GrandTone;
  insert GrandWarm;
  insert GrandChorus;
  insert GrandLp;
  send 0.27 to Space;
  send 0.1 to PlateBus;
}
track Weave {
  asset = GrandInst;
  role = harmony;
  gain = -16 dB;
  pan = 0.38;
  insert WeaveHp;
  insert WeaveLp;
  insert WeaveScoop;
  send 0.2 to Space;
  send 0.08 to PlateBus;
}
track Felt {
  asset = FeltInst;
  role = harmony;
  gain = -13 dB;
  pan = -0.3;
  insert FeltHp;
  insert FeltLp;
  insert FeltTone;
  send 0.2 to Space;
}
track Bass {
  asset = GrandInst;
  role = bass;
  gain = -12 dB;
  insert BassHp;
  insert BassLp;
  insert BassShelf;
  insert BassComp;
}
track Prep {
  asset = FeltInst;
  role = texture;
  gain = -14 dB;
  insert PrepCrush;
  insert PrepBand;
  insert PrepBody;
  insert PrepComp;
  insert PrepLp;
  send 0.16 to PlateBus;
}
track Spark {
  asset = GrandInst;
  role = texture;
  gain = -15 dB;
  pan = 0.42;
  insert SparkHp;
  insert SparkChorus;
  send 0.34 to Cavern;
  send 0.2 to Space;
}
track Ghost {
  asset = FeltInst;
  role = melodic;
  gain = -21 dB;
  pan = -0.38;
  insert GhostLp;
  insert GhostDelay;
  send 0.24 to Space;
  send 0.16 to EchoBus;
}
track Mirror {
  asset = GrandInst;
  role = harmony;
  gain = -15 dB;
  pan = 0.28;
  insert MirrorLp;
  insert MirrorChorus;
  send 0.22 to Space;
}
track Cluster {
  asset = GrandInst;
  role = texture;
  gain = -16 dB;
  insert ClusterHp;
  insert ClusterTone;
  insert ClusterLp;
  insert ClusterDrive;
  send 0.2 to Space;
}
track Deep {
  asset = FeltInst;
  role = harmony;
  gain = -17 dB;
  insert DeepHp;
  insert DeepLp;
  send 0.24 to Cavern;
  send 0.14 to Space;
}

// ===========================================================================
// MELODIC DETAIL FRAGMENTS
// ===========================================================================
let IntroHigh = notes span 8 bars {
  A5 @ 0 for 1/2 vel 60,
  E6 @ 3/4 for 1/4 vel 52,
  C#6 @ 9/8 for 3/8 vel 56,
  B5 @ 25/8 for 1/4 vel 48,
  A5 @ 27/8 for 1/4 vel 54,
  G#5 @ 41/8 for 1/2 vel 46,
  F#5 @ 57/8 for 1/2 vel 52
};
let IntroFragment = notes span 4 bars {
  C#5 @ 0 for 1/4 vel 66,   D5 @ 1/4 for 1/8 vel 58,
  C#5 @ 3/8 for 1/8 vel 60, A4 @ 1/2 for 1/2 vel 64,
  F#4 @ 1 for 1/2 vel 62,   A4 @ 3/2 for 1/4 vel 60,
  B4 @ 7/4 for 1/4 vel 62,
  C#5 @ 2 for 1/2 vel 66,   E5 @ 5/2 for 1/2 vel 62,
  G#4 @ 3 for 1/2 vel 60,   B4 @ 7/2 for 1/2 vel 62
};
let IntroPedal8 = notes span 8 bars {
  F#1 @ 0 for 1 whole vel 62, A3 @ 0 for 1 whole vel 46,
  C#4 @ 1/2 for 1/2 vel 44,
  F#1 @ 1 for 1 whole vel 60, G#3 @ 1 for 1 whole vel 44,
  E4 @ 3/2 for 1/2 vel 42,
  D2 @ 2 for 1 whole vel 58,  A3 @ 2 for 1 whole vel 44,
  F#4 @ 5/2 for 1/2 vel 42,
  C#2 @ 3 for 1 whole vel 58, G#3 @ 3 for 1 whole vel 44,
  E4 @ 7/2 for 1/2 vel 42,
  F#1 @ 4 for 1 whole vel 60, A3 @ 4 for 1 whole vel 44,
  C#4 @ 9/2 for 1/2 vel 42,
  F#1 @ 5 for 1 whole vel 58, G#3 @ 5 for 1 whole vel 42,
  E4 @ 11/2 for 1/2 vel 40,
  D2 @ 6 for 1 whole vel 56,  A3 @ 6 for 1 whole vel 42,
  F#4 @ 13/2 for 1/2 vel 40,
  C#2 @ 7 for 1 whole vel 58, G#3 @ 7 for 1 whole vel 42,
  E4 @ 15/2 for 1/2 vel 40
};
let IntroAir = notes span 2 bars {
  A6 @ 0 for 1/2 vel 42,
  E6 @ 1 for 1/2 vel 38
};
let VerseAir8 = notes span 8 bars {
  G#5 @ 0 for 1/2 vel 36, E6 @ 3/2 for 1/2 vel 32,
  F#6 @ 2 for 1/2 vel 34, C#6 @ 3 for 1/2 vel 30,
  A5 @ 4 for 1/2 vel 34,  E6 @ 11/2 for 1/2 vel 30,
  D6 @ 6 for 1/2 vel 32,  A5 @ 7 for 1/2 vel 30
};
let GhostAnswerA = notes span 4 bars {
  D5 @ 0 for 1/4 vel 50,  E5 @ 1/4 for 1/4 vel 46,
  F#5 @ 1/2 for 1/2 vel 52,
  C#5 @ 1 for 1/4 vel 48, B4 @ 5/4 for 1/4 vel 44,
  A4 @ 3/2 for 1/2 vel 50,
  B4 @ 2 for 1/2 vel 48,  D5 @ 5/2 for 1/4 vel 46,
  F#5 @ 11/4 for 1/2 vel 52,
  E5 @ 3 for 1/2 vel 46,  C#5 @ 7/2 for 1/2 vel 44
};
let GhostAnswerB = notes span 4 bars {
  F#5 @ 0 for 1/4 vel 50, E5 @ 1/4 for 1/8 vel 44,
  D5 @ 3/8 for 1/8 vel 46, C#5 @ 1/2 for 1/2 vel 50,
  A4 @ 1 for 1/2 vel 48,  B4 @ 3/2 for 1/4 vel 46,
  C#5 @ 7/4 for 1/2 vel 52,
  E5 @ 5/2 for 1/2 vel 50, D5 @ 3 for 1/2 vel 48,
  C#5 @ 7/2 for 1/2 vel 46
};
let LiftTeaser = notes span 2 bars {
  F#5 @ 0 for 1/8 vel 96,    A5 @ 1/8 for 1/8 vel 88,
  C#6 @ 1/4 for 1/2 vel 100, B5 @ 3/4 for 1/8 vel 86,
  A5 @ 7/8 for 1/8 vel 84,
  D6 @ 1 for 1/4 vel 102,    C#6 @ 5/4 for 1/8 vel 90,
  A5 @ 11/8 for 1/8 vel 86,  F#5 @ 3/2 for 1/2 vel 94
};
let BuildTeaser = notes span 1 bars {
  F#5 @ 0 for 1/8 vel 96,   A5 @ 1/8 for 1/8 vel 90,
  C#6 @ 1/4 for 1/4 vel 102, B5 @ 1/2 for 1/8 vel 88,
  A5 @ 5/8 for 1/8 vel 86,  F#5 @ 3/4 for 1/4 vel 94
};
let DropAir8 = notes span 8 bars {
  F#6 @ 0 for 1/2 vel 32, C#6 @ 3/2 for 1/2 vel 28,
  A5 @ 2 for 1/2 vel 30,  E6 @ 3 for 1/2 vel 28,
  B5 @ 4 for 1/2 vel 30,  F#6 @ 11/2 for 1/2 vel 26,
  D6 @ 6 for 1/2 vel 30,  A5 @ 7 for 1/2 vel 28
};
let BreakHarm8 = notes span 7 whole {
  F#6 @ 0 for 3/8 vel 30,    A6 @ 7/8 for 1/4 vel 26,
  C#7 @ 14/8 for 3/8 vel 24, G#6 @ 21/8 for 1/4 vel 28,
  D6 @ 28/8 for 3/8 vel 30,  F#6 @ 35/8 for 1/4 vel 26,
  A6 @ 42/8 for 3/8 vel 26,  C#7 @ 49/8 for 1/4 vel 24
};
let BridgePedal = notes span 8 bars {
  G#1 @ 0 for 4 whole vel 66,
  F#1 @ 4 for 4 whole vel 64
};
let BridgeHarm = notes span 4 bars {
  G#6 @ 0 for 1/2 vel 34, E6 @ 1 for 1/2 vel 30,
  C#6 @ 2 for 1/2 vel 32, A5 @ 3 for 1/2 vel 28
};
// Diatonic inversion of the Theme B head around C#5 (F# minor):
// F#5 A5 C#6 B5 A5 becomes G#5 E5 C#5 D5 E5.
let InvertedHead = notes span 4 bars {
  G#5 @ 0 for 1/8 vel 64,   E5 @ 1/8 for 1/8 vel 58,
  C#5 @ 1/4 for 1/2 vel 66, D5 @ 3/4 for 1/8 vel 56,
  E5 @ 7/8 for 1/8 vel 60,
  C#5 @ 1 for 1/4 vel 64,   B4 @ 5/4 for 1/8 vel 56,
  G#4 @ 11/8 for 1/8 vel 58, F#4 @ 3/2 for 1/2 vel 62,
  A4 @ 2 for 1/2 vel 60,    G#4 @ 5/2 for 1/2 vel 56,
  F#4 @ 3 for 1 whole vel 64
};
let FinalHarm8 = notes span 8 bars {
  G#6 @ 0 for 1/2 vel 34,  D#6 @ 3/2 for 1/2 vel 30,
  A#5 @ 2 for 1/2 vel 32,  F#6 @ 3 for 1/2 vel 30,
  D#6 @ 4 for 1/2 vel 32,  G#6 @ 11/2 for 1/2 vel 28,
  B5 @ 6 for 1/2 vel 30,   F#6 @ 7 for 1/2 vel 28
};
// Late registral climax: a descant over the last four bars of the final.
let FinalDescant = notes span 4 bars {
  G#6 @ 0 for 1/2 vel 78,   F#6 @ 1/2 for 1/4 vel 72,
  E6 @ 3/4 for 1/4 vel 74,
  D#6 @ 1 for 1/2 vel 76,   C#6 @ 3/2 for 1/4 vel 72,
  A#5 @ 7/4 for 1/4 vel 70,
  B5 @ 2 for 1/2 vel 78,    G#5 @ 5/2 for 1/4 vel 72,
  E5 @ 11/4 for 1/4 vel 70,
  G#5 @ 3 for 1/2 vel 76,   F#5 @ 7/2 for 1/2 vel 74
};
let OutroHarm8 = notes span 8 bars {
  G#6 @ 0 for 1/2 vel 28,  D#6 @ 3/2 for 1/2 vel 24,
  B5 @ 2 for 1/2 vel 26,   F#6 @ 3 for 1/2 vel 22,
  G#6 @ 4 for 1/2 vel 24,  D#6 @ 11/2 for 1/2 vel 20,
  A#5 @ 6 for 1/2 vel 22,  F#6 @ 7 for 1/2 vel 20
};
let OutroLast = notes span 4 bars {
  D#5 @ 0 for 1/2 vel 60,   B4 @ 1/2 for 1/4 vel 54,
  G#4 @ 3/4 for 1/4 vel 52,
  F#4 @ 1 for 1/2 vel 54,   D#4 @ 3/2 for 1/2 vel 50,
  C#4 @ 2 for 1/2 vel 50,   D#4 @ 5/2 for 1/4 vel 48,
  F#4 @ 11/4 for 1/4 vel 50,
  A#4 @ 3 for 1 whole vel 56
};
let OutroLastPedal = notes span 4 bars {
  G#1 @ 0 for 4 whole vel 66
};

// ===========================================================================
// SECTIONS
// ===========================================================================
section Intro(12 bars) {
  clip Grand  "Intro High" { play IntroHigh; velocity = SwellIntro; }
  clip Ghost  "Intro Fragment" at 5 bars { play IntroFragment; velocity = SwellIntro; }
  clip Deep   "Intro Pedal" at 4 bars { play IntroPedal8; velocity = SwellIntro; }
  clip Weave  "Intro Weave" at 8 bars { play sequence(IArpFsm, IArpFsm, IArpDmaj, IArpE); velocity = SwellIntro; }
  clip Spark  "Intro Air" at 10 bars { play IntroAir; velocity = SwellIntro; }
  clip Prep   "Intro Impact" at 4 bars { play ImpactHit2; }
}

section VerseA(16 bars) {
  clip Grand  "VerseA Theme" { play sequence(ThemeA, ThemeA2); velocity = Breath; }
  clip Weave  "VerseA Weave" { play WeaveA16; }
  clip Felt   "VerseA Hemiola" { play Hemiola16; }
  clip Bass   "VerseA Bass" { play BassA16; }
  clip Spark  "VerseA Air" at 8 bars { play VerseAir8; }
  clip Ghost  "VerseA Answer" at 12 bars { play GhostAnswerA; }
}

section VerseA2(16 bars) {
  clip Grand  "VerseA2 Theme" { play sequence(ThemeA, ThemeA2); timing = Hum; }
  clip Mirror "VerseA2 Canon" at 1/2 bars { play transpose(ThemeA, -12 st); }
  clip Weave  "VerseA2 Weave" { play sequence(WeaveA, WeaveAHi); }
  clip Felt   "VerseA2 Counter" { play sequence(CounterA, CounterA); }
  clip Bass   "VerseA2 Bass" { play BassA16; }
  clip Ghost  "VerseA2 Answer" at 12 bars { play GhostAnswerB; }
}

section Lift(8 bars) {
  clip Weave  "Lift Arp" { play LiftArp; velocity = SoftOpen; }
  clip Cluster "Lift Roll Low" { play LiftRollLow; }
  clip Cluster "Lift Roll High" { play LiftRollHigh; }
  clip Bass   "Lift Bass" { play LiftBass; velocity = SoftOpen; }
  clip Felt   "Lift Stabs" { play sequence(repeat(StabCs, 2), repeat(StabDmaj, 2), repeat(StabE, 2)); velocity = SoftOpen; }
  clip Grand  "Lift Teaser" at 6 bars { play LiftTeaser; }
  clip Prep   "Lift Impact" at 7 bars { play ImpactHit2; }
}

section Drop1(16 bars) {
  clip Grand  "Drop1 Theme" { play sequence(ThemeB, ThemeB2); }
  clip Bass   "Drop1 Bass" { play DropBassA16; }
  clip Prep   "Drop1 Kick" { play repeat(KickBar, 16); gate = ShortGate; }
  clip Prep   "Drop1 Snare" { play repeat(SnareBar, 16); gate = ShortGate; }
  clip Prep   "Drop1 Hats" { play repeat(HatBar, 16); gate = VeryShortGate; }
  clip Weave  "Drop1 Arp" { play DropArpA16; }
  clip Felt   "Drop1 Stabs" { play sequence(StabDropA8, StabDropA8); }
  clip Cluster "Drop1 Crash A" { play CrashHit; }
  clip Cluster "Drop1 Crash B" at 8 bars { play CrashHit; }
  clip Mirror "Drop1 Counter" at 8 bars { play CounterDrop; }
  clip Spark  "Drop1 Air" at 8 bars { play DropAir8; }
}

section Break(24 bars) meter 7/8 grouping 3+2+2 {
  clip Grand  "Break Theme A" { play sequence(ThemeC1, ThemeC2); velocity = SwellBreak; }
  clip Felt   "Break Theme B" at 8 bars { play sequence(ThemeC1Low, ThemeC2Low); velocity = SwellBreak; }
  clip Felt   "Break Chorale" at 16 bars { play BreakChorale4; velocity = SwellBreak; }
  clip Deep   "Break Pedal" { play sequence(BreakPedal1, BreakPedal2, BreakPedal3); velocity = SwellBreak; }
  clip Weave  "Break Weave" at 8 bars { play BreakWeave8; velocity = SwellBreak; }
  clip Weave  "Break Dissolve Weave" at 20 bars { play BreakDissolveWeave3; velocity = CloseSoft; }
  clip Grand  "Break Dissolve Theme" at 20 bars { play BreakDissolveGrand3; velocity = CloseSoft; }
  clip Prep   "Break Rim" { play repeat(Rim7, 24); velocity = SwellBreak; gate = ShortGate; }
  clip Spark  "Break Harmonics A" { play BreakHarm8; velocity = SwellBreak; }
  clip Spark  "Break Harmonics B" at 8 bars { play BreakHarm8; velocity = SwellBreak; }
  clip Spark  "Break Harmonics C" at 16 bars { play BreakHarmEnd; velocity = SwellBreak; }
}

section Bridge(8 bars) {
  clip Felt   "Bridge Theme" { play sequence(ThemeAAug4, ThemeAAug4b); velocity = SwellBridge; }
  clip Deep   "Bridge Pedal" { play BridgePedal; velocity = SwellBridge; }
  clip Weave  "Bridge Arp" { play sequence(BridgeArpDesc, BridgeArpDesc); velocity = SwellBridge; }
  clip Spark  "Bridge Harm" at 4 bars { play BridgeHarm; velocity = SwellBridge; }
  clip Ghost  "Bridge Retrograde" at 4 bars { play reverse(ThemeAAug4); velocity = SwellBridge; }
  clip Mirror "Bridge Inversion" at 4 bars { play InvertedHead; velocity = SwellBridge; }
}

section Build(8 bars) {
  clip Weave  "Build Arp" { play BuildArp; velocity = SoftOpen; }
  clip Cluster "Build Roll Low" { play BuildRollLow; }
  clip Cluster "Build Roll High" { play BuildRollHigh; }
  clip Bass   "Build Bass" { play BuildBass; }
  clip Felt   "Build Stabs" { play sequence(StabBm, repeat(StabGmaj, 2), repeat(StabCs, 2), StabFsm); velocity = SoftOpen; }
  clip Grand  "Build Teaser" at 6 bars { play BuildTeaser; }
  clip Prep   "Build Impact" at 7 bars { play ImpactHit2; }
}

section Drop2(16 bars) {
  clip Grand  "Drop2 Theme" { play sequence(ThemeB, ThemeB2); }
  clip Mirror "Drop2 Canon" at 8 bars { play transpose(ThemeB, -12 st); }
  clip Deep   "Drop2 Counter" at 8 bars { play CounterDrop; }
  clip Bass   "Drop2 Bass" { play DropBassA16; }
  clip Prep   "Drop2 Kick" { play repeat(KickBar2, 16); gate = ShortGate; }
  clip Prep   "Drop2 Snare" { play repeat(SnareBar, 16); gate = ShortGate; }
  clip Prep   "Drop2 Hats" { play repeat(HatBar, 16); gate = VeryShortGate; }
  clip Prep   "Drop2 Ride" at 8 bars { play repeat(RideBar, 8); gate = VeryShortGate; }
  clip Weave  "Drop2 Arp" { play DropArpB16; }
  clip Felt   "Drop2 Stabs" { play sequence(StabDropB8, StabDropB8); }
  clip Cluster "Drop2 Crash A" { play CrashHit; }
  clip Cluster "Drop2 Crash B" at 4 bars { play CrashHit; }
  clip Cluster "Drop2 Crash C" at 8 bars { play CrashHit; }
  clip Cluster "Drop2 Crash D" at 12 bars { play CrashHit; }
  clip Spark  "Drop2 Air" at 8 bars { play DropAir8; }
}

section Final(16 bars) {
  clip Grand  "Final Theme" { play sequence(ThemeD, ThemeD2); }
  clip Mirror "Final Counter" { play sequence(CounterFinal, CounterFinal); }
  clip Bass   "Final Bass" { play GBassA16; }
  clip Weave  "Final Arp" { play GArpA16; }
  clip Felt   "Final Stabs" { play sequence(StabFinalA8, StabFinalA8); }
  clip Prep   "Final Kick" { play repeat(KickBar, 16); gate = ShortGate; }
  clip Prep   "Final Snare" { play repeat(SnareBar, 16); gate = ShortGate; }
  clip Prep   "Final Hats" { play repeat(HatBar, 16); gate = VeryShortGate; }
  clip Cluster "Final Crash A" { play CrashHit; }
  clip Cluster "Final Crash B" at 8 bars { play CrashHit; }
  clip Spark  "Final Harm" at 8 bars { play FinalHarm8; }
  clip Spark  "Final Descant" at 12 bars { play FinalDescant; }
}

section Outro(12 bars) {
  clip Grand  "Outro Theme" { play transpose(ThemeA, 2 st); velocity = SwellOutro; }
  clip Deep   "Outro Pedal" { play OutroPedal; velocity = SwellOutro; }
  clip Felt   "Outro Chords" at 4 bars { play OutroChords; velocity = SwellOutro; }
  clip Deep   "Outro Final Chord" at 10 bars { play OutroFinalChord; velocity = SwellOutro; }
  clip Spark  "Outro Harm" { play OutroHarm8; velocity = SwellOutro; }
  clip Grand  "Outro Last" at 8 bars { play OutroLast; velocity = SwellOutro; }
  clip Deep   "Outro Last Pedal" at 8 bars { play OutroLastPedal; velocity = SwellOutro; }
}

arrangement {
  play Intro;
  play VerseA;
  play VerseA2;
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
  insert MasterGlue;
  insert MasterTone;
  insert MasterWarm;
  insert MasterWidth;
  insert MasterLimit;
  gain = 8.6 dB;
}

// --- automation: one long dynamic arc, filter openings per chapter --------
curve MasterArc on musical for 149 whole = keyframes {
  0: 0.9 smoothstep,
  12: 0.93 linear,
  28: 0.96 linear,
  44: 0.98 linear,
  52: 1.0 linear,
  68: 0.99 linear,
  69: 0.94 smoothstep,
  79: 0.92 linear,
  89: 0.95 linear,
  97: 0.99 linear,
  105: 1.0 linear,
  121: 0.99 linear,
  137: 1.0 linear,
  141: 0.95 linear,
  145: 0.9 linear,
  149: 0.86 linear
};
curve WeaveSweep on musical for 149 whole = keyframes {
  0: 3200 linear,
  12: 4800 smoothstep,
  28: 6500 smoothstep,
  52: 10000 smoothstep,
  68: 8000 linear,
  69: 3200 smoothstep,
  89: 4000 linear,
  97: 6500 smoothstep,
  105: 12000 smoothstep,
  121: 10000 linear,
  137: 6000 smoothstep,
  149: 3000 smoothstep
};
curve GrandSweep on musical for 149 whole = keyframes {
  0: 4200 linear,
  12: 8000 smoothstep,
  52: 15000 smoothstep,
  68: 15000 linear,
  69: 6000 smoothstep,
  89: 5000 smoothstep,
  97: 9000 smoothstep,
  105: 16000 smoothstep,
  121: 16000 linear,
  137: 9000 smoothstep,
  149: 4000 smoothstep
};
curve PrepMixArc on musical for 149 whole = keyframes {
  0: 0.15 linear,
  52: 0.42 linear,
  68: 0.3 linear,
  105: 0.55 linear,
  137: 0.45 linear,
  149: 0.2 linear
};

automation master.volume = MasterArc;
automation Weave.WeaveLp.frequency = WeaveSweep;
automation Grand.GrandLp.frequency = GrandSweep;
automation Prep.PrepCrush.mix = PrepMixArc;

export midi("lumenfall.mid");
export wav("lumenfall.wav");

