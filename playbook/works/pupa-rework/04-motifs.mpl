// Motif lab — Pupa Rework.
// Four key statements of the same two-bar motif, then the main transformations.
// Check: build\Release\mplc.exe check playbook\works\pupa-rework\04-motifs.mpl

project PupaMotifs {
  tempo = 202 bpm;
  meter = 4/4;
  key = G# minor;
}

asset PianoAsset = instrument("ConcertPiano");

// Original motif: a fifth leap, a semitone neighbour, a descent to G#, then a rising answer.
let M = notes span 2 whole {
  G#5 @ 0 for 1/8 vel 100,
  D#6 @ 1/8 for 1/8 vel 102,
  C#6 @ 1/4 for 1/16 vel 94,
  B5 @ 5/16 for 1/16 vel 90,
  A#5 @ 3/8 for 1/4 vel 96,
  G#5 @ 5/8 for 1/4 vel 88,
  F#5 @ 1 for 1/4 vel 92,
  G#5 @ 5/4 for 1/8 vel 96,
  A#5 @ 11/8 for 1/8 vel 98,
  B5 @ 3/2 for 1/2 vel 104
};

let M_f = transpose(M, -3 st);   // F minor episode
let M_cs = transpose(M, 5 st);   // C# minor break
let M_a = transpose(M, 1 st);    // A minor lift

let M_rev = reverse(M);
let M_oct = transpose(M, 12 st);
let M_aug = stretch(M, 2);
let M_dim = stretch(M, 1/2);

track Keys { asset = PianoAsset; role = melodic; }

section A(2 bars) { clip Keys "M" { play M; } }
section B(2 bars) { clip Keys "M_f" { play M_f; } }
section C(2 bars) { clip Keys "M_cs" { play M_cs; } }
section D(2 bars) { clip Keys "M_a" { play M_a; } }
section E(2 bars) { clip Keys "M_rev" { play M_rev; } }
section F(4 bars) { clip Keys "M_aug" { play M_aug; } }
section G(1 bars) { clip Keys "M_dim" { play M_dim; } }

arrangement {
  play A;
  play B;
  play C;
  play D;
  play E;
  play F;
  play G;
}

export midi("pupa-motifs.mid");
