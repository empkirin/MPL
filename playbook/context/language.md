# MPL language card (language 0.4.0, compiler 0.5.0-beta)

This is the **current** writing reference for agents. It is deliberately smaller than
`docs/language-spec.md`; the spec and the compiler remain authoritative.

## Read this first if you learned MPL from `lcp/`

The frozen Language Context Packages in `lcp/v1` and `lcp/v1.1` describe **language
0.3.0** and compiler 0.4.0. They are experiment fixtures, not the current language.
Two corrections matter immediately:

| LCP v1.1 says | Current language 0.4.0 |
| --- | --- |
| "List indexing such as `pitches[0]` is NOT supported" | `[T]` indexing and slicing **are** supported: `P[0]`, `P[1:3]`, `P[:2]`, `P[1:]` |
| No `tie`; sustained notes are truncated at boundaries | `tie(first, second)` joins the boundary note |
| Grammar list is language 0.3.0 | `for ... where`, list comprehensions and collection access are available |

Do not copy the LCP "return exactly one program, no prose" output protocol into a
composition session. It is a benchmark protocol, not a working method.

## Minimal complete program

```mpl
project Sketch {
  tempo = 120 bpm;
  meter = 4/4;
  key = C major;
}

asset Piano = instrument("ConcertPiano");

let M = notes span 1 whole {
  C4 @ 0 for 1/4 vel 96,
  D4 @ 1/4 for 1/4 vel 96,
  E4 @ 1/2 for 1/4 vel 90,
  G4 @ 3/4 for 1/4 vel 92
};

track Keys { asset = Piano; role = melodic; }

section A(1 bars) {
  clip Keys "M" { play M; }
}

arrangement { play A; }

export midi("sketch.mid");
export wav("sketch.wav");
```

Every top-level declaration ends with `;` except `track`, `section`, `arrangement`,
`bus`, `master` and `processor` blocks. The closing `}` of those blocks is not
followed by `;` (an extra `;` after `processor`/`bus` is tolerated by the current
parser, but do not rely on it).

## Top-level order and names

```text
[module Name;]
[import "path"; ...]
project Name { tempo = ...; meter = ...; key = ...; }
declarations...
```

- Declarations must precede use.
- **All named declarations share one namespace.** A `let Bass` and a `track Bass`
  collide. Use `BassLine` for the value and `Bass` for the track, or vice versa.
- A `sidechain Comp from Drums` requires the `Drums` track to be declared before the
  track that uses the sidechain.
- `import` paths are repository-relative, e.g. `import "std/voicing.mpl";`.

## Values and literals

```mpl
let A = melody { F#4: 1/8, A4: 1/8, C#5: 1/4, B4: 1/2 };

let B = notes span 2 whole {
  D4 @ 0 for 1/2 vel 80,
  F4 @ 1/2 for 1/4 vel 76,
  A4 @ 3/4 for 1/4 vel 82
};

let R = rhythm { hit 1/8 accent 2, hit 1/8, rest 1/8, hit 1/4 };

let H = harmony span 4 whole {
  "Dm9" @ 0 whole for 1 whole,
  "G7b9" @ 1 whole for 1 whole
};

let C = chord("Fmaj9");
let V = voicing(C, F3, F5, 4, 0, 12);
```

- `melody` is a sequential single-voice literal: `Pitch: duration`.
- `notes span` is an explicit-offset literal, polyphonic: `Pitch @ position for duration
  [vel N]`. `span` may be omitted only when the extent is unambiguous.
- `rhythm` is hit/rest events. `hit` takes an optional `accent` integer.
- `harmony span` is a chord timeline. Chords do not create notes by themselves.
- A bare `1/4` in a music literal is a **whole-note fraction**: a quarter note.
- `1 bars`, `1 beats`, `1 whole` are explicit duration units. Do not mix units.
- Pitch literals are valid in pitch positions (music literals and builtin arguments),
  not as general expressions. `let Ps = [C4, D4];` is not valid; derive a list with
  `voicingNotes(...)` and index it.

## Types

`Fragment`, `Rhythm`, `Chord`, `Harmony`, `Voicing`, `Pitch`, `Duration`, `Position`,
`Int`, `Number`, `Bool`, `String`, `Key`, `Curve`, `[T]`.

`Fragment` is playable. `Rhythm` is not playable without pitches; combine it with a
pitch list using `cycle`, `zip`, or a stdlib helper. `Voicing` carries pitch spacing and
voice-leading status; `voicingNotes(V)` gives the pitches.

`cycle(rhythm, pitches, velocity)` is **monophonic**: it walks the rhythm and cycles
through the pitch list, one note per hit. It does not stack a chord. To play a chord,
use `parallel` or `parallelAll` with one `cycle` per voice:

```mpl
let R = rhythm { hit 1 whole };
let V = voicing(chord("F#m9"), F#3, F#5, 4, 0, 19);
let Ps = voicingNotes(V);
let Chord = parallel(
  cycle(R, [Ps[0]], 54),
  cycle(R, [Ps[1]], 54),
  cycle(R, [Ps[2]], 54),
  cycle(R, [Ps[3]], 54)
);
```

A one-hit rhythm passed to `cycle` produces one note, not a chord. This is a common
cause of a "pad" that is actually a monophonic line.

## Context

Functions that use `bars`, `beats`, the metric hierarchy, or `chordAtBar` need
`context meter`. Functions that use `diatonicTranspose`, key-relative operations, or
`harmonize` need `context key`.

```mpl
fn cell(root: Pitch, velocity: Int) -> Fragment {
  return sequence(
    note(root, 1/4, velocity),
    transpose(note(root, 1/4, velocity), 3 st)
  );
}

fn held(root: Pitch, velocity: Int) -> Fragment {
  return note(root, 1 whole, velocity);
}
```

Functions are pure, have no recursion, and end with `return`. The call-depth budget is
16; do not build a chain of helper calls that deep.

**Music literals are static.** `melody`, `notes`, `rhythm` and `harmony` literals do not
accept variables or expressions: pitches, positions, durations and velocities inside
them must be literals. To build material from parameters, use `note()`, `sequence()`,
`transpose()` and the other Fragment operators. There is no pitch arithmetic such as
`root + 3 st`; transpose the note instead.

## Control flow and collections

```mpl
let Parts = for i in range(0, 4) {
  note(C4, 1/8, 80 + i * 4)
};
let M = sequenceAll(Parts);

let Loud = if 1 > 0 { 100 } else { 80 };

let V = voicing(chord("Am9"), A2, A4, 4, 0, 12);
let Ps = voicingNotes(V);
let Top = Ps[3];
let Inner = Ps[1:3];
let Count = length(Ps);
```

- `for` returns a list; `sequenceAll` joins a list of fragments.
- `if` is an expression and needs both branches.
- Indexing is zero-based; negative indices and out-of-range indices are errors.
- Slices are half-open; `P[:]` copies.
- List indexing works on `[T]` values, not on `Fragment`, `Rhythm` or `Harmony`.

## Sections, clips and meter

```mpl
section A(4 bars) meter 7/8 grouping 2+2+3 {
  clip Keys "M" { play M; }
  clip Bass "Roots" at 1 bars { play Roots; }
}
```

- `section Name(N bars)` has a fixed duration. Durations must end on a bar boundary.
- A section-level `meter` changes the meter for that section.
- A clip may have an optional name and an `at <position>` offset relative to the
  section start.
- A clip body must contain `play <expression>;` and may contain `velocity`, `timing`,
  `gate` and `pan` expression bindings.
- A clip longer than its section produces a diagnostic or warning; check the build.
- `arrangement { play A; play B; }` plays sections in order.

Meter changes inside a section use `meter N/D grouping ... at <position>;` and must
fall on a bar boundary. Mid-bar changes are unsupported. Prefer changing meter at a
section boundary unless you specifically need an in-section change.

## Mix and production

```mpl
curve Shape on relative = linear(0.7, 1.0);
curve Build on musical for 8 bars = linear(0.6, 1.0);

processor Comp = compressor {
  threshold = -20 dB;
  ratio = 4;
  attack = 8 ms;
  release = 140 ms;
  makeup = 2 dB;
};

processor Hall = reverb { room = 0.72; damping = 0.35; mix = 0.55; };

bus Rev {
  insert Hall;
  gain = -4 dB;
}

track Piano {
  asset = PianoAsset;
  role = melodic;
  gain = -2 dB;
  pan = -0.15;
  send 0.3 to Rev;
  insert Comp;
}

track Drums { asset = Kick; role = percussion; gain = -3 dB; }

track Bass {
  asset = BassAsset;
  role = bass;
  gain = -4 dB;
  insert Comp;
  sidechain Comp from Drums;
}

master { insert Comp; gain = -1 dB; }

section A(8 bars) {
  clip Piano "P" { play M; velocity = Shape; }
  clip Drums "K" { play KickPattern; }
  clip Bass "B" { play BassLine; }
}

arrangement { play A; }

automation Piano.volume = Build;
automation Rev.Hall.mix = Build;
automation master.volume = Build;

export wav("piece.wav");
export midi("piece.mid");
```

Processor kinds: `gain`, `pan`, `biquad`, `eq`, `compressor`, `delay`, `reverb`,
`limiter`, plus the artcore additions `flanger`, `chorus`, `pingpong`. Processor
parameters are declared with `name = value;`. Track fields are `asset`, `role`, `gain`,
`pan`, `insert`, `send ... to ...`, `sidechain ... from ...`.

Automation modes are `replace` (default), `add`, `multiply`. A `musical` curve is
mapped over bars; a `relative` curve is normalized.

## Exports

```mpl
export midi("piece.mid");
export wav("piece.wav");
export audio("piece.wav");
```

`midi` quantizes expression timing to ticks and emits a warning. That warning is
expected for humanized timing; it is not a failure.

## New in language 0.4.0 (compiler 0.5.0-beta)

### List access

```mpl
let V = voicing(chord("Dm9"), D3, D5, 4, 1, 19);
let Ps = voicingNotes(V);
let Top = Ps[length(Ps) - 1];
let Lower = Ps[0:2];
```

### Tie

```mpl
let A = notes span 1/2 whole { C4 @ 0 for 1/4 vel 90, D4 @ 1/4 for 1/4 vel 90 };
let B = notes span 1/2 whole { D4 @ 0 for 1/4 vel 90, E4 @ 1/4 for 1/4 vel 90 };
let AB = tie(A, B);
```

`tie` merges the last note of `A` with the first note of `B`. They must have the same
pitch and be the only boundary notes. Ties do not cross clips.

### Comprehension and slices

```mpl
let R = rhythm { hit 1/8, rest 1/8, hit 1/4 };
let Ps = voicingNotes(voicing(chord("Am9"), A2, A4, 4, 0, 12));
let Upper = Ps[0:2];
let M = sequence(cycle(R, Upper, 90), cycle(R, Ps, 82));
```

## Invalid syntax seen in real runs

These are not MPL. They were all produced by models:

```text
project "Basic" { ... }              // project name is an identifier, no quotes
tempo 120 bpm                        // need tempo = 120 bpm;
track "Keys" role melodic { ... }    // track Keys { asset = ...; role = ...; }
clip Keys { notes { ... } }          // clip body is play <expression>;
section S { bars 1 }                 // section S(1 bars) { ... }
let x = note(C4)                     // note takes pitch, duration, velocity
C4 at 0 duration 1/4 velocity 96     // use notes span { C4 @ 0 for 1/4 vel 96 }
P[0] where P is a Fragment          // indexing is for lists
```

## Diagnostics quick table

| Code | Meaning | Fix |
| --- | --- | --- |
| `parse-expected-equal` after `tempo` | `=` missing | `tempo = 120 bpm;` |
| `parse-expected-lbrace` after `project` | quoted or malformed name | `project Name {` |
| `parse-expected-semicolon` | missing `;` | add it after the declaration |
| `parse-missing-play` | clip has no `play` | `play M;` |
| `parse-unexpected-clip-item` | notes written directly in a clip | wrap in a `let` and `play` it |
| `sema-unknown-name` | typo or used before declaration | declare first; check spelling |
| `sema-duplicate-symbol` | two declarations share a name | rename one |
| `sema-missing-context` | bars/key operation in a plain function | add `context meter` or `context key` |
| `type-arity` | wrong number of arguments | check the signature |
| `type-mismatch` | wrong type/unit | `@` needs Position, `for` needs Duration |
| `type-domain` on `velocity`/`timing` lane | a clip expression used a musical curve | define the lane curve `on relative` |
| `sema-section-overflow` | clip extends past the section | shorten it or split the section |
| `limit-call-depth` | call chain too deep | flatten the helpers |
| `type-index-not-list` | indexed a Fragment/Rhythm | index a `[T]` list, or use `voicingNotes` |

## Builtin surfaces worth knowing

- Fragment: `note`, `rest`, `sequence`, `parallel`, `repeat`, `stretch`, `transpose`,
  `diatonicTranspose`, `harmonize`, `reverse`, `shift`, `syncopate`, `sequenceAll`,
  `parallelAll`. `harmonize(f, offsets)` takes exactly two arguments; generated notes
  use velocity 80.
- Rhythm: `rhythm`, `overlay`, `union`, `intersect`, `difference`, `complement`,
  `subdivide`, `accent`, `realign`, `commonPeriod`, `period`, `metricAccent`, `zip`,
  `cycle`, `accentFollow`, `retrigger`.
- Harmony/voicing: `chord`, `chordAt`, `chordAtBar`, `voicing`, `voiceLead`,
  `voicingNotes`, `voicingStatus`, `voicingMovement`, `voicingCrossings`,
  `voicingComplete`, `commonTones`, `interval`, `pitchClass`, `fragmentRange`,
  `noteOverlap`, `parallelPerfects`.
- Stdlib: `StdAnalysis`, `StdHarmony`, `StdRhythm`, `StdVoicing` (21 exports). See
  `stdlib/` and `playbook/context/idioms.md`.

For the complete normative surface, read `docs/language-spec.md`, `docs/grammar.ebnf`
and the relevant spec; for exact signatures, read the headers under `include/mpl/`.
