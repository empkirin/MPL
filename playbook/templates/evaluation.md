# Evaluation — <piece> (v<n>)

Evaluator: <name / role>
Date: <YYYY-MM-DD>
Artifact: `<path to .mpl>` and `<path to .wav>`
Report: `<path to report.md>`
Listening: `<human, blind, audio tool, or not assessed>`

## 0. Verdict

- Brief fit: `meets` / `partly` / `does not meet` / `not assessed`
- Ready to deliver: `yes` / `no, needs one more pass` / `yes, as a sketch`
- Next action: `<one sentence>`

## 1. L1 — Technical facts

| Check | Result | Evidence |
| --- | --- | --- |
| `mplc check` | pass / fail | `<errors>` |
| build (MIDI/WAV) | pass / fail | `<paths>` |
| section/clip lengths | pass / warn | `<report>` |
| empty tracks | none / `<tracks>` | `<report>` |
| audio finite | yes / no | `<analysis>` |
| clipping | no / yes | `<true peak>` |
| loudness | `<value>` LUFS | `<analysis/mastering trace>` |
| reproducibility | hash/manifest | `<value>` |

If any L1 item failed, stop here and fix it.

## 2. L2 — Musical facts

| Check | Result | Evidence / location |
| --- | --- | --- |
| key centre | pass / issue | |
| bass root vs chord | pass / issue | |
| strong-beat melody vs chord | pass / issue | |
| harmony timeline coverage | pass / issue | |
| voice leading / crossings | pass / issue | |
| metre/grouping | pass / issue | |
| lead range / playability | pass / issue | |
| unintended overlaps | pass / issue | |
| ties and sustain | pass / issue | |

## 3. L3 — Compositional judgement

| Dimension | Verdict | Evidence (bar/section) |
| --- | --- | --- |
| motif identity | meets / needs work | |
| development | meets / needs work | |
| phrase logic | meets / needs work | |
| form contrast | meets / needs work | |
| energy curve | meets / needs work | |
| transitions | meets / needs work | |
| ending | meets / needs work | |

Use `meets`, `needs work`, or `not assessed`. Do not average these into a score.

## 4. L4 — Perceptual judgement

Only fill this in if the piece was heard (or assessed by an explicit audio-perception
tool). Otherwise write `not assessed` for the section.

| Dimension | Verdict | Evidence |
| --- | --- | --- |
| emotional arc | | |
| memorability | | |
| style consistency | | |
| mix balance | | |
| fatigue | | |
| ending | | |
| blind preference vs previous | | |

## 5. Findings

Order by severity. Each finding has a location, evidence, and a testable proposal.

| # | Level | Where | Finding | Evidence | Proposed test | Status |
| ---: | --- | --- | --- | --- | --- | --- |
| 1 | L2 | | | | | open |
| 2 | L3 | | | | | open |
| 3 | L4 | | | | | not assessed |

## 6. Patch log

| # | Baseline | Target | Frame (keep) | Patch | Target verified | Frame verified | Keep/revert |
| ---: | --- | --- | --- | --- | --- | --- | --- |
| 1 | | | | | | | |

## 7. What was not assessed

- `<e.g. the mix was not heard; only the analysis was read>`
- `<e.g. no reference audio was available; reference features are from user notes>`

## 8. Next revision

Only if needed. One paragraph, one target, one risk.
