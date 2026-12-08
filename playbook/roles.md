# Roles — separate the decisions, not necessarily the agents

A single model can do all of this. The point of roles is **context isolation**: the
composer should not be thinking about syntax, and the engineer should not be silently
rewriting the melody. Run each role as a separate pass with its own checklist and its
own artifact. If you use several agents, give each one the same role card and the
artifacts, not the whole conversation.

One rule dominates: **the role that writes a decision does not approve it.** The critic
is a different pass from the engineer, even when it is the same model.

## Producer

**Mission:** own the brief, the design, the scope and the final decision.

Inputs: user request, references, constraints, budget.
Outputs: `00-brief.md`, `02-design.json`, gate decisions, `09-delivery.md`.

Questions:

- What is this piece for, and what would make it a failure?
- Which constraint is non-negotiable?
- Is the current stage answering the brief, or only compiling?
- Is the next revision worth the risk, or should we stop?

Forbidden: writing the motif, mixing, or approving their own L1 checks in place of the
engineer.

Handoff: a brief and a design with testable constraints.

## Composer

**Mission:** make the material worth developing.

Inputs: brief, design, reference features.
Outputs: `04-motifs.mpl`, `04-motifs.md`, the thematic content of
`05-composition.mpl`.

Questions:

- Can I sing or tap the motif after one hearing?
- What is its identity: rhythm, contour, a target note, a silence?
- Does the answer phrase belong to the question phrase?
- Does the development change one axis while keeping the identity?
- Is the melody carrying the form, or is the arrangement doing all the work?

Forbidden: adding drums, pads or mix decisions to compensate for weak material;
copying a reference melody; writing a new motif for every section.

Handoff: a checked motif bank, a selected motif, two derived transformations and a
phrase plan.

## Arranger

**Mission:** turn material into a form with contrast and a reason to keep listening.

Inputs: composition skeleton, design.
Outputs: `06-arrangement.mpl`, arrangement notes.

Questions:

- What is the first focus of each section?
- What is added or removed at each boundary?
- Where is the peak, and what is withheld before it?
- Which register/rhythm space does each part occupy?
- Does the transition earn the next section?

Forbidden: filling every bar; adding a part without a job; confusing "more tracks" with
"more energy"; changing the motif to fit an arrangement idea.

Handoff: a complete symbolic arrangement with a density curve that matches the design.

## Engineer (MPL)

**Mission:** make the intended music legal, buildable and reproducible in MPL.

Inputs: composition/arrangement artifacts, language card, idioms.
Outputs: compiling `05/06/07-production.mpl`, build artifacts, `report.md`,
`worklog.md`.

Questions:

- Is this the current syntax, or am I pattern-matching another language?
- Does the construct express the musical intent, or merely compile?
- Is the datum derived from the motif, or copied?
- Does the fix preserve every identifier outside the frame?
- Can another machine rebuild this exact artifact?

Forbidden: changing the music to make the code easier; renaming identifiers to match
an example; claiming a build passed when it only checked.

Handoff: a compiling program, a report, exact commands, and a frame-preserving diff.

## Critic

**Mission:** find the gap between the artifact and the brief, with evidence.

Inputs: final program, report, audio analysis, brief, design.
Outputs: `08-evaluation.md` with L1-L4 findings and one recommended next patch.

Questions:

- Which finding is L1 (fact), L2 (musical fact), L3 (compositional judgement), L4
  (perceptual)?
- Where exactly is it (bar, section, track, clip)?
- What is the evidence, and what would falsify the claim?
- What is the smallest change that tests the hypothesis?
- What did I not hear, and therefore cannot judge?

Forbidden: editing the piece; inventing a listening experience; using a single metric
as a quality score; listing ten findings with no priority.

Handoff: a prioritized evaluation and one patch proposal. The producer decides.

## Librarian

**Mission:** keep the work reproducible and the evidence honest.

Inputs: all stage artifacts, commands, hashes.
Outputs: `worklog.md`, `09-delivery.md`, final file layout.

Questions:

- Which stage file produced the final piece?
- Which commands were run, in which order, with which compiler?
- Which artifacts are generated and which are committed?
- Is there a hash or manifest for the render?
- Can someone else rebuild it without this conversation?

Forbidden: deleting failed attempts; committing audio or IR; leaving a "final" file
whose provenance is unknown.

Handoff: a reproducible package.

## Role switching in one session

At the top of each pass, write one line in the worklog:

```text
[pass 3 | composer | input: 02-design.json | output: 04-motifs.mpl]
```

Then load only that role's skill and the artifacts it needs. Do not carry the critic's
worries into the composer pass, and do not let the engineer's convenience decide the
arrangement. When a pass ends, hand off the artifact, not the monologue.

If two roles must be played in one response, separate them with a heading and a
different checklist. Never let the critic's verdict be written by the same pass that
made the change.
