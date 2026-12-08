# Workflow — from a brief to a finished MPL piece

The workflow is a sequence of small, checkable stages. It exists to stop the two
failure modes that dominate one-shot generation: **starting from the whole piece** and
**repairing by rewriting**.

A stage is done only when its gate passes. A gate has two parts: a machine check
(compile, report, analysis) and a judgement check (the questions in the stage). When
they disagree, the judgement wins for musical decisions and the machine wins for
correctness.

## Stage map

| Stage | Artifact | Question it answers | Gate |
| --- | --- | --- | --- |
| 0. Brief | `00-brief.md` | What is this piece for, and what must not move? | G0 |
| 1. Reference | `01-reference.md` | Which abstract features are we borrowing? | G1 (optional) |
| 2. Design | `02-design.json`, `03-design.md` | What is the form, motif plan, harmony and palette? | G2 |
| 3. Motif lab | `04-motifs.mpl`, `04-motifs.md` | What is the identity, and how does it vary? | G3 |
| 3b. Lead sheet (>32 bars) | `05-lead-sheet.mpl`, `05-lead-sheet.md` | Can a 64+ bar monophonic line stand without harmony? | G3b |
| 4. Composition | `05-composition.mpl` | Does the piano skeleton work on its own? | G4 |
| 5. Arrangement | `06-arrangement.mpl` | Does each section do a distinct job? | G5 |
| 6. Production | `07-production.mpl` → `piece.mpl` | Is the mix finished and reproducible? | G6 |
| 7. Evaluation | `08-evaluation.md`, `report.md` | What is good, what is weak, what changes? | G7 |
| 8. Delivery | `09-delivery.md`, `worklog.md` | Can someone rebuild and understand it? | G8 |

For pieces of 32 bars or fewer, merge as follows: brief + design + motif lab + one
implementation file + evaluation. Do not merge the brief into the implementation, and
do not skip the motif-first order.

## Stage 0 — Brief

Write `00-brief.md`. It records intent and constraints, not notes.

Required: purpose and audience, genre and references, required duration/tempo/meter/key
(or explicitly free), instrumentation and register limits, emotional arc, must-keep
material, forbidden material, deliverable (MIDI, WAV, both), listening context, and
non-goals.

**G0:** every field is filled or explicitly marked free; the brief contains at least
three testable constraints. No MPL is written before G0.

A bad constraint is "make it emotional". A testable constraint is "the lead must stay
between C5 and C6; the last section must recall the opening motif; the piece must not
use a four-chord loop for more than four bars".

## Stage 1 — Reference analysis (optional)

If the user supplies references, write `01-reference.md`. Extract *features*, never
note sequences or recognizable hooks:

- form proportions and section durations;
- tempo/meter/key centre and harmonic rhythm;
- melodic interval profile, range, phrase lengths, density;
- rhythm feel: subdivision, accent grouping, syncopation, backbeat;
- texture and instrumentation roles, energy curve;
- production palette: brightness, space, low-end strategy, loudness.

For each feature, write one decision: **borrow**, **change**, or **avoid**. Do not
transcribe a reference melody. If the reference is an audio file you cannot analyse,
say so and use only user-provided facts.

**G1:** at least three abstract features become actionable decisions; no copied melody,
bass line or distinctive rhythm is present in the motif bank.

## Stage 2 — Design specification

Write `02-design.json` (schema in `templates/design.json`) and a short prose rationale
in `03-design.md`. This is the musical design layer: it answers "what do I want to
make" before "how do I write it in MPL".

Required content:

- timing: tempo, meter, key, total bars;
- form: ordered sections with bars, energy 1-5 and a one-sentence job;
- motif: name, length, identity (rhythm + contour + target note), and at least two
  planned transformations;
- harmony: chord plan and harmonic rhythm, or an explicit "static/drone" decision;
- instrumentation: role → asset → register;
- production targets: loudness, space, dynamic contrast;
- constraints and non-goals copied from the brief.

**G2:** `python playbook/tools/mpl_report.py design <file>` passes. The energy curve
has at least two values and reaches 4 or 5; every section has a job; the bars sum to
the total; the motif has two transformations.

## Stage 3 — Motif lab

Write `04-motifs.mpl` with two or three candidate motifs and `04-motifs.md` with the
selection. A motif is 1-2 bars, usually 3-8 events, with a rhythmic identity, a
contour, a target note and deliberate space.

For each candidate, state: what makes it recognizable, what it leaves for later, and
which transformation it invites. Then choose one and write at least two
transformations, each with the invariant and the changed axis:

```text
M        original
M_rev    reverse(M)              contour inverted; rhythm preserved
M_up     transpose(M, 12 st)     register raised; intervals and rhythm preserved
M_half   stretch(M, 2)           augmentation; contour preserved
```

Transformations must be *derived in MPL*, not re-typed by hand. The report should show
the derivation edges.

**G3:** `mplc check` passes; the selected motif is ≤ 2 bars and ≤ 8 events (unless the
design justifies more); two transformations compile and are audible as the same
identity; `04-motifs.md` explains the choice against the design.

If a motif cannot be described in one sentence, it is not a motif yet. If every
candidate needs a chord chart to sound interesting, the problem is the motif, not the
harmony.

## Stage 3b — Lead sheet (required for pieces longer than 32 bars)

The motif lab proves an identity. It does not prove a long line. Before harmony,
arrangement or production, write the actual melody as a **monophonic lead sheet** of at
least 64 bars:

- `05-lead-sheet.mpl`: one track, one `notes span` per phrase, no harmony, no drums;
- `05-lead-sheet.md`: the phrase table, with bars, function, cadence, rest and
  development for every phrase;
- `05-lead-sheet.melody.md`: the output of
  `python playbook\tools\melody_report.py <file> --track <lead>`.

Rules:

- write phrases as `notes span N whole`; do not tile a 2-bar cell with `repeat`;
- at least four distinct phrase shapes and two thematic identities;
- a quarter-note rest at least every 4-8 bars; a half-note rest at least every 12-16;
- a cadence every 8-16 bars;
- no 8-bar block repeated unchanged;
- a 1-2 bar hook recurs 4-8 times with at least 3 variants; exact cell repetition is
  wanted, exact 8-bar repetition is not;
- use at least four phrase-level development operations from
  [`skills/composition.md`](skills/composition.md#4b-long-form-phrases-not-loops).

**G3b:** `mplc check` passes; `melody_report.py` shows no long-line warnings (unique
8-bar blocks, enough rests, enough phrases) and a hook with at least four recurrences
and three variants; the phrase table accounts for all bars; you can sing or tap the
main phrases. If the hook line says "no 2-bar cell recurs 3 times", the melody is
probably unmemorable even if it is through-composed. Revise the melody. Do not add
harmony or arrangement to compensate.

The 64-bar lead is the piece's melodic spine. Later stages may re-orchestrate it, but
they must not replace it with a loop.

## Stage 4 — Composition skeleton

Write `05-composition.mpl`: the full form, one or two pitched instruments (normally
piano plus bass), the harmony timeline and phrase endings. If stage 3b exists, the lead
line is already decided; harmonize it rather than rewriting it. No drums, no pads, no
mix.

Rules:

- put the harmony plan in a `Harmony` value and read chords from it where practical;
- write the bass as roots, not as a second melody;
- keep the lead inside the register declared in the design;
- make phrase endings land on a chord tone or a declared tension;
- leave rests; do not fill every beat.

**G4:** `mplc check` passes; report shows the declared form, a populated harmony
timeline, and at least two derivation edges from the motif. Listen or inspect:
could this stand alone as a piano sketch? If not, fix it before adding parts.

## Stage 5 — Arrangement

Copy `05-composition.mpl` to `06-arrangement.mpl`. Add parts one at a time. For every
addition, write the job it performs and the register/rhythm space it occupies. If a
part has no job, remove it.

Arrangement priorities:

1. define one first focus per section (what the listener follows);
2. give each section a distinct texture or energy state;
3. make the transition a musical event, not just a new clip;
4. keep bass and kick in a planned relationship;
5. reserve the peak for the section that needs it.

Density is a budget, not a goal. Removal is a valid arrangement move.

**G5:** check passes; report shows no empty tracks; the density curve has contrast
(not a flat line); each section's clip coverage is deliberate (a gap is either an
intentional silence or a bug); every section has a first focus written in the
arrangement notes.

## Stage 6 — Production

Copy to `07-production.mpl`, then to `piece.mpl` when stable. Add processors, buses,
sends, sidechains and automation; then build and analyse.

Minimum production pass:

- gain staging: no track clipping; master not clipping;
- one space (reverb/delay) with a purpose, not on everything;
- EQ to remove masking, not to "add air" by default;
- compression only where dynamics need control;
- sidechain only where kick/bass or pad/lead actually collide;
- automation that follows the form (build, drop, breakdown);
- render WAV and MIDI; run `mplc analyze`; run `mplc master` if a loudness target was
  requested.

**G6:** `mplc build` succeeds; audio is finite and not clipped; integrated loudness and
true peak are recorded; every processor has a stated purpose; the piece rebuilds to the
same artifacts from the same source.

Do not claim a mix is good because the numbers are in range. Numbers only reject
obvious failures.

## Stage 7 — Evaluation and refinement

Run the report, listen if possible, and write `08-evaluation.md` using
`templates/evaluation.md`. Separate:

- **L1 facts:** compile, types, section lengths, empty tracks, clipping, export.
- **L2 facts:** key centre, chord-melody agreement, bass roots, voice-leading,
  metre alignment, range, overlaps.
- **L3 judgement:** motif identity, development, phrase logic, form contrast, tension.
- **L4 judgement:** perceptual and stylistic, only with a listener or an explicit
  audio-perception tool.

Then choose **one** highest-value finding and apply one minimal patch. Re-run the gate
and record the result. Do not fix five things at once; you will not know what worked.

**G7:** no open L1 errors; every L2 problem is fixed or explicitly accepted with a
reason; L3 findings reference a bar/section; L4 is either assessed with evidence or
marked `not assessed`; the patch log records before/after observations.

## Stage 8 — Delivery

Write `09-delivery.md`: final paths, build command, analysis numbers, what changed
from the design, known limitations, and the next revision if any. Update `worklog.md`.
Keep the stage files.

**G8:** a clean checkout of the work directory + the recorded command reproduces the
artifacts; the final source passes `check`; the evaluation is truthful about what was
and was not heard.

## Local edit protocol

Use this for every change to an existing piece, including "make the drop bigger".

1. **Baseline.** Record the source hash and the current observations/report. Do not
   edit yet.
2. **Frame.** Write down: the target (what must change), the keep set (identifiers,
   sections, clips, assets, exports that must not change), and the allowed scope (one
   clip, one track, one section, one curve). If the user did not specify, propose a
   frame and state it before editing.
3. **Minimal diff.** Change only the smallest expression that can satisfy the target.
   Prefer editing a `let`, a chord, a rhythm or one clip over rewriting a section.
4. **Verify target.** Check the intended observation changed (pitch, onset, duration,
   chord, level).
5. **Verify frame.** Diff the source; confirm no identifier outside the frame changed.
   Run the frame checker:
   `python playbook\tools\frame_check.py <baseline.mpl> <edited.mpl> --allow <target>`
   (use `--allow-global` only if tempo/meter/key were authorized to change). Re-run the
   report and compare.
6. **Record.** Add one line to the worklog: target, patch, before/after, result.

If a local edit requires changing the frame, stop and ask. Rewriting the whole file is
not a local edit.

## Iteration and failure policy

- Three failed repairs of the same diagnostic: stop, re-read `context/language.md`,
  and simplify the construct. Do not keep guessing.
- Two failed revisions of the same musical issue: revert to the last passing stage and
  change the approach, not the wording.
- No measurable improvement after three iterations: deliver the sketch with an honest
  evaluation and a named next step. Do not inflate the report.
- If the brief and the music disagree, the brief wins unless the user changes it.
- If a stage gate cannot pass because the tool is missing, record the exact command and
  error; do not claim the gate passed.

## Budgets

These are defaults, not laws:

| Item | Default |
| --- | --- |
| Motif candidates | 2-3 |
| Motif length | 1-2 bars, 3-8 events |
| Composition before arrangement | one pitched lead + bass |
| Parts added per arrangement pass | 1 |
| Revisions per stage | 2 |
| Report builds | final + one mid-point |
| Final listening | required for acceptance |

## What "done" does not mean

Done does not mean the piece is good. Done means the process produced a truthful,
reproducible artifact that a critic can evaluate. The evaluation decides whether it is
good; the workflow only prevents self-deception.
