# Idiomatic MPL

An idiom is a small, verified shape that expresses a musical intention. These are
mined from `examples/` and `projects/`, then reduced so the *reason* is visible. They
are not a style; they are a vocabulary.

Each entry gives: when to use it, the shape, why it works, how to check it, and the
anti-pattern it prevents. The snippets are shapes, not complete programs; the files in
`playbook/examples/` are the canonical runnable versions. Every syntax form used here
has been compiled against the current compiler.

## 1. Name the motif, derive the variants

**Use when** a theme must be recognizable across sections.

```mpl
let M = melody {
  F#4: 1/8, A4: 1/8, C#5: 1/4, B4: 1/2
};

let M_up = transpose(M, 12 st);
let M_rev = reverse(M);
let M_aug = stretch(M, 2);
let Theme = sequence(M, M_up, M_rev, M_aug);
```

**Why:** one edit to `M` propagates. The listener hears one identity under different
light. `transpose` keeps intervals and rhythm; `reverse` keeps the pitch set and
rhythm but changes direction; `stretch` keeps contour and changes scale.

**Check:** the report shows derivation edges from `M`, not four unrelated literals.

**Anti-pattern:** writing `ThemeA`, `ThemeB`, `ThemeC` as separate note lists. That is
three motifs, not development.

## 2. Question and answer

**Use when** a phrase needs closure without a new idea.

```mpl
let Q = melody { F#4: 1/4, A4: 1/4, C#5: 1/4, B4: 3/4 };
let A = transpose(Q, -5 st);
let Phrase = sequence(Q, A);
```

**Why:** the answer reuses the rhythm and contour but ends lower, so it feels like a
response. A transposition down a fourth is one option; a diatonic transposition or a
changed final note are others.

**Check:** the two halves have the same rhythmic shape; the second ends on a stable
chord tone.

**Anti-pattern:** a second phrase with a different rhythm and a different register,
which sounds like a new section rather than an answer.

## 3. Put harmony on a shared timeline

**Use when** more than one part must agree about chords.

```mpl
import "std/harmony.mpl";

let H = harmony span 8 whole {
  "F#m9" @ 0 whole for 2 whole,
  "Dmaj9" @ 2 whole for 2 whole,
  "Bm9"   @ 4 whole for 2 whole,
  "C#7b9" @ 6 whole for 2 whole
};

let R = rhythm { hit 1/8, hit 1/8, hit 1/4, rest 1/4 };

let Piano = sequence(
  arpBarAt(R, H, 0 whole, F#3, F#5, 4, 92),
  arpBarAt(R, H, 2 whole, F#3, F#5, 4, 92),
  arpBarAt(R, H, 4 whole, F#3, F#5, 4, 92),
  arpBarAt(R, H, 6 whole, F#3, F#5, 4, 92)
);
```

**Why:** the chord is declared once; the arpeggio, bass and pad read the same truth.
Changing `H` reharmonizes every reader.

**Check:** the report's harmony section lists the timeline; strong-beat melody notes
are chord tones or declared tensions.

**Anti-pattern:** hard-coding chord tones into every part, so a later chord change
leaves one part behind.

## 4. Voice-lead the pad instead of stacking every chord in root position

**Use when** sustained harmony moves and you want smooth inner voices.

```mpl
let V0 = voicing(chordAt(H, 0 whole), F#3, F#5, 4, 0, 19);
let V1 = voiceLead(voicingNotes(V0), chordAt(H, 2 whole), F#3, F#5, 7, 19, false);
let V2 = voiceLead(voicingNotes(V1), chordAt(H, 4 whole), F#3, F#5, 7, 19, false);

let R = rhythm { hit 1/2, hit 1/2 };

// One cycle per voice, then parallel: cycle alone is monophonic.
fn padOf(r: Rhythm, v: Voicing, velocity: Int) -> Fragment {
  let ps = voicingNotes(v);
  return parallel(
    cycle(r, [ps[0]], velocity),
    cycle(r, [ps[1]], velocity),
    cycle(r, [ps[2]], velocity),
    cycle(r, [ps[3]], velocity)
  );
}

let Pad = sequence(padOf(R, V0, 72), padOf(R, V1, 72), padOf(R, V2, 72));
```

**Why:** `voiceLead` keeps common tones and limits movement. The pad stops jumping and
starts connecting. `voicingStatus(V1)` records whether the constraints were met. The
`padOf` shape prevents the common bug where `cycle` is mistaken for a chord stack.

**Check:** `voicingStatus` is `strictly-satisfied` or `within-tolerance`; no voice
crosses (`voicingCrossings`); the report shows a pad range of about an octave.

**Anti-pattern:** a root-position triad on every chord change, which sounds like a
keyboard exercise and fights the bass.

## 5. Separate rhythm from pitch

**Use when** the groove has a different period from the harmony.

```mpl
let R3 = rhythm { hit 1/8, hit 1/8, hit 1/16, rest 1/16 };
let R5 = rhythm { hit 1/8 accent 2, hit 1/8, hit 1/8, rest 1/8 };

let Cycle = commonPeriod(R3, R5);
let A = realign(R3, Cycle);
let B = realign(R5, Cycle);
let Composite = union(A, B, 1/16);
```

**Why:** rhythm is a value. `commonPeriod` makes the two layers line up after a known
number of repetitions; `union` shows the composite attack pattern. `3` against `5`
becomes intentional, not accidental.

**Check:** the composite rhythm has the accents you expect; `commonPeriod` is not
smaller than the phrase.

**Anti-pattern:** writing the composite by hand, then losing the relationship when one
layer changes.

## 6. Build drums from roles, not from one kit blob

**Use when** the groove needs control over kick, snare and hats independently.

```mpl
asset Kick  = sample("KickBody");
asset Snare = sample("SnareDesign");
asset Hat   = sample("HatDesign");

let KickPat = notes span 1 whole {
  C2 @ 0 for 1/16 vel 112,
  C2 @ 1/2 for 1/16 vel 104,
  C2 @ 7/8 for 1/16 vel 60
};

let SnarePat = notes span 1 whole {
  D2 @ 1/4 for 1/16 vel 108,
  D2 @ 3/4 for 1/16 vel 112
};

let HatPat = notes span 1 whole {
  F#2 @ 1/8 for 1/16 vel 64,
  F#2 @ 3/8 for 1/16 vel 58,
  F#2 @ 5/8 for 1/16 vel 62,
  F#2 @ 7/8 for 1/16 vel 60
};

track KickT  { asset = Kick;  role = percussion; gain = -3 dB; }
track SnareT { asset = Snare; role = percussion; gain = -5 dB; }
track HatT   { asset = Hat;   role = percussion; gain = -12 dB; pan = 0.2; }
```

**Why:** each role has its own level, pan and pattern. A fill is a change to one role,
not a new kit. Separate tracks also make sidechain and EQ possible.

**Check:** kick and bass do not fight for the same low-mid; the hat pattern leaves room
for the lead; the report shows three percussion tracks with different densities.

**Anti-pattern:** one `DrumKit` track with every pitch, where you cannot balance or
process the parts independently.

## 7. Make energy a change of orchestration, not only velocity

**Use when** a section must feel bigger without adding noise.

```mpl
section Intro(4 bars) {
  clip Piano "M" { play M; }
}

section A(8 bars) {
  clip Piano "M" { play M; }
  clip Bass "Roots" { play BassLine; }
  clip Hats "Pulse" { play HatLoop; }
}

section B(8 bars) {
  clip Piano "M" { play M; }
  clip Bass "Roots" { play BassLine; }
  clip Hats "Pulse" { play HatLoop; }
  clip Strings "Line" { play CounterLine; }
  clip Lead "Top" { play LeadLine; }
}
```

**Why:** the ear hears new registers and new roles, not just a higher number. The
return to Intro-orchestration at the end is a real drop in density.

**Check:** the report's density curve rises and falls; each section has a different
first focus; removing one part would be audible.

**Anti-pattern:** every section with the same five tracks and a slightly higher
velocity. That is a volume change, not an arrangement.

## 8. Use the meter as a compositional parameter

**Use when** the phrase needs a different weight, not just a faster rhythm.

```mpl
// Cell is one bar of 7/8, e.g. three 1/8 hits and a 1/8 rest.
section Break(4 bars) meter 7/8 grouping 3+2+2 {
  clip Piano "Cell" { play repeat(Cell, 4); }
}
```

**Why:** the grouping changes where the accents fall. `3+2+2` is not the same music as
`2+2+3` even at the same tempo. Section-level meter keeps the change readable.

**Check:** the clip's total length matches `4 bars` under 7/8 (14 whole-note eighths),
and the accents land on the grouping.

**Anti-pattern:** writing 7/8 as "4/4 with a missing eighth", which loses the grouping
and the phrase.

## 9. Automate the form, not every parameter

**Use when** a build, filter opening, or duck needs to follow the section.

```mpl
curve Open on musical for 8 bars = keyframes {
  0: 400 linear,
  4: 1200 linear,
  8: 5000 smoothstep
};

curve Duck on musical for 8 bars = linear(-30, -18);

automation Piano.Eq.frequency = Open;
automation Bass.Comp.threshold = Duck;
```

**Why:** the curve is a musical object with a domain and a length. It can be stretched,
reversed and reused. One curve per structural idea is easier to reason about than ten
independent wand movements.

**Check:** the automation length matches the section; the audible change coincides with
the form; no parameter is automated without a target.

**Anti-pattern:** automating everything because the DAW can. Automation that does not
map to a section is decoration.

## 10. Sidechain only where the collision is real

**Use when** the kick and bass (or pad and lead) occupy the same time and frequency
range.

```mpl
processor BassComp = compressor {
  threshold = -22 dB; ratio = 4; attack = 8 ms;
  release = 140 ms; makeup = 2 dB;
};

track Drums { asset = Kick; role = percussion; }
track Bass {
  asset = SubBass; role = bass;
  insert BassComp;
  sidechain BassComp from Drums;
}
```

**Why:** the compressor is keyed by the drums, so the bass dips only when the kick
hits. `makeup` restores the average level instead of turning the bass down forever.

**Check:** the kick transient is audible; the bass does not pump on every beat when the
kick is absent; the report shows the sidechain relationship.

**Anti-pattern:** sidechaining every track to the kick, which makes the whole mix
breathe and removes the impact.

## 11. Tie instead of re-attacking

**Use when** a note must sustain across a boundary without a new attack.

```mpl
let A = notes span 1/2 whole { C4 @ 0 for 1/4 vel 90, D4 @ 1/4 for 1/4 vel 90 };
let B = notes span 1/2 whole { D4 @ 0 for 1/4 vel 90, E4 @ 1/4 for 1/4 vel 90 };
let AB = tie(A, B);
```

**Why:** the D is one logical note, not two attacks. This matters for pads, bass and
any line where a re-attack would break the phrase.

**Check:** the boundary note is the same pitch on both sides; the report's event count
drops by one; the render has no gap.

**Anti-pattern:** using a longer note in one fragment and hoping it lines up, or
accepting the re-attack because it "sounds fine".

## 12. Edit the definition, not the copies

**Use when** the same material appears in several sections and one detail must change.

```mpl
let M = melody { F#4: 1/8, A4: 1/8, C#5: 1/4, B4: 1/2 };
let M_up = transpose(M, 12 st);
let ThemeA = sequence(M, M_up);
let ThemeB = sequence(M_up, M);
```

Change `M` once; `ThemeA`, `ThemeB` and every clip that plays them update. If the task
is "change the last note of the theme in the final section only", introduce a separate
derived value for that section rather than editing the shared `M`.

**Check:** the report shows the same source label in both sections; the diff is one
line; no other identifier changed.

**Anti-pattern:** editing one clip's note list while the same material remains in three
other places, creating a hidden inconsistency.

## 13. Guard variation with a seed

**Use when** a pattern needs measured variation, not a new idea.

```mpl
fn vary(root: Pitch, seed: Int, count: Int) -> Fragment {
  let parts = for i in range(0, count) {
    if random(seed, i) > 0.6 {
      transpose(note(root, 1/16, 84), 12 st)
    } else {
      rest(1/16)
    }
  };
  return sequenceAll(parts);
}
```

**Why:** `random(seed, index)` is deterministic: the same seed produces the same
variation, so the piece is reproducible. Use it for ornaments, ghost notes and
texture, not for the identity of the theme.

**Check:** the same seed reproduces the same events; the variation does not erase the
motif; the report's event count is stable across builds.

**Anti-pattern:** randomizing pitches in the main theme. The listener cannot remember
what they cannot predict.

## 14. Read the top voice from a voicing

**Use when** a counterline or lead must double the top of a chord.

```mpl
let V = voicing(chordAt(H, 0 whole), F#3, F#5, 4, 0, 19);
let Ps = voicingNotes(V);
let Top = Ps[length(Ps) - 1];
let Doubling = note(Top, 1/2, 72);
```

**Why:** the top voice is a real value, not a guess. Indexing is supported on lists in
language 0.4.0; it is not supported on `Fragment`.

**Check:** `length(Ps)` is correct; the top note is inside the lead register; the
doubling does not cross the melody.

**Anti-pattern:** indexing a `Fragment` (`M[0]`) or copying the pitch list by hand.

## 15. Recall the opening at the end

**Use when** the form needs closure.

```mpl
section Outro(4 bars) {
  clip Piano "Recall" { play sequence(M, reverse(M)); }
  clip Pad "Tail" { play cycle(R, [F#3, A3, C#4], 64); }
}
```

**Why:** the same motif, thinner orchestration. The listener recognizes the material
and hears how the piece has changed around it. This is closure without a new idea.

**Check:** the final section uses the motif label; the density is lower than the peak;
the last chord is the tonic or a declared final sonority.

**Anti-pattern:** ending with a new theme, a fade-out of the densest section, or an
unrelated cadence.
