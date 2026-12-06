# Instrument Library

MPL's reference renderer exposes named, reusable physical-model instruments
through `include/mpl/audio/InstrumentLibrary.hpp` and
`src/audio/InstrumentLibrary.cpp`.

This is a library layer, not a set of branches inside an example. Programs use
the presets through the normal `instrument()` asset syntax:

```text
asset Piano  = instrument("ConcertPiano");
asset Strings = instrument("StringEnsemble");
asset Guitar  = instrument("NylonGuitar");
asset Synth   = instrument("HyperSynth");
```

## Presets

| Name | Model | Excitation / synthesis |
| --- | --- | --- |
| `ConcertPiano` | modal piano | 24 inharmonic partials × 2 detuned string banks, hammer transient, soundboard body |
| `StringEnsemble` | bowed-string waveguide | delay-line string, bow-pressure pulse and rosin noise, bow-position comb, body resonances, 3-string ensemble |
| `NylonGuitar` | Karplus-Strong | filtered noise excitation, lowpass loop, soft damping |
| `SteelGuitar` | extended Karplus-Strong | brighter excitation, pick transient, body filter and soft-clip drive |
| `HyperSynth` | supersaw | 7 detuned saws, sub sine and square layer |
| `Vital*` | spectral-warping wavetable | 16-frame table, up to 16 unison, FM, sub, noise, SVF, 2 LFOs; see [`vital-synth.md`](vital-synth.md) |

The `Vital` family (`VitalAurora`, `VitalSeraph`, `VitalCrystal`, `VitalRift`,
`VitalChoir`, `VitalNocturne`, `VitalHalo`) is an independent module in
`include/mpl/audio/VitalSynth.hpp` and `src/audio/VitalSynth.cpp`. It is
inspired by Vital's public architecture but does not include Vital code or
assets. The renderer builds the voice in stereo, so unison placement survives
into the mix.

Additional procedural percussion is available without external samples:
`OpenHat`, `RideCymbal`, `ClapDesign`, `CrashCymbal`, `ImpactHit`,
`RiserDrums`, `DubstepKick`, `DubstepSnare` and `DubstepSnareClean`. They are synthesized by the
reference asset library and resolved by name just like the older kick/snare/hat
samples.

`DubstepKick` is a pitch-swept 49-204 Hz body with a short sub layer, click,
2.15 kHz snap and soft clip. `DubstepSnare` layers a 175-265 Hz tonal body,
band-limited rattle, a fast crack and a short gated tail. `DubstepSnareClean` reduces the crack and keeps the body for a less bit-crushed mix. Both are designed for
half-time drops where the snare lands on beat 3 and the kick leaves room around
it.

The bowed-string family (`Violin`, `Viola`, `Cello`, `StringEnsemble`,
`StringPadSlow`, `OctaveStrings`) now uses an independent hybrid waveguide
model with bow position/pressure/speed control and per-instrument body
resonances. See [`bowed-strings.md`](bowed-strings.md).

Aliases are normalized and case-insensitive, e.g. `library:piano/concert`,
`piano/concert`, `nylon-guitar`, `guitar/steel`, `synth/supersaw`.

## Architecture

- `InstrumentPreset` describes the model, envelope, gain and physical
  parameters.
- `makeInstrumentAsset(name)` is the library entry point used by
  `ReferenceAssetLibrary`.
- `InstrumentVoice` is a stateful per-note model used by the renderer; it is
  created once per note, not once per program.
- The renderer still applies the common MPL ADSR, velocity, pan and signal
  graph, so physical instruments behave like every other MPL track.

## Algorithm references

The implementations follow published physical-modeling constructions:

- Karplus, K. and Strong, A. (1983), *Digital Synthesis of Plucked-String and
  Drum Timbres*, Computer Music Journal.
- Jaffe, D. and Smith, J. O. (1983), *Extensions of the Karplus-Strong
  Plucked-String Algorithm*, Computer Music Journal.
- Smith, J. O., *Physical Audio Signal Processing*, CCRMA.
- Rauhala, J. and Välimäki, V., modal synthesis of keyboard instruments.
- The supersaw structure is based on the public description of the Roland
  JP-8000 supersaw oscillator.

The C++ here is an independent implementation of these public algorithms; it
does not vendor GPL code or a sample library.

## Tests

`tests/test_instrument_library.cpp` checks preset resolution, aliases, model
selection and non-silent finite output for piano, strings, guitar and synth
voices.

## Using it from a project

See [`examples/math-rock-4min.mpl`](../examples/math-rock-4min.mpl):

- Piano comping in the Jazz section uses `ConcertPiano`.
- String beds use `StringEnsemble`.
- The clean arpeggio track uses `NylonGuitar`.
- The main math-rock riff uses `SteelGuitar` through a body EQ and compressor.
- Drop/Jazz/Final leads use `HyperSynth`.
- The remaining guitar and synth tracks use the older oscillator presets for
  contrast.
