# Bowed strings: waveguide model

MPL's string instruments used to be additive partial banks: a fixed set of
decaying sine partials with a little vibrato. That is efficient, but it behaves
like a static organ rather than a bowed string. The new model in
`include/mpl/audio/BowedString.hpp` and `src/audio/BowedString.cpp` replaces the
old `BowedString` voice with a hybrid digital waveguide.

## What changed

```text
old: fixed harmonic amplitudes + slow vibrato + body filter
new: delay-line string loop
     <- bow-pressure pulse and rosin noise
     <- bow-position comb
     -> body resonance bank -> stereo section
```

The loop length is the played period. The bow pulse excites the loop every
period, the loop filter controls brightness and decay, the bow-position comb
creates the spectral notches associated with bowing nearer the bridge or the
fingerboard, and the body bank supplies the instrument's resonances. Vibrato
modulates the loop length, ensemble detune spreads multiple strings, and
per-string panning gives a section width while the body is shared.

This is deliberately a hybrid: it keeps the stable, pitch-locked behaviour of a
waveguide resonator while exposing the expressive controls that make a modelled
string playable. It is not a sample library and it does not vendor STK or SWAM
code.

## What was learned from SWAM

Audio Modeling's SWAM strings are a commercial physical/behavioural model built
on digital waveguide synthesis. The useful lessons are architectural rather than
code-level:

- Model the **instrument body** as a resonant system, not just an EQ.
- Expose **bow speed, bow pressure, bow position, vibrato and portamento** as
  continuous performance controls.
- Separate the **exciter** (bow/rosin) from the **resonator** (string + body).
- Use a **hybrid** model: physical string/body behaviour plus controlled
  excitation, not a single rigid equation.
- Keep the model deterministic and real-time friendly.

MPL's implementation uses those principles with a different, original
excitation scheme: a pressure-shaped pulse train plus filtered rosin noise,
rather than a proprietary stick-slip friction table. The result is stable across
the full note range and still responds to bow position, pressure and speed.

## Parameters

| Parameter | Meaning |
| --- | --- |
| `bowPosition` | 0.03-0.35 of the string from the bridge; larger = closer to fingerboard |
| `bowPressure` | 0-1; changes pulse width and brightness |
| `bowSpeed` | 0-1; changes excitation energy |
| `bowNoise` | rosin/hair noise amount |
| `rosin` | note-onset rosin burst |
| `bowPressureVariation` | slow pressure humanisation |
| `loopPole` / `loopGain` | string loop damping and decay |
| `dispersion` | first-order string stiffness |
| `brightness` | output bandwidth |
| `vibratoRate` / `vibratoDepthCents` / `vibratoDelay` | delayed, ramped vibrato |
| `bodySize` / `bodyQ` / `bodyModes` | body resonance scaling and peaks |
| `ensemble` / `detuneCents` / `stereoWidth` | section size and spread |
| `attack` | bow onset ramp |

## Presets

| Name | Character |
| --- | --- |
| `Violin` | solo violin, bow position 0.127, bright body modes 280-3500 Hz |
| `Viola` | darker body, 220-3000 Hz |
| `Cello` | low body modes 100-1800 Hz, slower bow |
| `StringEnsemble` | 3 detuned strings, wide stereo, body 260-3200 Hz |
| `StringPadSlow` | 3 strings, slow bow and long attack, darker body |
| `OctaveStrings` | 2 strings, brighter and tighter |

MPL resolves these through the existing `instrument("Violin")` syntax. The
renderer sends the patch name through `InstrumentAsset::modelPreset`, so the
music program does not need any new syntax.

## Verification

`tests/test_bowed_string.cpp` checks:

- every factory patch resolves and produces finite, non-silent output;
- solo strings are mono-stable; ensemble patches produce a stereo difference;
- pitch correlation at the expected loop period across violin and cello ranges;
- deterministic output for a fixed seed;
- `makeInstrumentAsset("StringEnsemble")` selects `InstrumentModel::BowedString`
  and preserves the patch name;
- bounded peaks for the whole range.

The reference render of `examples/aetherglass-5min.mpl` uses `StringEnsemble`
and `Cello` through this model and lands at -11.86 LUFS / -1.20 dBTP with no
clipping. The shorter `examples/bowed-strings-demo.mpl` isolates the string
family and renders at -15.93 LUFS / -3.27 dBTP.

## References

- J. O. Smith III, *Digital Waveguide Architectures for Virtual Musical
  Instruments*, CCRMA, [bowed strings chapter](https://ccrma.stanford.edu/~jos/asahb04/Bowed_Strings.html).
- McIntyre, Schumacher and Woodhouse (1983), *On the fundamentals of bowed-string
  dynamics*.
- STK `Bowed` class (reference implementation of the waveguide bowed-string
  topology): [Bowed.cpp](https://raw.githubusercontent.com/thestk/stk/master/src/Bowed.cpp).
- Audio Modeling SWAM Solo Strings, product and manual descriptions of bow
  speed/pressure/position, vibrato and portamento:
  [SWAM strings](https://audiomodeling.com/strings/solo-strings/).
- Sound On Sound, *Audio Modeling SWAM String Sections*:
  [review](https://www.soundonsound.com/reviews/audio-modeling-swam-string-sections).
