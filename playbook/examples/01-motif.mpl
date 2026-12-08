// Playbook example 1: one motif, three transformations, two phrases.
// Check: build\Release\mplc.exe check playbook\examples\01-motif.mpl

project MotifLab {
  tempo = 128 bpm;
  meter = 4/4;
  key = F# minor;
}

asset Piano = instrument("ConcertPiano");

// One bar: short-short-long-long, arch up then down to the fifth.
let M = notes span 1 whole {
  F#4 @ 0 for 1/8 vel 92,
  A4 @ 1/8 for 1/8 vel 86,
  C#5 @ 1/4 for 1/4 vel 98,
  B4 @ 1/2 for 1/2 vel 82
};

// Derived material. Change M and every variant follows.
let M_up = transpose(M, 12 st);
let M_rev = reverse(M);
let M_aug = stretch(M, 2);

// Question: original then octave. Answer: reversed then augmented.
let Question = sequence(M, M_up);
let Answer = sequence(M_rev, M_aug);

// The answer ends on the same pitch class as the question's last note,
// so the phrase closes without a new idea.
let Theme = sequence(Question, Answer);

track Keys { asset = Piano; role = melodic; }

section A(2 bars) {
  clip Keys "Question" { play Question; }
}

section B(3 bars) {
  clip Keys "Answer" { play Answer; }
}

arrangement {
  play A;
  play B;
}

export midi("01-motif.mid");
export wav("01-motif.wav");
