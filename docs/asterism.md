# Asterism - 191 BPM artcore, melody first

Source: [`examples/asterism-191.mpl`](../examples/asterism-191.mpl)

![Asterism waveform](images/asterism-waveform.png)

![Asterism spectrogram](images/asterism-spectrogram.png)

Asterism is a three-minute artcore piece in C# minor at 191 BPM, written after
the `artcore-melody-craft` skill. It is built around one rhythmic cell rather
than a sequence of new ideas:

```text
C#5(1/8) E5(1/8) D#5(1/4) C#5(1/4) G#4(1/4)
short-short-long-long-long, arch down
```

The question ends on G# (the 5th). The answer keeps the rhythm and ends on C#.
The drop moves the cell up an octave, widens the intervals and uses A5 (b6) as
the signature tension. The final lifts the whole piece from C# minor to D#
minor.

## Form

| Section | Bars | Meter | Start (whole) | Job |
| --- | ---: | --- | ---: | --- |
| Intro | 8 | 4/4 | 0 | pad, drone, piano cell, 4-bar pulse |
| Verse A | 16 | 4/4 | 8 | question/answer on violin, half-time drums |
| Verse B | 16 | 4/4 | 24 | full band, Ember lead, strings, 16th arp |
| Pre-Lift | 8 | 4/4 | 40 | roll, riser, toms, gap, impact |
| Drop 1 | 24 | 4/4 | 48 | 8-bar hook x3, 3/8 piano cell, full drums |
| Break | 8 | 7/8 | 72 | 3+2+2, choir/bell, no backbeat |
| Bridge | 8 | 4/4 | 79 | piano question/answer, half-time rebuild |
| Build | 8 | 4/4 | 87 | roll, riser, 8-bar drum arc |
| Drop 2 | 24 | 4/4 | 95 | Theme B2, octave lead, ride, toms |
| Final | 16 | 4/4 | 119 | 8 bars C# minor + 8 bars D# minor lift |
| Outro | 8 | 4/4 | 135 | return to C# minor, resolve |

136 4/4 bars + 8 bars of 7/8 = 572 beats = 179.69 s at 191 BPM.

## Harmony

4/4 cycle:

`C#m9 | Amaj9 | E6 | B/G# | F#m9 | G#7b9 | Dmaj7 | B6`

`Dmaj7` is the Neapolitan colour in C# minor. The break uses:

`Amaj9 (2 bars) | F#m9 (2) | Dmaj7 (2) | G#7b9 (2)`

Final lift:

`D#m9 | Bmaj9 | F#6 | C#/G#` x2

## Melody notes

- The motif is 2-5 notes but the rhythm is the identity; the answer keeps the
  rhythm and changes the contour.
- The drop hook uses longer notes and wider intervals than the verse: the drums
  and arrangement carry the density.
- `A5` over C#m is a b6 tension; it resolves down to G#5.
- The 3/8 piano cell in the drop creates a 3-against-4 cycle against the 4/4
  drums.
- The 7/8 break uses 3+2+2 and leaves the backbeat out.
- The final is a true key lift: new D# minor chords, transposed lead, transposed
  cello counterline. It is not a pitch-shift over the old harmony.

## Sound design

- Main drop lead: `VitalEmber` (warp, filter envelope, short release).
- Double/answer: `VitalSeraph` and `VitalPrism`.
- Pad: `VitalAurora` + `VitalVeil`.
- Arp: `VitalCrystal` through flanger and bitcrusher.
- Bass: `VitalRift` sub/reese, sidechained to the kick.
- Strings: hybrid waveguide `StringEnsemble`, `Cello`, solo `Violin`.
- Bell: `VitalHalo`; glass: `GlassBell`.
- Master: glue compressor, stereo width, limiter at -2.5 dBFS.

## Verification

- 28 tracks, 198 clips, 10,212 notes.
- 143 whole notes (179.69 s), 48 kHz stereo; the WAV is 188.29 s including tail.
- Sample peak -2.70 dBFS, true peak -1.39 dBTP.
- Integrated loudness -11.70 LUFS, short-term -9.86 LUFS, crest 11.06 dB.
- No clipping, all samples finite.
- The 16-bit copy is trimmed to exactly 180.00 s and measures the same.
- The compile test checks 28 tracks and 143 whole notes.

## Render

```powershell
build/Release/mplc.exe build examples/asterism-191.mpl `
  -o build/asterism-final --sample-rate 48000 --tail 1.0
```
