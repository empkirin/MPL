# Lead sheet — 64-bar melodic architecture

Source: [`05-lead-sheet.mpl`](05-lead-sheet.mpl)
Report: [`05-lead-sheet.melody.md`](05-lead-sheet.melody.md)
Audition WAV: `out/pupa-lead-sheet/05-lead-sheet.mastered.wav` (generated, not committed)
Piano roll: `out/pupa-rework/lead-sheet-roll.png` (generated, not committed)

This is the melody-first stage. No harmony, drums, pads or mix. The purpose is to
decide whether the melody can carry 64 bars before any arrangement is written.

## Phrase table

| Phrase | Bars | Function | Internal development | Cadence / breath | Register |
| --- | --- | --- | --- | --- | --- |
| P1 | 1-8 | statement (sentence) | basic idea, sequence up a third, answer, cadence | half cadence on D# at bar 4; authentic cadence on G# at bar 8 | G#4-F#5 |
| P2 | 9-20 | A' variation + extension | compressed head, 16th fragmentation, rising sequence, high approach | open on A# at bar 16; G# cadence at bar 20, half-bar rest | G#4-G#5 |
| P3 | 21-32 | contrast, C# minor | new four-note arpeggio contour, lower register, slower rhythm | open G# at bar 28; dominant D# at bar 32, half-bar rest | C#4-G#5 |
| P4 | 33-44 | development | P1 head fragmented into 16ths, sequenced, accelerated, A#5 approach | dominant D# at bar 44, half-bar rest | D#4-B5 |
| P5 | 45-56 | climax | A material in the high register, broad sequence, G#6 peak, descent | open on B5 at bar 56, quarter rest | G#5-G#6 |
| P6 | 57-64 | return and coda | opening cell returns lower, then a final rising answer | authentic cadence on G# at bar 63; whole-note G# | G#4-G#5 |

## What develops, not just repeats

- **P1**: the 1-bar basic idea is stated, then sequenced up a third, then the phrase
  continues with new material and a half cadence. It is a sentence, not four copies of
  the idea.
- **P2**: the head is compressed and fragmented; the 16th run and rising sequence are
  new phrase material, not a transposition of P1.
- **P3**: a genuinely different theme: slower harmonic rhythm, lower register,
  arpeggio contour. It is the contrast that makes the return audible.
- **P4**: the P1 head is fragmented into 16ths, sequenced, and accelerated into the
  climax. This is development, not restatement.
- **P5**: the climax is a registral transformation of the same identity, with a G#6
  peak; it is not an octave copy of P1.
- **P6**: the opening returns lower and cadences on the tonic. The final G# is the
  structural close.

## Long-line evidence

From [`05-lead-sheet.melody.md`](05-lead-sheet.melody.md):

- 8-bar blocks: **8 unique / 8 total**, no block repeated.
- 4-bar blocks: **16 unique / 16 total**.
- 2-bar blocks: **30 unique / 32**; the only two repeats are the deliberate P1/P6
  recall at bars 1/57 and 11/59.
- 17 rests of at least a quarter note; phrase-level rests at bars 19.5, 31.5, 43.5.
- The tool segments phrases at half-note rests, so it merges P1/P2 and P5/P6 into four
  spans; the phrase table uses the thematic boundaries (six phrases), not the tool's
  coarse segmentation.
- Range C#4-G#6 (31 semitones), with a clear registral arc P1-P2 (middle), P3 (low),
  P4 (rising), P5 (high), P6 (return).
- 260 notes / 64 bars = 4.06 notes per bar, with 192 stepwise moves and 14 leaps; the
  line is mostly lyrical, not a constant arpeggio.

This is the opposite of the failed 3:30 sketch, where 8-bar blocks were 11 unique / 22
and one 2-bar cell appeared 46 times.

## What to listen for

1. Bars 1-8: can you sing the basic idea after one hearing? Does bar 4 feel open and
   bar 8 feel closed?
2. Bars 9-20: does the phrase grow, or does it sound like the same 8 bars again?
3. Bars 21-32: is the C# minor contrast obvious without a chord track?
4. Bars 33-44: does the fragmentation build tension, or just add notes?
5. Bars 45-56: is the G#6 peak earned? Does the line have a long arc?
6. Bars 57-64: does the return feel like a memory of the opening, not a copy?

## Known risks

- **Mostly stepwise.** 192 of 259 intervals are 1-2 semitones, with only 14 leaps of
  a fifth or more. If it sounds too scale-like, the next revision should widen
  selected leaps (especially in P2/P5), not add more notes.
- **P2 is close to P1.** It is meant to be a variation; if it sounds redundant, replace
  its middle four bars with a more distant sequence.
- **P5 is dense.** The climax uses many quarter notes; a longer note or two could make
  the peak sing more.
- **No harmony yet.** Strong-beat chord agreement is checked in the next stage. The
  melody is written first; the harmony must follow it, not the reverse.

## Next stage (not done yet)

If this lead is approved, harmonize it with a 64-bar harmonic plan, then add at most
three independent timbres (not five pianos reading the same loop):
a piano lead (this line), a felt-piano arpeggio with its own phrase shape, a cello or
violin counterline with its own rests, and a bass that follows the harmonic roots.
Only after that should drums and production be added.
