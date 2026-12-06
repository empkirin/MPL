# Vital-style wavetable instrument

`VitalSynth` is MPL's independent, reusable wavetable instrument module. It is
inspired by the public architecture of [Vital](https://github.com/mtytel/vital)
(spectral-warping wavetable synthesis, per-unison table spread, a modulation
matrix and a state-variable filter) but contains no Vital code, wavetables or
presets. Vital itself is GPLv3; this implementation is an original C++ module
written for MPL's audio runtime.

- Header: `include/mpl/audio/VitalSynth.hpp`
- Implementation: `src/audio/VitalSynth.cpp`
- Integration: `InstrumentAsset::model == InstrumentModel::Vital`,
  `ReferenceAudioBackend` renders the voice in stereo.
- Tests: `tests/test_vital_synth.cpp`

## Why a separate module

The module owns its oscillators, wavetables, envelopes, LFOs and filter. The MPL
program only selects a patch by name and writes notes. That keeps the
instrument reusable outside the example, keeps the renderer free of
patch-specific branches, and gives the synth a stable identity in the asset
system (`modelPreset`). The same note data can be rendered by a different
instrument without rewriting the music.

## Signal path

```text
wavetable oscillator x unison (detune + stereo + per-voice table offset)
  + phase-modulation oscillator (FM)
  + sub sine
  + filtered noise
  -> drive
  -> TPT state-variable filter (LP / HP / BP / notch)
  -> amp envelope + LFO amplitude/pan
  -> stereo voice
```

Each `VitalSynthVoice` is one note. The voice is stereo because unison
placement is part of the patch. The outer MPL ADSR still controls note-on/off
and release; the patch's internal amp envelope shapes the attack, decay and
sustain character.

## Wavetable bank

The shared bank has 16 frames of 1024 samples, with 8 band-limited mip levels
(96, 64, 40, 24, 14, 8, 4 and 2 harmonics). The frames morph through sine,
triangle, saw, square, vowel/formant and bell spectra. At note-on the voice
picks the mip level that keeps the fundamental's harmonics below Nyquist. The
table is generated once at first use and shared by all voices.

This is the practical version of Vital's spectral-warping idea: a continuous
frame morph plus phase warp, per-unison table spread and a filter envelope,
rather than a fixed oscillator waveform.

## Patch parameters

| Group | Parameters |
| --- | --- |
| Amp | `amp.attack`, `amp.decay`, `amp.sustain`, `amp.release`, `gain` |
| Unison | `unison` (1-16), `detuneCents`, `stereoWidth`, `tableSpread` |
| Wavetable | `tablePosition` (0-1), `warp` (0-0.5) |
| FM/ring | `fmAmount`, `fmRatio`, `ringAmount` |
| Low end | `subGain`, `noiseGain` |
| Filter | `filterMode`, `cutoff`, `resonance`, `filterEnvAmount`, `filterEnvelope`, `filterDrive` |
| LFO 1 | `lfo1Rate`, `lfo1Amount`, `lfo1Shape` (filter cutoff) |
| LFO 2 | `lfo2Rate`, `lfo2Amount`, `lfo2Shape`, `lfo2ToTable`, `lfo2ToAmp`, `lfo2ToPan` |
| Expression | `velocityToCutoff`, `pitchDriftCents`, `releaseSeconds` |

`filterEnvAmount` is in octaves. `lfo1Amount` is also in octaves of cutoff.
`fmAmount` is a phase-modulation index in cycles (0-0.5).

## Factory patches

| Name | Use | Design |
| --- | --- | --- |
| `VitalAurora` | wide pad | 8 unison, table 0.16, slow filter LFO, slow amp |
| `VitalSeraph` | lead | 10 unison, table 0.54, bright filter envelope, small FM |
| `VitalCrystal` | arp/pluck | 4 unison, table 0.93, fast filter/amp decay |
| `VitalRift` | sub/reese | 3 unison, table 0.36, sub 0.48, drive, low cutoff |
| `VitalChoir` | vocal pad | 7 unison, table 0.83, formant frames, slow attack |
| `VitalNocturne` | dark pad | 5 unison, table 0.06, FM at ratio 0.5, long release |
| `VitalHalo` | bell lead | 5 unison, table 0.98, FM ratio 4.01, long decay |
| `VitalPrism` | bright glass lead | 12 unison, table 0.64, phase warp, FM ratio 3 |
| `VitalVeil` | slow wide pad | 10 unison, table 0.08, 1.8 s attack, long release |
| `VitalEmber` | warm mid lead | 6 unison, table 0.42, stronger warp and filter envelope |
| `VitalAbyss` | clean sub | 1 unison, sine-like table, 0.55 sub, low cutoff |
| `VitalMaw` | FM growl bass | 2 unison, heavy warp, FM 1.5 ratio, ring 0.12, 850 Hz filter |

Programs select them normally:

```text
asset Pad = instrument("VitalAurora");
asset Lead = instrument("VitalSeraph");
asset Bass = instrument("VitalRift");
```

MPL resolves the name through `makeInstrumentAsset`, which sets
`InstrumentModel::Vital` and `modelPreset`. The renderer then constructs the
matching patch. If a name is missing, `InstrumentVoice` falls back to
`VitalAurora`, but a strict program should use one of `vitalPatchNames()`.

## Performance

Wavetable work scales with `unison x active voices`. The factory patches keep
unison between 3 and 10. A five-minute, 24-track MPL arrangement with several
Vital layers is CPU-heavy but renders offline; render a 30-60 second excerpt
before the full mix, and keep wide pads below 10 unison voices.

## Verification

`tests/test_vital_synth.cpp` checks:

- every factory patch resolves and produces finite, non-silent stereo output;
- different patches produce different spectra;
- mip selection avoids obvious aliasing for a high note;
- the voice is deterministic for a fixed seed;
- the stereo outputs are not identical (unison placement is active);
- `makeInstrumentAsset("VitalSeraph")` selects `InstrumentModel::Vital` and
  preserves the preset name for the renderer.
