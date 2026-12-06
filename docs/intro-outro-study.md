# Intro/Outro pattern study

Source: [`examples/intro-outro-study.mpl`](../examples/intro-outro-study.mpl)

Eight 8-bar sections at 191 BPM in E minor, 80.42 s total. The melodic material
is deliberately simple so the arrangement shape is what you hear.

![Intro/outro study waveform](images/intro-outro-study-waveform.png)

## Intros

| # | Pattern | Arrangement | What it proves |
| ---: | --- | --- | --- |
| 1 | Solo statement | piano alone, complete phrase, no pad/drums | an intro can be only one voice |
| 2 | Pulse build | kick/hat/sub from bar 1, strings at bar 2, lead at bar 4, crash+impact at 7 | tension can come from pulse, not a drone |
| 3 | Fragmented memory | dark noise bed + isolated bell notes + long silences, no drums | silence is an arrangement layer |
| 4 | Drone bloom | pad/choir/dark drone, no melody until bar 6, no drums | atmosphere can replace rhythm |

## Outros

| # | Pattern | Arrangement | What it proves |
| ---: | --- | --- | --- |
| 5 | Dissolve | full band 4 bars, then kick/snare/bass leave; piano/strings/felt remain | subtraction is an ending |
| 6 | Sudden cut | full band 7 bars, impact on bar 7, nothing after | no fade needed |
| 7 | Unresolved loop | full 4 bars, then piano/choir; ends on B7b9, no tonic | a loop can end on tension |
| 8 | Return to intro | solo piano reprise, strings/choir enter at 4, final Em9 | bookend without copying the intro |

## Why this matters

The previous tracks used the same shape:

```text
Intro: pad + drone + theme at bar 4 + kick at bar 4 + riser at 6 + impact at 7
Outro: pad/choir + piano theme + violin + bass + kick 4 + long tail
```

That is one valid pattern, but not a form. The skill now contains 10 intro and
11 outro patterns plus a selection matrix and anti-formula rules. Consecutive
tracks should not use the same intro and outro shape.

## Verification

- 16 tracks, 56 clips, 962 notes.
- 64 whole notes (80.42 s), 48 kHz stereo.
- Sample peak -3.20 dBFS, true peak -1.75 dBTP.
- Integrated -14.24 LUFS, crest 12.36 dB; the study is intentionally dynamic.
- 16-bit copy is trimmed to exactly 80.42 s.
- Full test suite: 368/368.

## Render

```powershell
build/Release/mplc.exe build examples/intro-outro-study.mpl `
  -o build/intro-outro-final --sample-rate 48000 --tail 1.0
```
