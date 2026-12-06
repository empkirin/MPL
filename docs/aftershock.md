# Aftershock - 191 BPM artcore, clean iteration

Source: [`examples/aftershock-191.mpl`](../examples/aftershock-191.mpl)

![Aftershock waveform](images/aftershock-waveform.png)

![Aftershock spectrogram](images/aftershock-spectrogram.png)

Aftershock is a 3:03 artcore piece in G# minor at 191 BPM. It is the iteration
after the feedback that the melodies were too stepwise, the bass was too static,
the drop had no internal contrast, and the mix felt bit-crushed.

## What changed

### 1. Tension, not stepwise wallpaper

The themes are built around leaps and non-chord tones:

- Theme A uses G#5 -> E6 (minor 6th), then resolves through D#6/C#6.
- Theme B uses F#6, E6 and A#5 as b7/b6/9 tensions; the phrase does not resolve
  until the answer.
- Theme C is 7/8 with repeated notes and a minor 2nd, deliberately unresolved.
- Theme D is a new A#-minor theme for the final, not a transposition of A/B/C.

Each theme has a different rhythm fingerprint and a different tension point.

### 2. Four bass layers

| Layer | Patch | Role |
| --- | --- | --- |
| `Sub` | `VitalAbyss` | clean sine-like low end, whole notes |
| `Growl` | `VitalMaw` | FM/warp growl, syncopated 1/8s |
| `Reese` | `VitalRift` | detuned sustained reese |
| `Pluck` | `VitalCrystal` | short low pluck, 16th detail |

The drop changes bass every 8 bars: sub only -> growl enters -> reese + pluck.
The filter on the growl is automated, so the bass moves instead of sitting on
one timbre.

### 3. Three-phase drop

`Drop` is not an 8-bar loop repeated three times:

| Bars | Lead | Bass | Texture |
| --- | --- | --- | --- |
| 0-8 | Theme B question + answer | sub + pluck | drums only, no pad/strings |
| 8-16 | Theme B-Alt (new rhythm) | sub + growl | pad + strings enter |
| 16-24 | Theme B full + octave | sub + growl + reese | choir + ride enter, fill |

There is a snare fill at bars 7 and 15, so the phase changes are audible.

### 4. Clean mix

- No bitcrusher anywhere.
- Lead drive reduced to 2.5 dB / 35% mix.
- Snare uses a new `DubstepSnareClean`: tonal body + band-limited rattle, less
  crack than the previous sample.
- Master high-shelf -1.5 dB at 8.5 kHz, +1.2 dB warmth at 300 Hz.
- Master compressor 2.2:1, slower attack; limiter protects true peak without
  adding another layer of grit.
- Reverb and air remain; the goal is clean space, not a dull mix.

## Form

| Section | Bars | Meter | Start (whole) |
| --- | ---: | --- | ---: |
| Intro | 8 | 4/4 | 0 |
| Verse A | 16 | 4/4 | 8 |
| Verse B | 12 | 4/4 | 24 |
| Pre-Lift | 8 | 4/4 | 36 |
| Drop 1 | 24 | 4/4 | 44 |
| **Break** | **16** | **7/8** | **68** |
| Bridge | 8 | 4/4 | 82 |
| Build | 8 | 4/4 | 90 |
| Drop 2 | 24 | 4/4 | 98 |
| Final | 16 | 4/4 | 122 |
| Outro | 8 | 4/4 | 138 |

132 bars of 4/4 + 16 bars of 7/8 = 146 whole notes = 183.46 s.

## Harmony

G# minor cycle:

`G#m9 | Emaj9 | B6 | F#/A# | C#m9 | D#7b9 | Emaj7 | F#6`

16-bar break:

`Emaj9 (4) | C#m9 (4) | Amaj7 (4) | D#7b9 (4)`

Final lift:

`A#m9 | F#maj9 | C#6 | G#6` x2

## Verification

- 27 tracks, 188 clips, 7,049 notes.
- 48 kHz stereo; the WAV is 191.71 s including the effect tail.
- Sample peak -3.00 dBFS, true peak -1.44 dBTP.
- Integrated loudness -12.26 LUFS, short-term -10.48 LUFS, crest 10.25 dB.
- Finite samples, no clipping. The 16-bit copy is trimmed to exactly 183.50 s.
- Compile test checks 27 tracks and 146 whole notes.
- Full test suite: 368/368.

## Render

```powershell
build/Release/mplc.exe build examples/aftershock-191.mpl `
  -o build/aftershock-final --sample-rate 48000 --tail 1.0
```
