# Vesperline — three-and-a-half-minute artcore in MPL

Source: [`projects/vesperline/vesperline.mpl`](../projects/vesperline/vesperline.mpl)

![Vesperline waveform](images/vesperline-waveform.png)

![Vesperline spectrogram](images/vesperline-spectrogram.png)

Vesperline is an original Feryquitous/An-inspired artcore piece at 184 BPM in
F# minor. It is built to 162 whole notes (211.30 s of musical time, 3:31) with
one real 7/8 chapter. The program compiles to 34 tracks, 235 clips and 12,734
notes, and renders to -11.50 LUFS / -1.73 dBTP with no clipping.

The narrative is a signal relayed across a frozen valley: every hop is clearer
and less human. The transmission peak is the Final in G# minor (+2 st); the
Outro falls back to F# minor and states the opening motif as a music-box/bell
line with the breathing taken out.

## Form

| Section | Bars | Meter | Start (whole) | Musical job |
| --- | ---: | --- | ---: | --- |
| Intro | 12 | 4/4 | 0 | pad/drone, bell signposts, piano at bar 5, pulse at bar 9 |
| Verse A | 16 | 4/4 | 12 | Theme A, half-time kick, 3+3+2 felt cell, cello counterline |
| Lift | 8 | 4/4 | 28 | 16th arp, Theme B2 foreshadow, roll and riser |
| Drop 1 | 32 | 4/4 | 36 | Theme B / B2 / B-answer, reese, full kit, ride from bar 53 |
| Break | 16 | 7/8 (3+2+2) | 68 | metric rupture; Theme C, D5(b9) left hanging |
| Bridge | 12 | 4/4 | 82 | Theme A returns over half-time drums |
| Build | 8 | 4/4 | 94 | seven bars of build, then a deliberate one-bar hole |
| Drop 2 | 32 | 4/4 | 102 | Prism/widesaw doubles, growl, half-time middle phase |
| Final | 16 | 4/4 | 134 | +2 st to G# minor, new Theme D, broad cadence |
| Outro | 12 | 4/4 | 150 | return to F#m9, 9th on top, master tail |

`148` bars of 4/4 plus 16 bars of 7/8 (14 whole) = 162 whole notes = 211.30 s at
184 BPM. The WAV includes about 2.1 s of audible hall/crash tail after that
point, and the 16-bit delivery is trimmed to 213.60 s.

## Harmonic language

The 4/4 cycle is:

`F#m9 | Dmaj9 | A6 | E/G# | Bm9 | C#7b9 | Dmaj7#11 | E6`

Drop 2 recolours bars 2 and 7 (`Dmaj7#11` ↔ `Dmaj9`) without changing function.
The 7/8 break uses its own descending cycle:

`F#m11 (2) | Emaj7 (2) | Dmaj9 (2) | C#7b9 (2)`

The final lift is the same eight-bar shape +2 semitones, with a new tag:

`Emaj9 | F#6 | G#m9 | D#7b9 | Emaj9 | F#6 | G#m9 | G#m9`

The last chord is an F#m9 voicing `F#2-C#3-A3-F#4-G#4-C#5`: the 9th is on top and
the b7 is omitted, so the ending resolves without turning into a dominant.

Implementation note: the sustained layers use `zip(overlay(RWhole × n),
chordNotes(...), velocity)` so all voicing notes attack together. `cycle()` with
a one-hit rhythm would spread the voicing across successive bars and sound only
the root — the first render of this piece had exactly that bug, and the fix is
what makes the 9ths, b9s and maj7#11s audible in the pad/choir/string beds.

## Thematic material

- **Theme A** (verse, piano/strings): `C#5(3/8) E5(1/8) F#5(1/4) A4(1/4) B4(1/8)
  C#5(1/4) | E5(1/4) F#5(1/8) E5(1/8) C#5(1/2) B4(1/4) G#4(1/4) C#5(1/2)`.
  Opens on the 5th, a descending major sixth at the turn, ends on the 5th
  (question). 15.6% rests.
- **Theme A answer**: same tail rhythm, new contour, cadence on F#4.
- **Theme B** (drop): minor-sixth leap `C#5 -> A5` in bar 1, peak B5 at 75%,
  loop tail on E5 (b7) with a quarter rest. 16 onsets over 4 bars.
- **Theme B2**: the second-half hook written specifically for
  `Bm9 | C#7b9 | Dmaj7#11 | E6`, starting on B4 and peaking on B5. It lets the
  eight-bar drop cycle answer itself instead of pasting Theme B over chords 5-8.
- **Theme C** (7/8): 3+2+2 stepwise descent; the last statement (`ThemeCLast`)
  ends on a held D5, the b9 of C#7b9, and resolves into the bridge.
- **Theme D** (final): dotted `3/8+1/8+1/4` cell in G# minor, peak D#6 at 62.5%,
  15-semitone range. It is deliberately not a transposition of Theme B.
- **Counterline**: half-note cello line kept literally constant across both
  drops — the invariant "human" line while the relay changes around it.

Themes are placed only on the four-bar harmonic position they were written for:
Theme A/B start on cycle bars 1-4, A-answer/B-answer/B2 start on bars 5-8. The
v1 arrangement ignored this and put answers on the wrong chords; v2 fixes it.

## Sound design

- **Lead**: `VitalSeraph`, drive → automated lowpass → width → ping-pong/hall.
- **Second lead**: `VitalPrism` (glass, 12 unison) and `WideSaw` for octave
  doubling; `VitalEmber` warms the half-time phase.
- **Pads**: `VitalAurora` (phaser, width, kick sidechain) and `VitalVeil`.
- **Choir**: `VitalChoir` formant frames as the constructed-language layer.
- **Bell layers**: `VitalHalo`, `GlassBell`, `MusicBox` for the intro/break/outro.
- **Bass**: `VitalAbyss` sub, `VitalRift` reese and `VitalMaw` growl in the
  half-time phase, each sidechained from the kick.
- **Strings**: the hybrid bowed-string waveguide (`docs/bowed-strings.md`) —
  `StringEnsemble`, `Violin`, `Cello`.
- **Piano**: three rhythms on two timbres — 16th broken chords
  (`ConcertPiano`), high 8th arps (`ConcertPiano`), and a 3+3+2 felt cell
  (`FeltPiano`), plus offbeat muted stabs.

## Mix

- Kick: low shelf +4.5 dB, 4.5:1 compression; a copied click layer 15 dB down.
- Snare/clap: 780 Hz highpass, short hall; clap 10 dB down.
- Hats/open/ride: 5.6 kHz / 3.6 kHz highpass, panned.
- Piano: 85 Hz highpass, 3.2 kHz peak, chorus, automated lowpass, hall + plate.
- Strings/choir/pads: highpass, chorus/phaser, width, kick sidechain, long hall.
- Lead: drive, automated lowpass (900 Hz → 16 kHz), width, ping-pong throw.
- Master: glue compressor (3:1, 10.1 dB makeup), 1.12 width with 0.1 mono fold,
  limiter at a -2.6 dB sample ceiling, `MasterArc` fade from 0.96 to 0.22 over
  the last 12 bars. `mplc analyze`: -11.50 LUFS, -1.73 dBTP, 10.75 dB crest.

## Render

```powershell
build/Release/mplc.exe check projects/vesperline/vesperline.mpl
build/Release/mplc.exe build projects/vesperline/vesperline.mpl `
  -o projects/vesperline/build --sample-rate 48000 --channels 2 --tail 2.0
build/Release/mplc.exe analyze projects/vesperline/build/vesperline.wav --json
python projects/vesperline/analyze.py projects/vesperline/build/vesperline.wav `
  projects/vesperline/build/analysis
python projects/vesperline/finalize.py projects/vesperline/build/vesperline.wav `
  projects/vesperline/vesperline-master-16bit.wav 213.6
python projects/vesperline/spectrogram_card.py `
  projects/vesperline/vesperline-master-16bit.wav projects/vesperline/spectrogram.png
```

`analyze.py` prints per-section RMS/crest/band shares, a silence map, and writes
the raw spectrogram; `spectrogram_card.py` renders the annotated card above;
`waveform.py` draws the waveform card.

## Reference render

- 48,000 Hz stereo; 10,586,609 frames = 220.55 s including the effect tail.
- Sample peak -2.80 dBFS, true peak -1.73 dBTP, integrated -11.50 LUFS,
  max short-term -9.78 LUFS, crest 10.89 dB.
- No clipping, all samples finite, no dropouts. Left/right correlation 0.87
  overall (0.82 in the drops, 0.96 in the break).
- 16-bit delivery `vesperline-master-16bit.wav`: 213.60 s, -11.50 LUFS,
  -1.73 dBTP, 0 clipped samples.
- The Build's eighth bar is a real event hole (no notes); the measured level
  drops from about -13.7 dB to about -28.5 dB there because of reverb tails, then
  the Drop 2 impact lands on the next downbeat.

## Notes

- This is a symbolic and signal-level verification, not a listening test. The
  human checks still open are listed in
  [`projects/vesperline/NOTES.md`](../projects/vesperline/NOTES.md).
- No existing Feryquitous or An melody is quoted; the four themes are original
  cells written for this piece's chord cycle.
