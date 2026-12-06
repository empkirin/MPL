# Aetherglass — five-minute artcore in MPL

Source: [`examples/aetherglass-5min.mpl`](../examples/aetherglass-5min.mpl)

![Aetherglass waveform](images/aetherglass-waveform.png)

![Aetherglass spectrogram](images/aetherglass-spectrogram.png)

Aetherglass is an original Feryquitous-inspired artcore piece at 184 BPM in
F# minor. It is built to be exactly five minutes of musical time (920
quarter-note beats) and uses the independent `Vital*` wavetable instrument for
its lead, pad, choir, arp and bass layers. The program compiles to 24 tracks,
193 clips and 14,655 notes.

## Form

| Section | Bars | Meter | Start (whole) | Musical job |
| --- | ---: | --- | ---: | --- |
| Intro | 16 | 4/4 | 0 | glass pad, dark drone, piano fragment, pulse from bar 8 |
| Verse A | 16 | 4/4 | 16 | half-time breakbeat, piano 16ths, cello counterline |
| Verse B | 20 | 4/4 | 32 | full theme, strings, choir, clap, riser |
| Lift | 16 | 4/4 | 52 | snare roll, 8-bar riser, one-bar impact |
| Drop 1 | 32 | 4/4 | 68 | lead theme, reese, full drums, ride |
| Break | 16 | 7/8 | 100 | metric rupture; piano/choir/bell, no backbeat |
| Bridge | 16 | 4/4 | 114 | theme returns quietly over half-time drums |
| Build | 16 | 4/4 | 130 | roll, riser, 15-bar drum arc, silence + impact |
| Drop 2 | 32 | 4/4 | 146 | bigger lead, octave double, full ride |
| Final | 28 | 4/4 | 178 | all layers, 24-bar drum climax, 4-bar strip |
| Outro | 24 | 4/4 | 206 | piano/choir, F#m9 hold, long hall tail |

`16+16+20+16+32+56/4+16+16+32+28+24 = 216` bars of 4/4 plus 14 whole notes of
7/8, i.e. 230 whole notes = 300.00 s at 184 BPM. The WAV includes the effect
tail after that point.

## Harmonic language

The 4/4 cycle is:

`F#m9 | Dmaj9 | A6 | E/G# | Bm9 | C#7b9 | Dmaj7 | E6`

The 7/8 break uses:

`Dmaj9 (4 bars) | Bm9 (4) | G#m7b5 (4) | C#7b9 (4)`

The bass stays on roots and fifths; the 9ths, maj7s and b9 are carried by
piano, strings and choir. `E/G#` is the only slash chord because it makes the
bass walk G# -> A.

## Thematic material

- **Theme A** (4/4, piano/lead): a narrow C#-D-C#-A-F# cell that opens on the
  5th, answers with G#-A-B-C#, and closes on E-D-C#-B-A-G#-F#-E. It is sequenced
  diatonically by +2 steps for the second phrase.
- **Theme B** (drop lead): a higher, more heroic variant that starts on F#5,
  reaches C#6, then uses D6 as an appoggiatura to C#6. The second drop transposes
  it down a third for contrast.
- **Theme C** (7/8): a 3+2+2 melody that lands a 7/8 note at the end of each
  4-bar phrase. A second phrase starts on A5 and climbs to E6, then falls back.
- **Counter A**: a long-note line (A-G#-F#-E) that gives the piano space and
  keeps the inner voices moving.

Themes return in at least three orchestrations: piano, `VitalSeraph` lead,
`VitalChoir`/`VitalHalo`, and octave-doubled final statement. No existing
Feryquitous melody is quoted.

## Sound design

- **Lead**: `VitalSeraph` (10 unison, 24-cent detune, small FM, bright filter
  envelope), `LeadDrive` -> `LeadFilter` -> `LeadWidth` -> echo/hall.
- **Pad**: `VitalAurora` (8 unison, slow filter LFO, table position 0.16),
  `PadPhaser` -> `PadWidth` -> sidechain duck -> hall.
- **Arp**: `VitalCrystal` (bell frames, fast filter decay), `ArpFlanger` ->
  `ArpCrush` -> ping-pong/hall.
- **Bass**: `VitalRift` (3 unison, 48% sub, drive, 480 Hz lowpass) with a
  sidechained compressor.
- **Choir**: `VitalChoir`, formant frames and slow attack, serving as the
  constructed-language/vocal layer.
- **Strings/Cello**: the hybrid bowed-string waveguide
  (`docs/bowed-strings.md`): delay-line string, pressure-shaped bow pulse,
  rosin noise, bow-position comb and violin/cello body resonances.
- **Dark layer**: `VitalNocturne`, FM at ratio 0.5, long release.
- **Bell**: `VitalHalo`, FM ratio 4.01 and a 0.98 table position.

The synth is a separate module (`docs/vital-synth.md`); the MPL program only
selects patches and writes notes.

## Mix

- Kick: low-shelf + 4.5 dB, 4.5:1 compression, click layer 14 dB down.
- Snare/clap: 700 Hz highpass, room send; clap 10 dB down.
- Hats/open hat: 5.2 kHz highpass, panned.
- Piano: 75 Hz highpass, 3.2 kHz presence, chorus, hall/plate.
- Strings/choir/pad: highpass, chorus/phaser, stereo width, kick sidechain,
  long hall.
- Lead: drive, automated lowpass, width, ping-pong delay, hall.
- Master: glue compressor (3.2:1, 10.5 dB makeup), 1.12 width with 0.1 mono
  fold, limiter with a -2.5 dBFS sample ceiling, and `MasterArc` fade from
  bar 220 to 230. The final master lands near -12 LUFS with true peak below
  -1 dBTP.

## Render

From the repository root:

```powershell
build/Release/mplc.exe build examples/aetherglass-5min.mpl `
  -o build/aetherglass-final --sample-rate 48000 --tail 1.0
```

`aetherglass.mid` can be exported by adding
`export midi("aetherglass.mid");` to the program; the reference deliverable is
the WAV.

## Analysis and verification

Run:

```powershell
build/Release/mplc.exe analyze build/aetherglass-final/aetherglass.wav
```

The final checks are integrated loudness, true peak, finite samples, no
clipping, and a non-silent 7/8 break. The structural render at 8 kHz is a fast
way to check arrangement lengths without paying the full synth cost.

## Reference render (final)

- 48,000 Hz, stereo, 14,844,198 frames, 309.25 s including the effect tail.
- Sample peak -2.70 dBFS, true peak -1.20 dBTP.
- Integrated loudness -11.86 LUFS, short-term -9.73 LUFS, crest 11.22 dB.
- No clipping, all samples finite.
- 24 tracks, 193 clips, 14,655 notes.

`aetherglass-16bit.wav` is a 16-bit PCM copy trimmed to exactly 300.00 s for
players that do not open 32-bit float WAVs. It measures -11.85 LUFS and
-1.22 dBTP as well. The full float WAV keeps the extra 9.25 s of
post-fade silence so the file length matches the render plan.
