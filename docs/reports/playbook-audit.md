# Playbook Audit — agent-facing materials for MPL composition

Date: 2026-12-06
Status: pre-release audit for the `playbook/` v0.1 addition
Scope: the materials an AI agent or a human uses to *create* music in MPL, not the
language, compiler or runtime.

## 1. Question

The repository already contains a language, a compiler, a runtime, observation and
verification layers, and a benchmark for short tasks. Why does a model still produce
weak pieces when asked to compose in MPL?

The audit separates four possible causes:

1. language knowledge is missing or wrong;
2. musical knowledge is missing;
3. the creation process is missing;
4. the feedback loop is missing.

## 2. Evidence reviewed

| Source | What it shows |
| --- | --- |
| `lcp/v1.1/` and `docs/mpl-lcp-spec.md` | a compact language context exists; Core is 9,363 bytes (~2,341 estimated tokens) |
| `docs/reports/learnability-001.md` | LCP v1.1: L0 0/6, L1 2/6, L2 5/6, L3 5/6 first-pass; one frame failure persists even with diagnostics |
| `docs/reports/smoke-failure-audit.md` | failures are pseudo-syntax, missing context, and example-name contamination; not missing language features |
| `bench/results/` | tasks are atom-level (1-16 bars, explicit targets); no full-piece composition task |
| `examples/` | 20 runnable programs, many 20-50 KB; small, purpose-labelled idioms are rare |
| `mpl_lab observe` | 16 symbolic observations per program (events, onsets, pitch, intervals, range, rhythm, harmony, track events) |
| `docs/reports/strategic-architecture-correction.md` | model-specific work is deliberately outside the core; the playbook must remain optional and model-agnostic |
| independent 16-bar trial (`out/_agent-baseline/`, gitignored) | 5 source revisions, 6 checks, one real compiler error, no listening; the agent used the new design/report gates once they existed |

## 3. Findings

### F1. The language layer is good enough for short tasks, but the context is stale

LCP v1.1 raises one-shot success from 0/6 to 5/6 on the 6-task development set. That is
real progress. But LCP v1.1 is frozen at language 0.3.0 and compiler 0.4.0. It states
that list indexing is unsupported, which is false in language 0.4.0, and it does not
describe `tie` or comprehensions. An agent that treats it as current will avoid legal
constructs and may distrust the compiler.

A current language card is therefore not optional; it is a correctness requirement.

### F2. The benchmark measures a different activity from composition

The benchmark asks for a short program with an explicit target. It measures syntax,
types, target and frame. A piece requires form, motif development, arrangement,
production and taste. Passing 5/6 atom tasks says almost nothing about whether an agent
can make a 2-minute piece worth hearing.

There was no creation-level task, rubric or artifact in the repository.

### F3. The examples teach surface patterns, not decisions

`examples/` contains complete pieces and a few focused programs. A model can copy their
shape, but the examples rarely explain *why* a construct is used, what it costs, or what
the anti-pattern is. The result is pattern-matching on 40 KB files: a `cycle` here, a
`repeat` there, a full arrangement in one pass.

Small, verified idioms with intent were missing.

### F4. The tools can observe, but the creation loop does not use them

`mpl_lab observe` already reports event count, onsets, pitch and interval sequences,
normalized rhythm, harmonic timeline, fragment ranges and per-track events. It is fast
(under a second for a 10,212-event piece). It was built for verification, not for a
composer. There was no command that turned those observations into a compact digest a
model could act on, and no workflow stage that required it.

The agent's only feedback was "does it compile?".

### F5. Local edits fail on scope, not just syntax

The learnability results show a persistent frame failure: the model changes
`track Piano` to `track Keys`, or renames clips, because an example used those names.
Diagnostics do not fix this. The fix is procedural: state the keep-set before editing,
make one minimal diff, and verify the frame after. That protocol did not exist in the
repository.

### F6. Documentation and compiler disagree in places

The independent trial hit `harmonize(Motif, [2], velocity)` and got `type-arity`:
`docs/operator-spec.md` documented a third optional velocity argument, but the compiler
accepts two. `docs/type-system.md` and `docs/language-spec.md` already said two. The
mismatch is fixed in this audit.

A second misconception is easy to fall into: `cycle(rhythm, pitches, velocity)` is
monophonic. A one-hit rhythm produces one note, not a chord. The first draft of the
playbook's harmony example made exactly this mistake; the pad was a single line. It is
now built with `parallel`/`parallelAll`, one cycle per voice, and the pitfall is
documented.

### F7. An independent trial confirms the gap and the value of the gates

A fresh agent was given the same 16-bar brief. It took five source revisions and six
checks, hit one real compiler error (`harmonize` arity), and produced a 365-note,
16-bar piece with a declared harmony timeline and eight tracks. It used the new design
and report tools once they existed. It did not hear the result; its balance claims are
stem RMS and spectral analysis. Its own notes call the mix dynamic (-17.5 LUFS) and
unmastered.

This is not a clean control: the playbook appeared while the agent was working, so the
trial is contaminated. It is still evidence that (a) the task is hard without a
process, (b) a design/report gate is usable by an agent, and (c) "compiles" is far from
"finished".

### F8. The first playbook demo found a real process failure

The worked 16-bar demo (`playbook/works/demo-artcore/`) passed check on the first
build, but the report exposed two issues:

- the lead reached E6 while the brief said C#6; the producer revised the design and
  recorded the change;
- the B section had a flat density curve at maximum; a patch split the drums into
  half-time bars 9-10 and full bars 11-14, moving the density peak to bar 11.

The demo ended at 261 events, 8 tracks, -14.20 LUFS, -1.18 dBTP, mastering
`strictly-satisfied`, with one open L2 finding and two open L3 findings. L4 is
`not assessed`.

### F9. The first full-length attempt failed on melody, not syntax

A 3:30 PUPA-inspired attempt (`playbook/works/pupa-rework/`, kept as a failure sample)
compiled, rendered and mastered, but the user rejected it for the right reason: the
melody was 8-bar blocks repeated from start to finish.

Measured on its PianoLead:

- 881 notes over 176 bars;
- 85 two-bar cells, **6 distinct fingerprints**; the most common cell appeared 46 times;
- 22 eight-bar blocks, **11 distinct fingerprints**; one block appeared 4 times;
- only **one** rest longer than a quarter note in 172 bars;
- five piano tracks, but all read the same 8-bar harmony; the "counterline" was 32
  long notes over the whole piece.

This was not a compiler or rendering failure. It was a failure of the playbook's
unit of composition and of its feedback:

1. The playbook's phrase unit stopped at 8 bars. The piece needed 16-32 bar phrase
   groups, a contrasting theme and a development section.
2. The report rewarded derivation count, density and recurrence; it had no
   self-similarity, rest or phrase-boundary test.
3. The workflow allowed `repeat(Phrase, 4)` to fill a 32-bar drop. No gate rejected it.
4. The instrumentation plan had five pianos but no independent roles; timbre became
   layering of the same loop.

The response is a new stage 3b (64+ bar monophonic lead sheet), a long-form section in
the composition skill, a loop/rest/phrase checker (`melody_report.py`), and long-line
checks in the critique. The first 64-bar lead written under the new stage has 8 distinct
8-bar blocks out of 8, 16/16 distinct 4-bar blocks, 30/32 distinct 2-bar cells, 17
rests of at least a quarter note, and a C#4-G#6 registral arc.

Then the user rejected that lead too: it was unmemorable. The report explained why: no
2-bar cell recurred three times. The first gate had optimized **uniqueness**, not
**memorability**. A hookless through-composed line can pass every anti-loop metric.

The correction is a 16-bar hook study with one 2-bar cell, four exact statements, three
variants and no transposition. The hook line in the report is now a first-class signal:
a lead without a recurring cell is flagged. The lesson is recorded in the composition
skill: repetition at the cell level is necessary; the failure is repeating whole 8-bar
blocks, not repeating a hook.

## 4. What was built

| Artifact | Purpose |
| --- | --- |
| `AGENTS.md` | repository-level routing and hard rules; music tasks must use the playbook |
| `playbook/README.md` | the method, map and principles |
| `playbook/workflow.md` | stages 0-8 plus 3b, gates, local-edit protocol, failure policy |
| `playbook/roles.md` | producer, composer, arranger, engineer, critic, librarian |
| `playbook/context/language.md` | current language 0.4.0 card; LCP corrections |
| `playbook/context/idioms.md` | 15 verified patterns with intent and anti-patterns |
| `playbook/context/pitfalls.md` | language and process failure catalogue |
| `playbook/skills/` | composition, arrangement, production, critique |
| `playbook/genres/artcore.md` | a concrete genre profile and blueprints |
| `playbook/templates/` | brief, design, evaluation, worklog |
| `playbook/tools/mpl_report.py` | compile + observe + build digest + design gate |
| `playbook/tools/melody_report.py` | long-line repetition, rests, phrases and range |
| `playbook/tools/check_playbook.py` | regression check for examples, works and designs |
| `playbook/examples/` | three small verified studies |
| `playbook/works/demo-artcore/` | a worked 16-bar example of the whole loop |
| `playbook/works/pupa-rework/` | a failed 3:30 sample, then a 64-bar long-form lead sheet |

## 5. What is not proven

- There is no controlled ablation. The claim "the playbook improves creative quality"
  is a hypothesis. The next experiment must compare direct generation, language context,
  workflow, and workflow + critic loop on the same tasks and model.
- L4 is unheard in every automated pass. No claim about beauty, mix or memorability is
  made.
- The report's signals are heuristics. A wide range can be intentional; a single
  duration can be a style; a density peak can be a mistake or the point.
- The playbook costs tokens and time. A 16-bar demo is cheap; a 3-minute piece with
  five stages is not. The workflow must be allowed to scale down for sketches.

## 6. Recommended next experiments

| Arm | Condition | What it tests |
| --- | --- | --- |
| A | direct generation, no MPL context | baseline |
| B | A + current language card | language knowledge |
| C | B + playbook workflow and idioms | process |
| D | C + report/critic loop | feedback |
| E | D + role-separated passes | context isolation |

Task: 8-16 bars, same brief, same model, n=6 per arm. Measures: first-check pass,
check count, frame preservation on a follow-up edit, artifact completeness, L2/L3
rubric score by two blind reviewers, token/time cost. Hold out one genre and one
metric task.

Before that, fix the remaining doc/compiler mismatches found by this audit and add a
creation-level task to `bench/` so the playbook has a regression target.

## 7. Risks

- **Process theatre.** A stage can be filled with prose that does not change the music.
  The gates must stay evidence-based and short.
- **Metric gaming.** The report makes density and derivation visible; a model may
  optimise them. The critique skill forbids this, but the tool should keep saying
  "signal, not score".
- **False confidence.** A mastered -14 LUFS file and a green report can still be a bad
  piece. L4 remains human.
- **Docs drift.** The LCP and the operator spec already drifted from the compiler. The
  playbook must be checked by `check_playbook.py` and reviewed when the language
  version changes.
- **Core contamination.** The playbook is documentation and tools. It must not add
  model-specific syntax or link into `mpl_core`.

## 8. Decision

Adopt `playbook/` as the required route for music-creation tasks, keep it optional for
language/compiler work, and treat the current version as a v0.1 hypothesis. The next
step is a small controlled pilot, not a larger framework.
