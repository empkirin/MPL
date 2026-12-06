# Sunder - 191 BPM artcore with dubstep drums

Source: [`examples/sunder-191.mpl`](../examples/sunder-191.mpl)

![Sunder waveform](images/sunder-waveform.png)

![Sunder spectrogram](images/sunder-spectrogram.png)

Sunder is a 3:03 artcore piece in F minor at 191 BPM. It was written to fix the
main weakness of the previous tracks: **not every section is the same motif**.
It has four independent themes and a designed dubstep drum kit.

## Form

| Section | Bars | Meter | Start (whole) | Job |
| --- | ---: | --- | ---: | --- |
| Intro | 8 | 4/4 | 0 | pad, drone, piano fragment, first pulse |
| Verse A | 16 | 4/4 | 8 | Theme A: longing, long notes, piano/strings |
| Verse B | 12 | 4/4 | 24 | Theme A answered by the lead; full band |
| Pre-Lift | 8 | 4/4 | 36 | Theme B question, roll, riser, impact |
| Drop 1 | 24 | 4/4 | 44 | Theme B: syncopated defiance, half-time drums |
| **Break** | **16** | **7/8** | **68** | Theme C: fragile, 3+2+2, no backbeat |
| Bridge | 8 | 4/4 | 82 | Theme A fragment, half-time rebuild |
| Build | 8 | 4/4 | 90 | roll, riser, toms, impact |
| Drop 2 | 24 | 4/4 | 98 | Theme B-Alt: new rhythm/contour, no literal repeat |
| Final | 16 | 4/4 | 122 | Theme B + new Theme D, F minor -> G minor |
| Outro | 8 | 4/4 | 138 | return to F minor, Theme A, long tail |

132 bars of 4/4 + 16 bars of 7/8 = 146 whole notes = 183.46 s at 191 BPM.

## Four themes, not one motif

| Theme | Rhythm | Contour | Emotion |
| --- | --- | --- | --- |
| A | long notes, 1/2 and 1/4, rests | descending sigh, late Db6 peak | longing |
| B | syncopated 1/8 pairs, short-long | rising, syncopated, F6 peak | defiance |
| C | 7/8, 3+2+2, long tones | stepwise, unresolved | fragility |
| D | broad 1/4 and 1/2 notes | new G-minor arch | catharsis |

Theme B-Alt is a different rhythm and contour in the same harmonic world, used
for Drop 2 instead of transposing Theme B. Theme D is a new theme for the key
lift, not a pitch-shifted Theme A.

## Harmony

F minor cycle:

`Fm9 | Dbmaj9 | Ab6 | Eb/G | Bbm9 | C7b9 | Dbmaj7 | Eb6`

16-bar 7/8 break:

`Dbmaj9 (4 bars) | Bbm9 (4) | Gbmaj7 (4) | C7b9 (4)`

G-minor final:

`Gm9 | Ebmaj9 | Bb6 | F/A` x2

## Dubstep drums

The kit is designed, not just compressed:

- `DubstepKick`: 49-204 Hz pitch sweep, short sub, high-passed click, 2.15 kHz
  snap, soft clip.
- `DubstepSnare`: 175-265 Hz tonal body, band-limited rattle, fast crack and a
  short gated tail.
- Half-time pattern: kick on 1 and 3.5, snare on 3, ghost at 7/8; open hat on
  offbeats; no four-on-the-floor.
- Kick: low-shelf + 4.5 dB, 4:1 compression, 3.5 dB makeup.
- Snare: 850 Hz highpass, light drive, 3:1 compression, plate send.
- The 16-bar break drops the snare entirely; kick/hat/tom + piano/choir carry it.

## Arrangement density

Measured from the production IR:

| Section | Active tracks | Clips | Notes |
| --- | ---: | ---: | ---: |
| Drop 1 | 19 | 20 | 1,337 |
| Break | 12 | 15 | 413 |
| Bridge | 13 | 14 | 259 |
| Drop 2 | 19 | 21 | 1,446 |

The drop is much leaner than the previous 23-track / 2,458-note version, and the
break is a real 16-bar chapter rather than an 8-bar interruption.

## Verification

- 25 tracks, 171 clips, 7,432 notes.
- 48 kHz stereo; the WAV is 192.06 s including the effect tail.
- Sample peak -3.90 dBFS, true peak -1.13 dBTP.
- Integrated loudness -12.12 LUFS, short-term -10.05 LUFS, crest 10.44 dB.
- Finite samples, no clipping.
- The 16-bit copy is trimmed to exactly 183.50 s and measures the same.
- Compile test checks 25 tracks and 146 whole notes.

## Render

```powershell
build/Release/mplc.exe build examples/sunder-191.mpl `
  -o build/sunder-final --sample-rate 48000 --tail 1.0
```
