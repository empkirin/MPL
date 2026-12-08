// Motif lab for Demo: Chrysalis. The selected motif and its three derived variants.
// Check: build\Release\mplc.exe check playbook\works\demo-artcore\04-motifs.mpl

project ChrysalisMotifs {
  tempo = 150 bpm;
  meter = 4/4;
  key = F# minor;
}

asset PianoAsset = instrument("ConcertPiano");

let M = notes span 2 whole {
  F#5 @ 0 for 3/8 vel 94,
  A5 @ 3/8 for 3/8 vel 98,
  G#5 @ 3/4 for 1/4 vel 88,
  C#5 @ 1 for 1/4 vel 92,
  B4 @ 5/4 for 1/8 vel 86,
  A4 @ 11/8 for 1/8 vel 84,
  F#4 @ 3/2 for 1/2 vel 80
};

let M_rev = reverse(M);
let M_lift = transpose(M, 5 st);
let M_high = transpose(M, 7 st);

track Keys { asset = PianoAsset; role = melodic; }

section A(2 bars) { clip Keys "M" { play M; } }
section B(2 bars) { clip Keys "M_rev" { play M_rev; } }
section C(2 bars) { clip Keys "M_lift" { play M_lift; } }
section D(2 bars) { clip Keys "M_high" { play M_high; } }

arrangement {
  play A;
  play B;
  play C;
  play D;
}

export midi("chrysalis-motifs.mid");
