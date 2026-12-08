# Production — mix, space, dynamics and delivery in MPL

Production starts after the arrangement works. If the arrangement is weak, mixing will
only make the weakness louder.

The reference backend is an offline renderer, not a DAW. It gives deterministic tracks,
processors, buses, sends, sidechains, automation, analysis and a mastering loop. Use
them; do not pretend to hear what you have not heard.

## 1. Gain staging before processing

1. Set track gains so the raw mix peaks around -6 to -3 dBFS.
2. Leave the master at 0 dB until the mix is balanced.
3. Add a limiter only at the end, not to fix a clipped mix.
4. Check `mplc analyze` after every significant gain change.

`mplc analyze` reports sample peak, true peak, RMS, crest factor, integrated loudness
and short-term loudness. If `clipped` is true or `nonFinite` is true, stop and fix the
gain before judging anything else.

## 2. The MPL mix graph

```mpl
processor EqPiano = biquad {
  mode = peaking;
  frequency = 1200 Hz;
  q = 1.2;
  gain = 3 dB;
};

processor Hall = reverb {
  room = 0.72;
  damping = 0.35;
  mix = 0.8;
};

bus Rev {
  insert Hall;
  gain = -6 dB;
}

track Piano {
  asset = ConcertPiano;
  role = melodic;
  gain = -3 dB;
  pan = -0.12;
  insert EqPiano;
  send 0.28 to Rev;
}

processor Limit = limiter { ceiling = -1 dB; attack = 3 ms; release = 80 ms; };

master {
  insert Limit;
  gain = -1 dB;
}
```

A track's chain is: source → inserts → gain/pan → sends → master. A bus is a shared
chain; a send is a parallel path. The order matters: put a high-pass before a
compressor, and a reverb on a send rather than as a track insert when several tracks
share the same space.

## 3. EQ: remove, don't decorate

Use EQ for a reason, one reason per band:

- high-pass a pad or piano at 80-120 Hz to make room for the bass;
- cut 200-400 Hz on a dense pad if it muddies the piano;
- cut 2-4 kHz on hats if they mask the lead;
- boost only when a part is genuinely missing presence, and by 1-3 dB, not 10.

A biquad is one band. For a multi-band shape, declare several processors and insert
them in order:

```mpl
processor Hp = biquad { mode = highpass; frequency = 90 Hz; q = 0.7; };
processor Cut = biquad { mode = peaking; frequency = 320 Hz; q = 1.1; gain = -2.5 dB; };
```

If you cannot say what a band is for, remove it.

## 4. Compression: control, not loudness

A compressor reduces dynamic range above a threshold. Use it when a part's level is
uneven, not to make the mix loud.

```mpl
processor Glue = compressor {
  threshold = -18 dB;
  ratio = 2.5;
  attack = 20 ms;
  release = 180 ms;
  makeup = 1.5 dB;
};
```

- fast attack (1-10 ms) controls transients; slow attack (20-50 ms) preserves them;
- short release (50-150 ms) is audible pumping; long release (200-400 ms) is smoother;
- makeup restores the level lost by gain reduction;
- a bus compressor with a low ratio glues; a track compressor with a high ratio
  controls.

If the mix gets smaller after compression, the attack/release is wrong.

## 5. Space: one room, a few throws

- Put reverb on a send, not on every track.
- Use one main room for the piece; use a delay or plate for a specific throw.
- Automate the send or the reverb mix at section boundaries.
- A long reverb on the kick destroys the low end; high-pass the send if the processor
  supports it, or keep the kick dry.
- Delay time should relate to the tempo (a dotted eighth, a quarter). Do not guess.

```mpl
processor Throw = delay { time = 214 ms; feedback = 0.3; mix = 0.25; };
bus Fx { insert Throw; gain = -8 dB; }
track Lead { asset = VitalSeraph; role = melodic; send 0.2 to Fx; }
```

At 140 BPM a quarter is about 429 ms, an eighth about 214 ms, a dotted eighth about
321 ms. Compute the time from the tempo; do not copy a number from another piece.

## 6. Sidechain: only a real collision

```mpl
processor Duck = compressor {
  threshold = -24 dB; ratio = 4; attack = 6 ms; release = 120 ms;
};

track Drums { asset = KickBody; role = percussion; }
track Bass {
  asset = VitalRift; role = bass;
  insert Duck;
  sidechain Duck from Drums;
}
```

The sidechain makes the bass dip when the kick hits. It is not a substitute for
arrangement: if the bass and kick play the same rhythm, sidechaining will not create
space, it will only pump.

## 7. Automation

Automate the form, not every parameter:

- open a filter across a build;
- raise the lead's send into the drop;
- duck a pad under the verse vocal/lead;
- reduce the reverb in the break;
- close the filter at the very end.

```mpl
curve Open on musical for 8 bars = keyframes {
  0: 500 linear,
  4: 1800 linear,
  8: 6000 smoothstep
};

automation Pad.Hp.frequency = Open;
```

Automation curves are musical objects: they can be stretched, reversed and reused with
`stretch`/`reverse`. A musical curve needs a length in bars; a relative curve is used
for expression lanes (`velocity`, `timing`, `gate`, `pan`) and normalised control.

## 8. Master and loudness

The mastering loop is:

```powershell
build\Release\mplc.exe master piece.mpl --target-lufs -14 --peak-ceiling -1 -o out\<slug>
```

It renders a raw mix, measures loudness and true peak, adjusts master gain and limiter
ceiling, and re-renders within a tolerance. Read the mastering trace:
`*.mastering-trace.json` records iterations, final gain, limiter ceiling and whether the
target was satisfied.

Rules:

- choose the target from the delivery context, not from a genre myth;
- keep true peak at or below -1 dBTP for lossy delivery;
- do not use the limiter to create loudness from a mix that has no headroom;
- a satisfied target is not a good mix; it only means the delivery constraint is met.

## 9. What to check after rendering

```powershell
build\Release\mplc.exe analyze out\<slug>\piece.wav --json
```

Check, in order:

1. `clipped` is false; `nonFinite` is false;
2. true peak is below the ceiling;
3. integrated loudness is within the brief's target;
4. crest factor is plausible (a very low crest means over-compression; a very high crest
   may mean the mix is thin);
5. the section density curve from the report matches the intended energy curve;
6. the lead is audible in the densest section (you need ears or a spectral check; do not
   claim it from a number).

## 10. Production failure modes

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| mix clips | too many tracks at 0 dB, no headroom | lower track gains, add limiter at the end |
| kick disappears | bass and kick in the same band | high-pass bass, sidechain, or change the pattern |
| lead is buried | pad too dense in the same register | cut the pad, lower it, or re-register the lead |
| reverb washes everything | reverb on tracks instead of a send | use one send, shorten the decay, automate it |
| mix is loud but flat | over-compression, no transient | slower attack, lower ratio, remove a compressor |
| ending is abrupt | no tail or final sustain | let the last chord ring, add a reverb tail |
| every section sounds equally loud | no automation or arrangement dynamics | automate a filter/send and change density |

## 11. Honesty rule

You may write "the raw render is -18.2 LUFS and -6.5 dBTP; no clipping". You may not
write "the mix is warm and wide" unless you heard it or an audio-perception tool
measured it. Mark perceptual claims `not assessed` when they are not assessed.
