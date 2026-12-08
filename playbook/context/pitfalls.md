# Pitfalls — language and process failures seen in real runs

This file records failures from the repository's own experiments and from fresh
composition attempts. It is a field guide, not a theory of the model.

## 1. Language failures

The `mplc` diagnostics are specific. Read the first error, not the cascade.

| Symptom | Real cause | Fix |
| --- | --- | --- |
| `project "Basic"` | the project name is quoted like a string | `project Basic {` |
| `tempo 120 bpm` | missing `=` and `;` | `tempo = 120 bpm;` |
| `asset` inside `project` | wrong scope | assets are top-level |
| `track "Keys" role melodic { ... }` | pseudo-syntax from another language | `track Keys { asset = Piano; role = melodic; }` |
| `clip Keys { notes { ... } }` | clip body is not a notes literal | define `let M = notes ...;` then `clip Keys "M" { play M; }` |
| `section S { bars 1 }` | section duration is a header | `section S(1 bars) { ... }` |
| missing `play` | clip body has no expression | add `play M;` |
| `pitches[0]` on a Fragment | indexing is for `[T]` lists | `voicingNotes(V)[0]`, or `cycle(R, voicingNotes(V), vel)` |
| duplicate declaration `Bass` | a `let` and a `track` share a name | rename the value (`BassLine`) or the track |
| sidechain source unknown | the source track is declared later | declare the source track before the consumer |
| `sema-missing-context` | `bars`/`beats` or key functions in a plain function | add `context meter` / `context key` |
| `type-domain` on `velocity` lane | a musical curve used for a relative expression lane | define the lane curve `on relative` |
| `note(root + 3 st, ...)` | no pitch arithmetic | `transpose(note(root, ...), 3 st)` |
| variable inside `notes { ... }` | music literals are static | build with `note()` / `sequence()` |
| `[C4, D4]` as a standalone `let` | no contextual pitch type | use a pitch list from `voicingNotes`, or pass the list directly to `cycle`/`zip` |
| `voicing(...)` with 5 arguments | the signature needs `maxSpacing` | `voicing(chord, low, high, voices, inversion, maxSpacing)` |
| `harmonize(f, offsets, velocity)` | the third argument was a draft; language 0.4.0 takes two | `harmonize(f, offsets)`; generated velocity is 80 |
| a "pad" is monophonic | `cycle(rhythm, pitches, vel)` walks one voice; it does not stack pitches | use `parallel`/`parallelAll` with one `cycle` per voice, or `note(p, ...)` for each chord tone |
| `sema-empty-track` after removing tracks for stems | every declared track must have a clip | mute clips instead of deleting tracks, or build stems by filtering the rendered audio |
| MIDI warning about `master.volume` | non-track automation is not exported to MIDI | expected; the WAV keeps it; do not treat as a compile failure |
| section overflow warning | clip is longer than the section | shorten the clip or lengthen the section |

### The LCP trap

`lcp/v1.1/core/*` is frozen at language 0.3.0. It says list indexing is unsupported and
does not describe `tie`. Both are false for the current compiler. Use
`playbook/context/language.md`; treat the LCP as a benchmark fixture, not a reference.

### The example-name trap

The benchmark failure report (`docs/reports/smoke-failure-audit.md`) records a model
renaming `track Piano` to `track Keys` because the LCP example used `Keys`. This is not
a syntax error; it is a **scope violation**. For edits, copy the target's identifiers,
not the example's.

## 2. Process failures

These compile but produce weak music.

| Symptom | Cause | Fix |
| --- | --- | --- |
| the piece is a long sequence of unrelated loops | no motif or development plan | write a motif bank and two transformations first |
| every section is the same density | energy treated as volume | change orchestration and register at boundaries |
| the melody is a scale run | pitch chosen by grid, not by chord/contour | mark strong beats, choose chord tones/tensions, add rests |
| the chord changes every beat | harmonic rhythm confused with motion | hold chords for 1-2 bars; let rhythm carry motion |
| the bass doubles the melody | no role separation | bass = roots/fifths; lead = contour |
| the pad covers everything | too much sustain in the same register | high-pass, lower, or remove the pad in dense sections |
| the drop adds a lead but no impact | no preparation, no subtraction before it | remove drums/bass for a bar; change register and texture |
| the ending fades out | no closure | recall the motif, resolve to the tonic, keep a tail |
| the piece is 4 minutes of the same 8 bars | form is a loop | add a contrasting section; change harmonic rhythm and texture |
| the edit rewrites the whole file | no frame | record target + keep-set before editing; diff after |
| the agent says "it sounds great" | no listening | mark L4 `not assessed`; use analysis facts only |

## 3. Diagnosis order

When something is wrong, do not start with the mix:

1. **Compile.** Fix the first error. Ignore the cascade.
2. **Form.** Do section durations, clip lengths and arrangement order match the design?
3. **Harmony.** Is there a timeline? Do bass and melody agree at strong beats?
4. **Material.** Is the motif present, and is it developed or re-typed?
5. **Arrangement.** Does each section have a job and a first focus?
6. **Production.** Only now check gain, EQ, space and loudness.

A mix cannot fix an empty form. A form cannot fix a missing motif.

## 4. When a repair fails twice

- Stop changing the same line.
- Re-read the relevant section of `context/language.md`.
- Reduce the program to the smallest fragment that reproduces the diagnostic.
- If the fragment is legal, the problem is in the surrounding scope (names, order,
  section length).
- If the fragment is illegal, the problem is syntax; copy a verified pattern from
  `context/idioms.md`, not from memory.

## 5. When the music is weak but the code is fine

- Remove one part and listen/read the report again.
- Change one axis (register, rhythm, harmony) rather than adding a new idea.
- Check that every section's first focus is distinct.
- Check that the motif returns at least once with a changed axis.
- Check that the peak is prepared and that something is withheld.
- If none of that helps, the brief or the motif is wrong; go back one stage. Do not
  keep mixing.

## 6. Claim discipline

These sentences are safe:

- "`mplc check` reports zero errors."
- "The raw render is -18.2 LUFS and -6.5 dBTP; it is not clipped."
- "The harmony timeline has four chords over eight bars."
- "The lead spans 19 semitones."
- "I did not hear the render; L4 is not assessed."

These are not safe unless evidenced:

- "It sounds warm/wide/punchy."
- "The melody is memorable."
- "The mix is professional."
- "This is better than the previous version."

The last one requires a blind comparison or a listener, not a report.
