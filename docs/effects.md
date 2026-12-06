# MPL effects

Processors are declared once and instantiated per channel strip. The reference
backend executes them block by block with per-block parameter ramps, so
automation is sample-smoothed inside a block and stepped at block boundaries.

```text
processor Hall = reverb { room = 0.84; damping = 0.3; mix = 0.7; };
bus Space { insert Hall; gain = -10 dB; }
track Piano { asset = ConcertPiano; send 0.25 to Space; }
```

## Core processors

| Kind | Parameters | Notes |
| --- | --- | --- |
| `gain` | `gain` dB | channel gain |
| `pan` | `pan` -1..1 | equal-power pan |
| `biquad` / `eq` | `mode`, `frequency`, `q`, `gain` | lowpass, highpass, peaking, lowshelf, highshelf |
| `compressor` | `threshold`, `ratio`, `attack`, `release`, `makeup` | optional sidechain key |
| `delay` | `time`, `feedback`, `mix` | mono/stereo delay |
| `reverb` | `room`, `damping`, `mix` | Schroeder/Freeverb-style network |
| `limiter` | `ceiling`, `attack`, `release` | lookahead latency, compensated at output |
| `chorus` | `rate`, `depth`, `mix` | modulated short delay |
| `drive` | `drive` dB, `tone`, `mix` | tanh saturation with tone filter |
| `tremolo` | `rate`, `depth` | amplitude modulation |

## Creative processors added for artcore

| Kind | Parameters | Use |
| --- | --- | --- |
| `phaser` | `rate`, `depth`, `feedback`, `mix` | 4-stage all-pass sweep for pads, strings and piano |
| `flanger` | `rate`, `depth`, `feedback`, `mix` | short modulated delay with feedback; arps and FX |
| `bitcrusher` / `lofi` | `bits`, `downsample`, `mix` | quantisation and sample-rate reduction; glitch layers |
| `pingpong` / `pingpongdelay` | `time`, `feedback`, `mix` | cross-feedback stereo echo; lead and bell throws |
| `stereowidth` / `width` | `width`, `mono` | mid/side width and mono fold for wide pads/choir |

Names are case-sensitive in the source. Aliases accepted by
`processorKindFromName` are listed above.

## Artcore chain used by `examples/aetherglass-5min.mpl`

```text
Piano:    highpass -> peaking EQ -> chorus -> hall/plate sends
Strings:  highpass -> chorus -> stereo width -> sidechain duck -> hall
Pad:      phaser -> stereo width -> sidechain duck -> hall
Arp:      flanger -> bitcrusher -> ping-pong/hall sends
Lead:     drive -> automated lowpass -> stereo width -> ping-pong/hall
Drums:    kick EQ/comp, snare/hat highpass, room send
Master:   glue compressor -> stereo width -> limiter (-2.5 dBFS ceiling)
```

The new processors are implemented in `src/audio/Processors.cpp`. Each one
allocates its state in `prepare()`, clears it in `reset()`, and reports a finite
tail through `tailSeconds()` so the renderer can size the output.

## Tests

`tests/test_signal.cpp` covers:

- stability and finite output for phaser, flanger, bitcrusher, ping-pong and
  stereo width over a full second of stereo audio;
- bitcrusher quantisation at 4 bits;
- ping-pong delayed energy after the initial transient;
- stereo-width side-signal expansion at width 2.0.
