# Evaluation — Demo: Chrysalis (v1)

Evaluator: lead (composer/engineer pass, then critic pass)
Date: 2026-12-06
Artifact: `playbook/works/demo-artcore/piece.mpl`
Report: `playbook/works/demo-artcore/report.md`
Listening: **not assessed** — no human or audio-perception listener in this pass.

## 0. Verdict

- Brief fit: `partly` (form, motif and energy are present; L4 is unheard)
- Ready to deliver: `no, needs a listening pass` / `yes, as a symbolic sketch`
- Next action: listen to bars 9-16; if the peak reads, fix the bar-6 #11 and test a
  rhythm-preserving answer for A.

## 1. L1 — Technical facts

| Check | Result | Evidence |
| --- | --- | --- |
| `mplc check` | pass, 0 errors / 0 warnings | `build\Release\mplc.exe check ... --json` |
| build (MIDI/WAV) | pass | `out\demo-artcore\chrysalis.mid`, `chrysalis.wav`; master writes `piece.raw.wav` / `piece.mastered.wav` |
| section/clip lengths | pass | 2+6+6+2 bars; report form table |
| empty tracks | none | 8 tracks, all with events |
| audio finite | yes | `clipped: false`, `nonFinite: false` |
| clipping | no | raw true peak -5.4 dBTP; mastered -1.18 dBTP |
| loudness | -14.20 LUFS | mastering trace, `strictly-satisfied` |
| reproducibility | build + master commands recorded | `worklog.md` |

## 2. L2 — Musical facts

| Check | Result | Evidence / location |
| --- | --- | --- |
| key centre | pass | F# minor; H opens and closes on F#m9 |
| bass root vs chord | pass | `bassBarAt` reads H for every bar |
| strong-beat melody vs chord | **issue** | bar 6 beat 1: G#5 over Dmaj9 (#11), see finding 1 |
| harmony timeline coverage | pass | 8 chords over 16 bars, no gap |
| voice leading / crossings | not verified | `voicing` used; `voicingStatus` not recorded |
| metre/grouping | pass | 4/4 throughout; 3+3+2 is an internal accent, not a meter change |
| lead range / playability | pass after design revision | F#4-E6 (22 semitones); design updated |
| unintended overlaps | not assessed | pad and piano share the middle register; high-pass only |
| ties and sustain | pass | no boundary re-attack needed in this sketch |

## 3. L3 — Compositional judgement

| Dimension | Verdict | Evidence (bar/section) |
| --- | --- | --- |
| motif identity | meets | bars 3-4; 3+3+2 head, F#-A leap, G# neighbour, descent |
| development | meets | `M_rev` (bars 5-6), `M_lift` +5 (9-10), `M_high` +7 (11-12), dominant cadence (13-14) |
| phrase logic | needs work | `M_rev` is a retrograde mirror, not a rhythmic answer; see finding 2 |
| form contrast | meets | density 7.5 / 16.3 / 21.5 / 9.5; half-time A, full B |
| energy curve | meets | 18/18 at bars 9-10, 24/23 at 11-14, peak bar 11 |
| transitions | meets | impact at 9, full drums at 11, drop to piano/pad/bass at 15 |
| ending | meets structurally | M returns at 15-16; final F#4; L4 not assessed |

## 4. L4 — Perceptual judgement

`not assessed`. No listening was possible in this pass. The analysis numbers and the
symbolic report cannot establish memorability, mix balance, style or emotional arc.

## 5. Findings

| # | Level | Where | Finding | Evidence | Proposed test | Status |
| ---: | --- | --- | --- | --- | --- | --- |
| 1 | L2 | bar 6, beat 1, Piano | G#5 over Dmaj9 is an unprepared #11 on a strong beat | report harmony says Dmaj9 at 4-6; `M_rev` puts G#5 at relative 1 | change to A5 or F#5, or tie it as a suspension and resolve; compare | open |
| 2 | L3 | bars 5-6 | `M_rev` is a retrograde mirror, not a response; it may read as a different idea | `PianoA = sequence(M, M_rev, CadenceA)`; no rhythmic answer | write an answer that keeps M's rhythm and changes the ending; blind-compare | open |
| 3 | L3 | bars 9-14, Cello | the counterline is five static notes; it supports but does not converse | track range G#3-B3, five events | add contrary motion against the bass in 13-14; test | open |
| 4 | L4 | whole piece | no listening | — | human listen, loudness-matched A/B | not assessed |

## 6. Patch log

| # | Baseline | Target | Frame (keep) | Patch | Target verified | Frame verified | Keep/revert |
| ---: | --- | --- | --- | --- | --- | --- | --- |
| 1 | B drums full from bar 9; density 24/24/23/23/23/23 | lower bars 9-10, keep 11-14 full | motif, harmony, piano, bass, pad unchanged | half-time drums 9-10; full drums at 11; second impact at 11 | density 18/18 -> 24/23; peak bar 11 | diff limited to drum clips + impact | keep |

The lead-ceiling change (C#6 -> E6) is a **design revision**, not a code patch. It is
recorded in `worklog.md`; without it, the report would show a constraint violation.

## 7. What was not assessed

- The mix, space and balance were not heard.
- The motif's memorability and the emotional arc were not judged.
- The cello/pad masking was not measured; only the pad high-pass exists.
- No reference audio was analysed; the brief's reference notes are feature-level.

## 8. Next revision

Listen to the mastered WAV, focusing on bars 9-16. If the lift reads, fix finding 1
(bar 6 #11) as a single patch and re-run the report. If the lift does not read, do not
polish the mix; change the B-section texture (remove the pad or the hats for two bars)
and re-evaluate the form.
