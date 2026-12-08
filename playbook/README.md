# MPL Playbook — a working method for music made with MPL

This directory is a **model-agnostic operating method** for composing, arranging and
producing music in MPL. It is for a human working with an AI agent, for an autonomous
agent, or for a human working alone.

It is not the MPL Studio editor (`web/`), not a new language feature, and not part of
the compiler. Nothing here changes MPL semantics.

## Why it exists

The project already solved the *language-learning* problem for short tasks: with the
LCP context, a model's one-shot pass rate on the 6-task development set rose from
0/6 to 5/6 (`docs/reports/learnability-001.md`). At L2/L3 the remaining failure was a
scope violation, not syntax; at composition scale, the larger absence is any process
that turns a brief into a piece.

A full piece is not a large one-shot program. It is a sequence of decisions: what the
motif is, how it develops, what each section does, which parts carry the energy, what
must be preserved when something is fixed. Current materials give an agent syntax and
a few giant examples, but no answer to those questions, no way to hear its own output,
and no gate between "compiles" and "finished".

The playbook supplies the missing organisation:

| Layer | Question | Where |
| --- | --- | --- |
| Language | How do I write valid MPL today? | `context/language.md`, `context/idioms.md` |
| Musical intelligence | What should this piece do? | `skills/composition.md`, `skills/arrangement.md`, `genres/` |
| Production | How do I make it sound finished, and how do I know? | `skills/production.md`, `skills/critique.md`, `tools/mpl_report.py` |
| Organisation | Who decides what, in what order, and when may we move on? | `workflow.md`, `roles.md`, `templates/` |

## What a session looks like

1. **Brief.** Copy `works/_template/` to `works/<slug>/`; fill `00-brief.md`.
2. **Design.** Write `02-design.json`; run
   `python playbook/tools/mpl_report.py design playbook/works/<slug>/02-design.json`.
3. **Motif lab.** Write two or three candidate motifs in `04-motifs.mpl`; check, render
   or observe, choose one, and write the two required transformations.
4. **Lead sheet (required over 32 bars).** Write the actual melody as a monophonic
   `05-lead-sheet.mpl`, one `notes span` per phrase, plus a phrase table and a
   `melody_report.py` check. Do not harmonize or arrange a tiled loop.
5. **Composition.** Build a piano-only skeleton in `05-composition.mpl` over the
   harmony plan, using the lead sheet as the melodic spine. Do not add drums or a full
   mix yet.
6. **Arrangement.** Copy to `06-arrangement.mpl`; add roles, texture and an energy
   curve. Remove material as often as you add it.
7. **Production.** Copy to `07-production.mpl`; add the mix graph, automation and
   master. Build MIDI/WAV into `out/<slug>/`; analyse or master it.
8. **Evaluation.** Write `08-evaluation.md` with L1/L2 facts and L3/L4 judgement.
   Mark anything you did not hear as `not assessed`.
9. **Delivery.** Copy the final source to `piece.mpl`, record commands in
   `worklog.md`, and keep the stage files for rollback.

The full stage contract, gates and failure policy are in [`workflow.md`](workflow.md).

## Map

```text
playbook/
  README.md                 this file
  workflow.md               stages, gates, iteration, local-edit protocol
  roles.md                  producer / composer / arranger / engineer / critic / librarian
  context/
    language.md             current language 0.4.0 card; corrections to frozen LCP
    idioms.md               verified MPL patterns with intent and anti-patterns
    pitfalls.md             language and process failures seen in real runs
  skills/
    composition.md          motif, phrase, development, harmony, counterpoint
    arrangement.md          section jobs, energy, density, instrumentation, transitions
    production.md           mix graph, space, dynamics, mastering, analysis
    critique.md             four-level evaluation and the revision protocol
  genres/
    artcore.md              a concrete genre profile and two blueprints
  templates/
    brief.md                creative brief
    design.json             machine-checkable design specification
    phrase-table.md         long-form phrase functions, cadences, development
    evaluation.md           evaluation report
    worklog.md              commands, decisions, rollbacks
  examples/
    01-motif.mpl            motif, derivations and two phrases
    02-harmony.mpl          shared harmony timeline + piano/pad/bass
    03-rhythm.mpl           independent rhythm layers and drums
  tools/
    mpl_report.py           compile + observe + symbolic digest + design gate
    melody_report.py        long-line repetition, rests, phrases and range
    frame_check.py          verify that a local edit kept its identifiers
  works/
    _template/              copy this for a new piece
    demo-artcore/           a worked 16-bar example of the whole loop
```

## Design principles

1. **Artifacts, not vibes.** Every stage leaves a small file another person can check.
   "It sounds good" is not a stage output.
2. **Small steps, protected assets.** Generate a motif, not a movement. Copy the last
   passing stage forward; never let a local fix silently rewrite the whole piece.
3. **The compiler is necessary, not sufficient.** L1 correctness is a gate, not a
   definition of quality. L2-L4 are judged separately and with evidence.
4. **Facts before taste.** A report can say the lead spans 22 semitones; it cannot say
   that is too wide. The critic must give a musical reason.
5. **Subtraction is a tool.** Many weak arrangements improve by removing an element,
   not adding one. Each section should have one job and one first focus.
6. **No metric gaming.** Density, event count, harmonic complexity and token counts
   are diagnostics. Do not optimise them as objectives.
7. **Human listening is the final authority.** If nobody heard the result, the piece
   is not accepted; it is a symbolic draft.

## Relation to the rest of the repository

- `lcp/` and `bench/` are frozen experiment material. They are not the current
  language reference; the playbook is. See `context/language.md` for the exact
  differences.
- `docs/fery-an-artcore/` is a deep genre study. `genres/artcore.md` distils the
  parts that change MPL decisions and points to it; it does not replace it.
- `docs/observation-registry-spec.md`, `docs/semantic-delta-spec.md` and
  `docs/frame-contract-spec.md` define the verification primitives the workflow uses.
- `projects/` contains full-length works written before this playbook. They are useful
  as *idiom evidence*, not as templates to copy.

## Status and evaluation

This is a v0.1 method, written after auditing the repository's agent-facing assets,
the LCP learnability results and a fresh composition attempt. It has not yet been
validated by a controlled ablation. The audit and the proposed experiment are in
[`docs/reports/playbook-audit.md`](../docs/reports/playbook-audit.md): direct
generation, language context, playbook workflow, and workflow + critic loop, measured
on compile pass, frame preservation, revision count, structural quality and human blind
preference. Until then, treat the method as a well-grounded hypothesis, not a proven
intervention.
