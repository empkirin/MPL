import "std/harmony.mpl";

project Probe {
  tempo = 150 bpm;
  meter = 4/4;
  key = F minor;
}

let C1 = chord("Gbmaj7");
let C2 = chord("D7b9");
let C3 = chord("Eb/G");
let C4 = chord("Ebmaj9");
let C5 = chord("Abmaj7");
let C6 = chord("Bbm9");
let C7 = chord("Cm9");
let C8 = chord("Bb6");
let H1 = chordNotes("Gbmaj7", Gb3, Gb5, 5, 0);
let H2 = chordNotes("Eb/G", Eb3, Eb5, 5, 0);
let T = notes span 1 bars {
  C5 @ 0 for 3/16 vel 100,
  Ab5 @ 3/16 for 3/16 vel 100,
  F5 @ 6/16 for 2/16 vel 100
};
let S = stretch(T, 1/2);
let S2 = stretch(T, 2);
let D = subdivide(rhythm { hit 1/8 }, 2);
let N7 = notes span 7/4 whole { C5 @ 0 for 3/16 vel 100 };
let Long = notes span 4 bars { F1 @ 0 for 4 bars vel 100 };
let R7 = rhythm { hit 7/4 whole };
let Ch = cycle(R7, chordNotes("Fm9", F3, F5, 5, 0), 50);
let All = sequence(S, S2, N7);
let Lift = transpose(T, 2 st);
