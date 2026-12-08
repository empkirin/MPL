# Arrangement — making sections do different jobs

Arrangement is not "adding tracks". It is deciding what the listener follows in each
section, what changes at each boundary, and what is withheld.

## 1. One job, one first focus

Every section gets exactly one job and one first focus.

| Job | First focus | Typical material |
| --- | --- | --- |
| establish | a single texture or motif fragment | pad, piano, one pulse |
| state | the motif | lead + light bass |
| develop | a transformed motif | counterline, sequence, register change |
| pressure | rhythm and low end | drums, bass, ostinato |
| release | space and a new colour | pad, bell, voice, reduced drums |
| climax | the motif at maximum register/density | full band, octave lead, cymbal |
| close | the motif thinned out | piano, tail, tonic |

If two sections have the same first focus and the same density, they are one section
with a seam. Either merge them or change one.

## 2. Energy is a vector, not a volume

Energy has several independent axes. Change at least two at a boundary, and do not
change all of them at every boundary.

| Axis | Low | High |
| --- | --- | --- |
| register | narrow, low | wide, high |
| density | few events, rests | many events, continuous |
| timbre | soft, dark, acoustic | bright, distorted, synthetic |
| low end | absent, sparse | sustained, driving |
| harmony | static, consonant | moving, chromatic, tense |
| space | dry, close | wide, reverberant |
| rhythm | half-time, sparse | double-time, syncopated |
| foreground | one voice | dialogue, multiple leads |

A drop that only raises velocity is a volume change. A drop that raises register,
adds a lead and changes the drum feel is an arrangement.

## 3. Form templates

### 16-bar sketch

| Section | Bars | Job | Energy |
| --- | ---: | --- | ---: |
| Intro | 2 | establish | 1 |
| A | 6 | state + answer | 2-3 |
| B | 6 | develop + pressure | 4 |
| Outro | 2 | close | 2 |

### 2-minute artcore (about 60 bars at 190 BPM)

| Section | Bars | Job | Energy |
| --- | ---: | --- | ---: |
| Intro | 4 | establish pulse and motif fragment | 1 |
| A | 8 | state the motif, half-time drums | 2 |
| A' | 8 | answer, full drums, bass | 3 |
| Pre | 4 | build, remove the kick, add riser | 4 |
| Drop | 8 | motif in octaves, full band | 5 |
| Break | 4 | remove drums, pad + piano | 2 |
| Build | 4 | rhythmic compression, snare roll | 4 |
| Drop 2 | 8 | motif varied, new counterline | 5 |
| Outro | 4 | recall, thin out, resolve | 2 |

This is a starting point, not a rule. The important part is that every section changes
the *kind* of activity, not only the amount.

## 4. Density budget

Write a density budget before adding parts, in events per bar or "sparse / medium /
full". A simple budget for a 16-bar sketch:

```text
Intro   1-2 events/bar   pad + piano fragment
A       4-6 events/bar   lead + bass + light hats
B       8-12 events/bar  lead + bass + drums + pad
Outro   2-4 events/bar   piano + tail
```

If every section exceeds the budget, the piece has no contrast. If a section is under
budget, ask whether the space is intentional.

Density is not quality. A sparse section with one good line is better than a full
section with five mediocre ones.

## 5. Instrument roles and register

Assign each part a role and a register before writing notes.

| Role | Job | Register | Typical MPL asset |
| --- | --- | --- | --- |
| lead | the identity | middle-high | `ConcertPiano`, `VitalSeraph`, `Violin` |
| counter | dialogue | middle | `Cello`, `FeltPiano`, `VitalHalo` |
| pad | harmony and glue | middle | `StringPadSlow`, `VitalAurora` |
| bass | root and weight | low | `VitalRift`, `SubBass` |
| kick | pulse and impact | sub/low | `KickBody`, `DubstepKick` |
| snare | backbeat and cut | mid | `SnareDesign`, `ClapDesign` |
| hats | motion | high | `HatDesign`, `OpenHat` |
| texture | colour and transition | high/full | `GlassBell`, `VitalCrystal` |

Rules of thumb:

- Keep lead and counter at least a third apart in the same register.
- Do not put the pad's root in the same octave as the bass; it muddies the low end.
- Keep the kick and bass in a planned relationship: either the kick ducks the bass, or
  they are written as one rhythm.
- Hats should not fill every 16th for the whole piece; use them to mark sections.

## 6. Drums and bass

A useful default in 4/4:

- kick on 1 and the "and" of 3, or a 4-on-the-floor variant;
- snare on 2 and 4 (backbeat), or on 3 for half-time;
- hats on eighths, with accents on the beat;
- one fill every 4 or 8 bars, at a phrase boundary, not every bar.

In 7/8, write the grouping (`3+2+2` or `2+2+3`) into the kick and accent pattern. Do not
treat it as 4/4 minus an eighth.

Bass:

- root on the chord change, fifth or octave to mark the phrase;
- leave space where the kick lands if both occupy the same frequency;
- use a sustained note at a section boundary to signal the change;
- avoid a busy bass under a busy lead; one of them carries the rhythm.

## 7. Transitions

A transition is a musical event, not a cut. Choose one or two:

- **fill**: toms/snare at the last bar of a section;
- **break**: one beat of silence before the new section;
- **riser**: filtered noise or a rising line over 1-2 bars;
- **drop-out**: remove the drums for a bar, then return;
- **half-time**: halve the perceived pulse for a section;
- **texture swap**: replace the pad with strings, or the piano with a bell;
- **harmonic pivot**: a shared chord or a common tone into the new key.

In MPL, transitions are built from clips (`at` offsets), automation curves, added or
removed tracks, and short sections. There is no special "transition" operator; the
arrangement is the operator.

## 8. Intro and outro

The intro should state one element of the identity, not a generic pad. The outro should
answer the intro or resolve the motif. A fade-out of the densest section is not an
ending.

Useful shapes:

- intro: motif fragment + pulse + one colour; no drums;
- outro: motif recall, drums removed, last chord held or a single tonic note;
- bookend: same texture and register at both ends, different harmony.

## 9. Arrangement self-check

- Does each section have a one-sentence job?
- What is the first focus of each section?
- Which two axes change at each boundary?
- Where is the peak, and what is withheld before it?
- Which part could be removed without hurting the section? Remove it and listen.
- Is the density curve intentional, or flat by habit?
- Does the bass support the harmony at every chord change?
- Does the drum pattern leave room for the lead?
- Is the ending prepared, or does it just stop?

## 10. Failure modes

| Symptom | Cause | Fix |
| --- | --- | --- |
| every section sounds the same | same first focus and density | change one role and one axis |
| the drop is louder but not bigger | only velocity changed | add register, counterline or drum change |
| the mix is crowded | too many parts in the same register | remove or re-register a part |
| the bridge loses the listener | no motif or pulse to hold on to | keep a fragment of the identity |
| the ending is weak | no recall or resolution | return to the motif and the tonic |
| the drums are exhausting | continuous fills and 16ths | simplify; let the phrase breathe |
| the bass and kick fight | same rhythm and register | interlock them or sidechain |
