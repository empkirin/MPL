# Shatterlight - F# minor experimental artcore theme

Source: [`examples/shatterlight-theme.mpl`](../examples/shatterlight-theme.mpl)

![Shatterlight waveform](images/shatterlight-waveform.png)

![Shatterlight spectrogram](images/shatterlight-spectrogram.png)

A two-minute theme-and-development study at 191 BPM in F# minor. It implements
the supplied 8-bar theme exactly in a 1/16 grid, then develops it by inversion,
fragmentation and register expansion. The material is original and does not
reuse the earlier track motifs.

## 1. The exact 8-bar theme

The notes and starts are taken from the brief. Durations use the motif's
2/1/2/2/1/2 sixteenth pattern (and 2/1/2/2/1/1/1 in the seven-note bars).

| Bar | Notes (1/16 grid) |
| ---: | --- |
| 1 | F#5(1) C#6(4) B5(7) G#5(9) A5(12) E#5(15) |
| 2 | F#5(1) A5(5) C#6(7) G#5(10) F#5(12) E5(15) |
| 3 | D5(1) A5(4) G#5(7) F#5(9) E5(12) C#5(15) |
| 4 | D5(1) G#5(4) F#5(7) E#5(9) D5(13) C#5(15) |
| 5 | F#5(1) C#6(4) B5(7) G#5(9) A5(12) C#6(14) E6(15) |
| 6 | D6(1) C#6(5) A5(7) G#5(10) F#5(12) E5(15) |
| 7 | B5(1) F#6(4) E6(7) C#6(9) D6(12) A5(15) |
| 8 | G#5(1) D6(4) C#6(7) B5(9) G#5(12) E#5(14) F#5(15) |

The asymmetric 3+3+2 attacks and the +7, -2, -3, +1, -4 interval contour are
preserved. The E# leading tone is left unresolved in bars 1, 4 and 8 until the
final F#.

## 2. Harmony

The pad/strings voicings follow the brief:

`F#m(add9) | Dmaj9#11 | Bm11 | C#7b9 | F#m9/A | Dmaj9#11 | Bm11 | C#7b9 -> F#m(add9)`

The parser does not accept `F#m(add9)`, so the actual voicing is written
manually as F#2-C#3-A3-G#4 (no b7). `Dmaj9#11` is written `Dmaj9#11` and voiced
D-A-C#-E-G#. Bar 8 splits into C#7b9 for the first half and F#m(add9) for the
second half.

## 3. Development

| Section | Bars | Material | Orchestration |
| --- | ---: | --- | --- |
| Intro | 8 | isolated theme notes | high piano, halo, pad; no drums |
| A1 | 8 | exact theme | high piano + strings/cello, no drums |
| A2 | 8 | exact theme | piano + granular pluck, soft kick/hat |
| B1 | 8 | inversion around F#5 | glitch piano + piano, broken beat |
| B2 | 8 | inversion sequenced +2 | glitch piano, high piano, strings, ride |
| C1 | 8 | three-note fragment | glitch piano + granular pluck + stutter choir, no drums |
| C2 | 8 | fragment + broken beat | same three voices + sub/growl/drums |
| Break | 8 | fragment suspended | no drums; piano/glitch/choir/strings |
| D1 | 8 | theme +12 (register expansion) | high piano, pluck, strings, full kit |
| D2 | 8 | expansion climax | piano + halo + full kit |
| A3 | 8 | exact theme return | piano + glitch + strings, drums pull back |
| Outro | 8 | dissolve, E# unresolved | piano/strings/choir, no drums |

Development B is a real interval inversion around F#5, not a transposition:

`F#5 C#6 B5 G#5 A5 E#5` becomes `F#5 B4 C#5 E5 D#5 G#4`.

Development C is the first three notes (`F#5 C#6 B5`) repeated at 1/32 and
1/16. The glitch piano, granular pluck and stutter choir all play this same
fragment in different registers, so the timbres share one musical language.

## 4. Sound design

- Piano: highpass 130 Hz, presence EQ, chorus, lowpass 14 kHz, plate + hall.
- Glitch piano: tremolo 9.5 Hz / 0.62, flanger 0.35 Hz / 0.28 mix, pingpong
  78 ms; the piano is re-articulated rather than crushed.
- Granular pluck: `VitalCrystal`, tremolo 13.5 Hz / 0.32, flanger, 118 ms
  pingpong; short grains around the fragment.
- Stutter choir: `VitalChoir`, 350 Hz highpass, tremolo 7.5 Hz / 0.78.
- Strings: waveguide `StringEnsemble` / `Cello`, chorus and wide hall.
- Bass: clean `VitalAbyss` sub; `VitalMaw` growl enters in C2/D.
- Drums: `DubstepKick`, `DubstepSnareClean`, closed/open hats, clap, ride,
  crash, toms; the beat is broken and half-time rather than four-on-the-floor.
- No bitcrusher. The "glitch" comes from re-articulation, short delays and
  filter movement, not from destroying the signal.

MPL has no native granular/stutter processor. The study approximates those
timbres with tremolo, flanger and short pingpong delays; the shared fragment is
the important part, not the plugin name.

## 5. Form and length

12 sections × 8 bars = 96 whole notes = 120.63 s at 191 BPM.

## 6. Verification

- 21 tracks, 104 clips, 4,450 notes.
- 48 kHz stereo; the WAV is 128.98 s including the effect tail.
- Sample peak -2.60 dBFS, true peak -1.13 dBTP.
- Integrated -12.40 LUFS, short-term -10.99 LUFS, crest 10.97 dB.
- Finite samples, no clipping. 16-bit copy is trimmed to exactly 120.63 s.
- Compile test checks 21 tracks and 96 whole notes.
- Full test suite: 368/368.

## Render

```powershell
build/Release/mplc.exe build examples/shatterlight-theme.mpl `
  -o build/shatterlight-final --sample-rate 48000 --tail 1.0
```
