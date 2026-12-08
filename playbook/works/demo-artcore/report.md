# MPL report - piece.mpl

**Compile:** pass (0 errors, 0 warnings) | **Extent:** 16 whole notes (25.6 s) | **Events:** 261

## Project
- tempo 150 BPM, meter 4/4, key F# minor
- objects 114 (11 literal, 103 derived, max depth 3)
- transformations: harmony-literal x1, harmony-query x21, parallel x9, repeat x6, reverse x1, rhythm-combine x52, rhythm-literal x3, sequence x8, transpose x2

## Form (declared order)

| # | section | bars | meter | notes | density |
| ---: | --- | ---: | --- | ---: | ---: |
| 1 | Intro | 2 bars | 4/4 | 15 | 7.5 |
| 2 | A | 6 bars | 4/4 | 98 | 16.3 |
| 3 | B | 6 bars | 4/4 | 129 | 21.5 |
| 4 | Outro | 2 bars | 4/4 | 19 | 9.5 |

Arrangement: Intro -> A -> B -> Outro

## Tracks

| track | role | notes | range | vel mean | durations |
| --- | --- | ---: | --- | ---: | ---: |
| KickT | percussion | 28 | C2-C2 (0) | 104.3 | 2 |
| SnareT | percussion | 16 | D2-D2 (0) | 106.8 | 1 |
| HatT | percussion | 64 | F#2-F#2 (0) | 53.5 | 1 |
| ImpactT | percussion | 2 | C2-C2 (0) | 104.0 | 1 |
| Bass | bass | 28 | F#1-E2 (10) | 96.0 | 1 |
| Piano | melodic | 54 | F#4-E6 (22) | 89.7 | 4 |
| Pad | harmony | 64 | F#3-C#5 (19) | 54.2 | 1 |
| Cello | texture | 5 | G#3-B3 (3) | 71.2 | 2 |

## Melodic signals

| track | steps | leaps | repeated | max leap | mean |
| --- | ---: | ---: | ---: | ---: | ---: |
| Piano | 21 | 13 | 1 | 15 | 3.88 |

## Material reuse (clips)

| track | clip | source | start | duration | notes | range |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| KickT | Half | Half | 2 | 6 | 12 | 0 |
| KickT | Half | AHalfKick | 8 | 2 | 4 | 0 |
| KickT | Full | Full | 10 | 4 | 12 | 0 |
| SnareT | Half | Half | 2 | 6 | 6 | 0 |
| SnareT | Half | AHalfSnare | 8 | 2 | 2 | 0 |
| SnareT | Full | Full | 10 | 4 | 8 | 0 |
| HatT | Half | Half | 2 | 6 | 24 | 0 |
| HatT | Half | AHalfHat | 8 | 2 | 8 | 0 |
| HatT | Full | Full | 10 | 4 | 32 | 0 |
| ImpactT | Impact | Impact | 8 | 1/4 | 1 | 0 |
| ImpactT | Drop | Impact | 10 | 1/4 | 1 | 0 |
| Bass | Roots | BassA | 2 | 6 | 12 | 8 |
| Bass | Roots | BassB | 8 | 6 | 12 | 3 |
| Bass | Root | BassOutro | 14 | 2 | 4 | 0 |
| Piano | Motif | M | 0 | 2 | 7 | 15 |
| Piano | Statement | PianoA | 2 | 6 | 20 | 15 |
| Piano | Lift | PianoB | 8 | 6 | 20 | 17 |
| Piano | Recall | M | 14 | 2 | 7 | 15 |
| Pad | F#m9 | padOf | 0 | 2 | 8 | 10 |
| Pad | F#m9-Dmaj9 | F#m9-Dmaj9 | 2 | 6 | 24 | 19 |
| Pad | Dmaj9-E6-C#7b9 | Dmaj9-E6-C#7b9 | 8 | 6 | 24 | 12 |
| Pad | F#m9 | padOf | 14 | 2 | 8 | 10 |
| Cello | Counter | CounterB | 8 | 6 | 5 | 3 |

## Derivation

- `M_rev` = reverse(M)
- `M_lift` = transpose(M)
- `M_high` = transpose(M)
- `#7` = harmony-query(H)
- `#8` = harmony-query(H)
- `#9` = harmony-query(H)
- `#10` = harmony-query(H)
- `#11` = harmony-query(H)
- `PianoA` = sequence(M, M_rev, CadenceA)
- `PianoB` = sequence(M_lift, M_high, BDominant)
- `voicedBarAt` = harmony-query(H)
- `voicedBarAt` = rhythm-combine(BassBar)
- `voicedBarAt` = harmony-query(H)
- `voicedBarAt` = rhythm-combine(BassBar)
- `BassIntro` = sequence(voicedBarAt, voicedBarAt)
- `voicedBarAt` = harmony-query(H)
- ... 83 more derived objects

## Arrangement / energy

notes per bar: `  7  8 16 17 17 16 16 16 18 18 24 23 23 23  9 10`
density curve: `--******##@@@@-=`
active tracks: `2266666687877733`

## Harmony timelines

- `H`: 8 chords, length 16 - F#m9 | Dmaj9 | Bm9 | C#7b9 | Dmaj9 | E6 | C#7b9 | F#m9

## Audio (raw render)

- integrated -20.2 LUFS, true peak -5.4 dBTP, crest 17.1 dB
- clipped: False, non-finite: False

## Audio (mastered)

- integrated -14.2 LUFS, true peak -1.2 dBTP, crest 14.5 dB

## Signals

- **info**: track 'SnareT' uses a single note duration
- **info**: track 'HatT' uses a single note duration
- **info**: track 'Bass' uses a single note duration
- **info**: track 'Pad' uses a single note duration
- **info**: peak note density at bar 11: 24 notes
- **info**: raw mix loudness -20.2 LUFS, true peak -5.4 dBTP
- **info**: mastered loudness -14.2 LUFS

## Questions for the critic

- The density peak is bar 11. Is that the intended climax, and what is removed before and after it?
- 'Piano' spans 22 semitones. Is every register used for a reason?
- 'Half' appears in 3 clips. Is it developed each time, or repeated by default?

Flags are prompts for listening and judgement, not a quality score.
