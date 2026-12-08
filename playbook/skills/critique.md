# Critique — four levels of evidence, one change at a time

A critique is not a list of opinions. It is a set of claims with evidence, ordered by
what to fix next. The critic does not edit the piece; the critic proposes one patch and
the producer decides.

## 1. The four levels

| Level | Question | Evidence | Who can decide |
| --- | --- | --- | --- |
| L1 Technical | Does it compile, build and render correctly? | `mplc check --json`, build logs, analysis | anyone |
| L2 Musical validity | Is the notation musically coherent? | report, source, harmony timeline, voice-leading status | a musician or a model with explicit musical rules |
| L3 Compositional quality | Does the material and form work? | motif comparison, derivation graph, density curve, source | a musician |
| L4 Perceptual quality | Does it sound good, and does it meet the brief? | listening, blind comparison, audio-perception tool | a listener |

Do not promote an L3 opinion to L4 fact. Do not use an L4 impression to excuse an L1
failure.

## 2. Run the report first

```powershell
python playbook\tools\mpl_report.py report playbook\works\<slug>\piece.mpl --build
python playbook\tools\melody_report.py playbook\works\<slug>\05-lead-sheet.mpl --track PianoLead
```

Read the score report in this order:

1. **compile** — errors stop everything; warnings need a decision;
2. **form** — do the section bars and note counts match the design?
3. **tracks** — empty tracks, silent roles, extreme ranges;
4. **melodic signals** — steps/leaps/repeats are descriptive, not a score;
5. **material reuse** — do clips share source labels, or is each one a new literal?
6. **derivation** — is the motif developed by operations or re-typed?
7. **energy** — does the density curve match the intended shape?
8. **harmony** — is there a timeline, and does it cover the form?
9. **audio** — clipping, true peak, loudness, crest;
10. **signals and questions** — treat each as a hypothesis, not a verdict.

The report is intentionally incomplete. It cannot hear the piece, judge a melody, or
know whether a gap is a rest or a mistake.

## 3. L1 checklist (facts)

- [ ] `mplc check` has zero errors.
- [ ] The build succeeds and writes the requested MIDI/WAV.
- [ ] Every track has events, or is intentionally silent.
- [ ] Every section's clips fit its duration; no unintended overflow.
- [ ] Audio is finite and not clipped.
- [ ] True peak and integrated loudness are recorded.
- [ ] The same source rebuilds to the same artifacts (hash or manifest).
- [ ] No identifier in the keep-set changed during the last patch.

If any L1 item fails, stop. There is no point evaluating the music of a broken render.

## 4. L2 checklist (musical facts)

- [ ] The key centre is audible and matches the design (or the change is declared).
- [ ] The bass root agrees with the chord at each change.
- [ ] Strong-beat melody notes are chord tones or declared tensions.
- [ ] The harmony timeline covers every bar that needs a chord.
- [ ] Voice-leading status is acceptable for the style; no unintended crossings.
- [ ] The metre/grouping is consistent with the accents; no accidental 4/4 phrasing in
      7/8.
- [ ] The lead range is playable and within the declared register.
- [ ] No unintended overlap between lead and counter, or bass and kick.
- [ ] Ties are used where a re-attack would break the phrase.
- [ ] No part is silent in a section where the design requires it.

L2 is not fully automated today. The report gives ranges, harmony, density and
derivation; chord-melody agreement and voice-leading judgement still require reading
the source or adding a contract.

## 5. L3 checklist (compositional judgement)

For each item, cite a bar/section and a reason:

- [ ] There is a hummable 1-2 bar hook: the hook line in `melody_report.py` shows it
      recurred at least 4 times, with at least 3 variants.
- [ ] The motif is recognizable after one hearing.
- [ ] The motif returns at least once with a changed axis and a preserved identity.
- [ ] The lead is a **line**, not a tiled cell: `melody_report.py` shows distinct 8-bar
      blocks, no long repeat run, and several real rests.
- [ ] The phrase table accounts for all bars and has at least four phrase functions.
- [ ] There are at least two thematic identities; the contrast theme is not the first
      theme transposed.
- [ ] Development introduces new phrase material (extension, fragmentation, compression,
      recontextualization), not only transposition/octave.
- [ ] The answer phrase answers the question phrase (rhythm/contour relation, cadence).
- [ ] The lead breathes: a quarter rest every 4-8 bars, a half rest every 12-16, a
      cadence every 8-16.
- [ ] Each section has a distinct job and first focus.
- [ ] Every added timbre has its own phrase/rest, not just a doubling of the harmony.
- [ ] The energy curve has a peak and a contrast, not a flat line.
- [ ] The densest section is the intended climax.
- [ ] At least one section changes by removal rather than addition.
- [ ] The transition into the peak is prepared.
- [ ] The ending recalls or resolves the opening.
- [ ] There is no bar whose only justification is "it fills the grid".

Use the report's source labels and derivation edges as evidence of development, but do
not confuse derivation with quality: a sequence of the same motif four times can still
be dull.

## 6. L4 checklist (perceptual)

Only complete this if you heard the piece or used an explicit audio-perception tool.
Otherwise write `not assessed` and stop.

- [ ] The emotional arc matches the brief.
- [ ] The motif is memorable after the piece ends.
- [ ] The style reads as intended (genre, references, production palette).
- [ ] The mix is balanced across sections; the lead is intelligible at the peak.
- [ ] The low end is controlled; no boom, no masking.
- [ ] The piece does not fatigue the ear (harshness, constant density, over-loudness).
- [ ] The ending feels earned.
- [ ] A blind listener would choose this over the previous version for the stated brief.

Do not fill L4 from the report. Numbers do not hear.

## 7. Writing the evaluation

Use `templates/evaluation.md`. For every finding:

```text
Level: L2
Where: bar 9, Lead, "Theme A"
Observation: the lead's B4 over C#7b9 is a non-chord tone on beat 1 and is not prepared.
Evidence: report harmony says C#7b9 at bar 9; source has B4 at 8+0; no tie or suspension.
Why it matters: the downbeat sounds like a wrong note rather than a tension.
Proposed patch: change B4 to C#5, or tie the previous B4 as a suspension and resolve it.
Risk: changes the motif's contour; check the answer phrase.
```

A finding without a location is an opinion. A finding without a proposed test is not
actionable.

## 8. Prioritise, then change one thing

Order findings by:

1. L1 failures;
2. L2 errors that make the piece musically wrong;
3. L3 issues that affect the form or identity;
4. L4 issues that affect the experience;
5. polish.

Then apply **one** patch. Re-run the report and, if possible, listen. Keep or revert.
Record the result. Do not batch five changes and attribute the improvement to the one
you liked.

### Patch protocol

```text
Baseline: hash + report numbers
Target: one observation (pitch, onset, chord, level, density)
Frame: identifiers/sections/clips that must not change
Patch: the smallest diff
Verify target: the observation changed as intended
Verify frame: no unintended identifier changed
Listen/assess: what is different, and is it better?
Record: keep or revert, and why
```

If the patch changes the frame, stop and ask. If the target observation does not
change, the patch failed even if the code compiles.

## 9. Anti-gaming rules

The report makes some things easy to measure. Do not optimise them directly:

- do not add notes to raise density;
- do not add chord symbols to make the harmony section non-empty;
- do not add tracks to make the arrangement look full;
- do not use random variation to make the derivation graph look complex;
- do not lower the loudness target to make the master pass;
- do not remove a section to make the form sum;
- do not call a metric "better" without a musical reason.

Prefer subtraction. A piece with fewer, better-chosen events usually reads as more
intentional.

## 10. Blind comparison

When two versions exist, compare them without knowing which is which:

1. match loudness before listening;
2. listen to the same 20-30 second excerpt;
3. write one sentence per version: what is the first focus, what changes, what is
   missing;
4. choose for the brief, not for "more impressive";
5. reveal the versions and record the result.

If no listening is possible, say so. A structural comparison is still useful, but it is
not a perceptual verdict.

## 11. When to stop

Stop and deliver when:

- no L1 errors remain;
- every L2 issue is fixed or explicitly accepted;
- the L3 findings are recorded with evidence and the remaining ones are deliberate;
- L4 is either assessed or marked `not assessed`;
- the next change would require a new brief, not a patch.

Stopping is a decision, not a failure. An honest sketch is better than a pretended
masterpiece.
