# Refract - 191 BPM artcore, new melodies and richer production

Source: [`examples/refract-191.mpl`](../examples/refract-191.mpl)

![Refract waveform](images/refract-waveform.png)

![Refract spectrogram](images/refract-spectrogram.png)

Refract is a 3:03 artcore piece in E minor at 191 BPM. It is the first track
written after the "no more old motifs / vary the note lengths / richer piano and
drums / better FX" feedback.

## Melody: new material, mixed note lengths

No motif from Aetherglass, Prismatica, Asterism, Sunder or Aftershock is reused.
The themes use deliberately mixed durations instead of running eighth notes:

| Theme | Figures used | Character |
| --- | --- | --- |
| A | 3/8 + 1/8, 1/4 + 1/8 + 1/8, 1/2 + 1/4 | lyrical, gaps, long descent |
| B | 1/8 + 1/16 + 1/16, 1/4 + 1/8, 3/8 + 1/8 | syncopated drop hook |
| B-Alt | 5/8 + 1/8 + 1/4, 1/2 + 1/2 | half-time answer |
| C | 5/8 + 2/8, 3/8 + 2/8 + 2/8 in 7/8 | fragile, unresolved |
| D | 1/4 + 1/8 + 1/8 + 1/2, 3/8 + 1/8 + 1/4 + 1/4 | F#-minor catharsis |

The point is the **combination**: a long note followed by a short one, a
sixteenth pair inside a quarter, a tie over the beat. The rhythm is not a
constant stream of quarter or eighth notes.

## Piano: three layers

The piano is not one MIDI part with one rhythm:

1. **Piano** - wide broken-chord voicings (7 notes, E2-E6), rhythm
   `3/8 + 1/8 + 1/4 + 1/8 + 1/8` in the verse and `1/4 + 1/16 + 1/16 + ...` in
   the drop. Low and high registers move together.
2. **PianoHigh** - high-register broken chords (E4-E6), different rhythm,
   chorus and delay send; it answers the main piano instead of doubling it.
3. **Felt** - short offbeat stabs, a muted percussive layer that fills the gaps.

Each layer has its own EQ, chorus, filter and send. The main piano has a
`PianoThrow` pingpong insert and a plate send; the high piano has a separate
delay; the felt is drier.

This follows the common "main / texture / sub" piano-layering approach: keep the
close piano clear, add a shorter room or plate, and automate the long send so it
opens in breaks instead of washing the drop. See the references below.

## Drums: full kit

- Kick: `DubstepKick`, half-time pattern, sidechained sub.
- Snare: `DubstepSnareClean`, layered body/crack, plate send.
- Clap: layered with the snare on beat 3.
- Closed hats: 16th pattern with velocity accents.
- Open hats: offbeats, every bar.
- Ride: drop 2 and final.
- Crash: drop 1 and drop 2 at bars 0, 8 and 16; final at 0 and 8.
- Toms: fills at 19-20 and in builds.
- Riser, impact and reverse-like swell: section transitions.

## FX and automation

- Lead: `LeadThrow` pingpong with mix automated at phrase ends (bars 47, 51,
  55, 59, 67, 101, 105, 113, 121). This is a delay throw, not a constant wash.
- Piano filter: lowpass automated from 12 kHz down to 4.8 kHz in the bridge and
  back up in drop 2.
- Growl filter: automated in the drop phases.
- Pad phaser: automated across sections.
- Riser filter: automated on every build.
- Master: high-shelf -1.5 dB at 8.5 kHz, +1.2 dB at 300 Hz, 2.2:1 glue
  compression, limiter at -4 dB sample ceiling.
- No bitcrusher, no constant distortion.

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

E minor cycle:

`Em9 | Cmaj9 | G6 | D/F# | Am9 | B7b9 | Cmaj7 | D6`

16-bar 7/8 break:

`Cmaj9 (4) | Am9 (4) | Fmaj7 (4) | B7b9 (4)`

F#-minor final:

`F#m9 | Dmaj9 | A6 | E/G#` x2

## Production references

- [Artcore - Melodigging](https://www.melodigging.com/genre/artcore): hard,
  short kick; tight sidechain; automate dynamics, filter sweeps and reverb
  sends; tiered low/mid/high orchestration.
- [Horia Stan - piano beds](https://www.horiamc.com/blog/how-i-build-keyscape-piano-beds-that-leave-room-for-breathy-):
  main/texture/sub piano layers, short and long reverb sends, mono low end,
  dynamic carving instead of static EQ.
- [Ableton forum - dubstep drums](https://forum.ableton.de/viewtopic.php?p=1368128):
  layering, EQ, parallel compression, saturation, gated reverb.
- [Gearspace - dubstep/glitch drums](https://gearspace.com/threads/how-can-i-achieve-dubstep-glitch-idm-drum-sounds-like-this.820163/):
  layered snares, gated reverb, dry hats.
- [MSU - dotted eighths and ties](https://openbooks.lib.msu.edu/ear-training/chapter/dotted-eighth-notes-more-ties-and-sixteenth-notes-and-syncopation/):
  dotted-eighth/sixteenth figures and syncopation.
- [Automation as Music](https://github.com/dreamrec/livepilot/blob/0f10334abe5a1fbcac4931478b47140aeb9c9add/livepilot/skills/livepilot-core/references/device-knowledge/automation-as-music.md):
  rhythmic delay sends and cross-send modulation.

## Verification

- 28 tracks, 213 clips, 8,790 notes.
- 48 kHz stereo; the WAV is 192.06 s including the effect tail.
- Sample peak -3.00 dBFS, true peak -1.67 dBTP.
- Integrated loudness -12.55 LUFS, short-term -10.80 LUFS, crest 10.55 dB.
- Finite samples, no clipping. The 16-bit copy is trimmed to exactly 183.50 s.
- Compile test checks 28 tracks and 146 whole notes.
- Full test suite: 368/368.

## Render

```powershell
build/Release/mplc.exe build examples/refract-191.mpl `
  -o build/refract-final --sample-rate 48000 --tail 1.0
```
