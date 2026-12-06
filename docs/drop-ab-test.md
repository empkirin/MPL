# Drop A/B test - 191 BPM, C# minor

A controlled 60-second comparison. Both halves use the **same** key, tempo,
8-bar hook, drum pattern, bass line and master chain. The only variable is
arrangement density.

- Source: [`examples/drop-ab-191.mpl`](../examples/drop-ab-191.mpl)
- A: [drop-a-16bit.wav](../build/drop-ab-final/drop-a-16bit.wav)
- B: [drop-b-16bit.wav](../build/drop-ab-final/drop-b-16bit.wav)
- Combined A→B: [drop-ab-16bit.wav](../build/drop-ab-final/drop-ab-16bit.wav)

## What changes

| Layer | A - dense | B - subtractive |
| --- | --- | --- |
| Lead | Ember | Ember |
| Lead double | Seraph | - |
| Octave lead | WideSaw | - |
| 16th arp | Crystal | - |
| Piano arp | ConcertPiano | - |
| 3/8 piano | Felt | - |
| Pad | Aurora | - |
| Choir | VitalChoir | - |
| Strings | 24 bars | last 8 bars |
| Cello counter | 24 bars | - |
| Violin counter | - | bars 8-16 |
| Felt stabs | - | last 8 bars |
| Sub | Rift | Rift |
| Reese | Rift | - |
| Kick / snare / hats / open | yes | yes |
| Click / clap / ride / toms / crash / riser | yes | - |
| Impact | yes | yes |

## Measured result

| Metric | A - dense | B - subtractive |
| --- | ---: | ---: |
| Active tracks | 23 | 10 |
| Active clips | 24 | 10 |
| Notes in section | 2,458 | 918 |
| Integrated loudness | -10.56 LUFS | -10.74 LUFS |
| Sample RMS | -12.66 dBFS | -13.29 dBFS |
| Crest | 9.96 dB | 10.59 dB |
| True peak | -1.96 dBTP | -1.80 dBTP |

The dense version is only **0.18 LUFS louder** despite 13 extra tracks and
1,540 extra notes. The extra layers mostly add masking, not impact. B has more
crest, which usually reads as more punch and more space around the kick/lead.

## How to listen

1. Can you hear the lead's rhythm more clearly in A or B?
2. Does the kick/bass hit harder in A or B?
3. Is the 16th arp adding motion, or filling the space where the lead should
   breathe?
4. Does A sound "bigger", or just busier?
5. Does B feel empty, or does it feel like a drop?
6. At the switch (30.157 s), does the arrangement open up or collapse?

The intended lesson: **a drop is not the sum of all tracks; it is the
combination of a hook, a groove and the space between them.**

## Design note

B is not a stem mix. It still has the full lead, sub, kick, snare, closed hat,
open hat, a violin counter in the middle and a string/felt lift in the last 8
bars. That is enough to carry a drop if the hook and groove are strong.

If B feels too empty, the correct next move is not to re-add the arp/pad/choir.
It is to improve the hook, the drum groove or the bass movement.
