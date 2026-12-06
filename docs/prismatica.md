# Prismatica - three-minute artcore at 191 BPM

Source: [`examples/prismatica-3min.mpl`](../examples/prismatica-3min.mpl)

![Prismatica waveform](images/prismatica-waveform.png)

![Prismatica spectrogram](images/prismatica-spectrogram.png)

Prismatica is a dense, three-minute artcore piece in D minor at 191 BPM. It is
built around a 3/8 piano cell, a 7/8 break and a whole-step lift to E minor for
the final. The strings use the hybrid waveguide model and the leads use the
`VitalPrism` / `VitalSeraph` / `VitalEmber` wavetable patches.

## Form

| Section | Bars | Meter | Start (whole) | Musical job |
| --- | ---: | --- | ---: | --- |
| Intro | 12 | 4/4 | 0 | Veil pad, drone, felt fragments, first pulse |
| Verse A | 12 | 4/4 | 12 | 3/8 piano cell, violin theme, half-time drums |
| Verse B | 12 | 4/4 | 24 | full theme, strings, choir, clap, riser |
| Lift | 12 | 4/4 | 36 | roll, toms, 8-bar riser, one-bar gap |
| Drop 1 | 24 | 4/4 | 48 | Seraph lead, Prism double, full drums, reese |
| Break | 8 | 7/8 | 72 | metric rupture; piano/choir/bell, no backbeat |
| Bridge | 12 | 4/4 | 79 | theme returns quietly, half-time rebuild |
| Build | 12 | 4/4 | 91 | roll, riser, 11-bar drum arc, impact |
| Drop 2 | 20 | 4/4 | 103 | Theme B variant, octave lead, ride, toms |
| Final | 12 | 4/4 | 123 | whole-step lift to E minor, all layers |
| Outro | 8 | 4/4 | 135 | return to D minor, piano/violin, long tail |

136 bars of 4/4 plus 8 bars of 7/8 = 572 quarter-note beats = 179.69 s at 191
BPM. The WAV includes the effect tail.

## Harmony

4/4 cycle:

`Dm9 | Bbmaj9 | Fmaj9 | C/G | Gm9 | A7b9 | Bbmaj7 | C6`

7/8 break:

`Bbmaj9 (2 bars) | Gm9 (2) | Ebmaj7 (2) | A7b9 (2)`

Final lift (E minor):

`Em9 | Cmaj9 | Gmaj9 | D/F#` x3

## Detail

- A 3/8 piano cell repeats over the 4/4 grid in Verse A, creating a 3-against-4
  cycle without changing the meter.
- Drums have separate kick, click, snare, clap, closed hat, open hat, ride,
  crash, impact, riser and tom layers.
- Strings are split into ensemble, cello and solo violin; the solo lines use
  the new hybrid waveguide model.
- The drop stacks `VitalSeraph`, `VitalPrism` and a `WideSaw` octave, with
  ping-pong throws and a bit-crushed arp.
- The final is a real +2 semitone lift, not just a louder repeat: new Em9 /
  Cmaj9 / Gmaj9 / D/F# harmony, transposed lead and counterline.

## Render

```powershell
build/Release/mplc.exe build examples/prismatica-3min.mpl `
  -o build/prismatica-final --sample-rate 48000 --tail 1.0
```

## Verification

- 28 tracks, 198 clips, 9,419 notes.
- Duration 143 whole notes (179.69 s before the tail); the WAV is 188.29 s
  including the effect tail.
- 48 kHz stereo, sample peak -2.70 dBFS, true peak -1.47 dBTP.
- Integrated loudness -11.83 LUFS, short-term -9.31 LUFS, crest 11.32 dB.
- No clipping, all samples finite.
- The 16-bit copy is trimmed to exactly 180.00 s and measures the same.
- Full test suite passes (368/368 at the time of writing).
