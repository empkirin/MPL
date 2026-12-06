/* 流明 LUMEN — Web Audio 合成引擎
 * 无采样依赖：音色由 MIDI 的 GM 音色号决定，前视调度保证时序准确。 */
(function (global) {
  'use strict';

  var PRESETS = {
    /* 钢琴族：单音色，低音区衰减更长、滤波器更暗，高音区更亮更短 —— 由 tilt 在发声时按音高处理 */
    piano: { o1: 'triangle', o2: 'sine', det: 3, a: 0.003, d: 0.80, s: 0.02, r: 0.35, cut: 2200, q: 0.6, gain: 0.13, rev: 0.24, del: 0.04, tilt: 1 },
    pluck: { o1: 'triangle', o2: 'square', det: 3, a: 0.003, d: 0.16, s: 0.02, r: 0.13, cut: 3600, q: 0.8, gain: 0.17, rev: 0.20, del: 0.10 },
    pad: { o1: 'sawtooth', o2: 'sawtooth', det: 9, a: 0.35, d: 1.30, s: 0.55, r: 1.60, cut: 860, q: 0.9, gain: 0.105, rev: 0.55, del: 0.14 },
    bass: { o1: 'sawtooth', o2: 'sine', det: -12, a: 0.006, d: 0.28, s: 0.34, r: 0.15, cut: 500, q: 1.1, gain: 0.28, rev: 0.04, del: 0.0 },
    lead: { o1: 'square', o2: 'sawtooth', det: 7, a: 0.012, d: 0.20, s: 0.42, r: 0.22, cut: 3000, q: 1.0, gain: 0.14, rev: 0.30, del: 0.18 },
    bell: { o1: 'sine', o2: 'sine', det: 1200, a: 0.002, d: 1.10, s: 0.0, r: 1.00, cut: 6000, q: 0.4, gain: 0.17, rev: 0.45, del: 0.22 }
  };

  /* 只看 MIDI 自己声明的音色号：0-7 就是钢琴，不再按音区或密度改成别的乐器 */
  function presetFor(track) {
    if (track.drums) return null;
    var p = track.program;
    if (p == null) return PRESETS.piano;
    if (p <= 7) return PRESETS.piano;
    if (p <= 15) return PRESETS.bell;
    if (p >= 24 && p <= 31) return PRESETS.pluck;
    if (p >= 32 && p <= 39) return PRESETS.bass;
    if (p >= 40 && p <= 55) return PRESETS.pad;
    if (p >= 56 && p <= 79) return PRESETS.lead;
    if (p >= 80 && p <= 87) return PRESETS.lead;
    if (p >= 88 && p <= 95) return PRESETS.pad;
    return PRESETS.piano;
  }

  function clamp(v, a, b) { return v < a ? a : v > b ? b : v; }

  function Engine() {
    this.ctx = null;
    this.score = null;
    this.playing = false;
    this.pos = 0;
    this.anchorPos = 0;
    this.anchorTime = 0;
    this.cursor = 0;
    this.timer = null;
    this.voices = new Set();
    this.muted = {};
    this.volume = 0.8;
    this.timbres = [];
    this.trackGains = [];
    this.buses = [];
    this.ended = false;
  }

  Engine.prototype.ensure = function () {
    if (this.ctx) return this.ctx;
    var AC = global.AudioContext || global.webkitAudioContext;
    if (!AC) throw new Error('当前浏览器不支持 Web Audio');
    var ctx = new AC();
    this.ctx = ctx;

    var comp = ctx.createDynamicsCompressor();
    comp.threshold.value = -16;
    comp.knee.value = 22;
    comp.ratio.value = 3.2;
    comp.attack.value = 0.004;
    comp.release.value = 0.24;

    var master = ctx.createGain();
    master.gain.value = this.volume;
    comp.connect(master);
    master.connect(ctx.destination);

    this.mix = ctx.createGain();
    this.mix.gain.value = 1;
    this.mix.connect(comp);

    // 混响
    var conv = ctx.createConvolver();
    conv.buffer = this._impulse(2.9, 2.6);
    var revRet = ctx.createGain();
    revRet.gain.value = 0.55;
    conv.connect(revRet);
    revRet.connect(comp);
    this.reverb = conv;

    // 延迟
    var delay = ctx.createDelay(1.0);
    delay.delayTime.value = 0.31;
    var fb = ctx.createGain();
    fb.gain.value = 0.26;
    var damp = ctx.createBiquadFilter();
    damp.type = 'lowpass';
    damp.frequency.value = 2200;
    delay.connect(damp);
    damp.connect(fb);
    fb.connect(delay);
    var delRet = ctx.createGain();
    delRet.gain.value = 0.5;
    damp.connect(delRet);
    delRet.connect(comp);
    this.delay = delay;

    // 噪声源（鼓组复用）
    var len = Math.floor(ctx.sampleRate * 1.2);
    var nb = ctx.createBuffer(1, len, ctx.sampleRate);
    var nd = nb.getChannelData(0);
    for (var i = 0; i < len; i++) nd[i] = Math.random() * 2 - 1;
    this.noiseBuf = nb;

    this.master = master;
    this.comp = comp;
    return ctx;
  };

  Engine.prototype._impulse = function (sec, decay) {
    var ctx = this.ctx;
    var len = Math.floor(ctx.sampleRate * sec);
    var buf = ctx.createBuffer(2, len, ctx.sampleRate);
    for (var ch = 0; ch < 2; ch++) {
      var d = buf.getChannelData(ch);
      for (var i = 0; i < len; i++) {
        var t = i / len;
        d[i] = (Math.random() * 2 - 1) * Math.pow(1 - t, decay) * (1 - Math.exp(-i / 400));
      }
    }
    return buf;
  };

  Engine.prototype.load = function (score) {
    this.stop();
    this.score = score;
    this.pos = 0;
    this.cursor = 0;
    this.ended = false;
    this.timbres = score.tracks.map(presetFor);
    this.trackGains = score.tracks.map(function (t) {
      return clamp(1.35 / Math.sqrt(Math.max(1, t.count / 60)), 0.45, 1.15);
    });
    if (!this.ctx) return;
    this._rebuildBuses();
  };

  Engine.prototype._rebuildBuses = function () {
    var ctx = this.ctx, self = this;
    this.buses.forEach(function (b) { try { b.gain.disconnect(); } catch (e) { } });
    this.buses = this.score.tracks.map(function (t, i) {
      var g = ctx.createGain();
      g.gain.value = self.muted[i] ? 0 : 1;
      var dry = ctx.createGain();
      dry.gain.value = 1;
      g.connect(dry);
      dry.connect(self.mix);

      var preset = self.timbres[i];
      var revSend = ctx.createGain();
      revSend.gain.value = preset ? preset.rev : 0.12;
      g.connect(revSend);
      revSend.connect(self.reverb);

      var delSend = ctx.createGain();
      delSend.gain.value = preset ? preset.del : 0.06;
      g.connect(delSend);
      delSend.connect(self.delay);

      return { gain: g };
    });
  };

  Engine.prototype.setVolume = function (v) {
    this.volume = clamp(v, 0, 1);
    if (this.master) this.master.gain.setTargetAtTime(this.volume, this.ctx.currentTime, 0.03);
  };

  Engine.prototype.setMuted = function (i, on) {
    this.muted[i] = on;
    var bus = this.buses[i];
    if (bus) bus.gain.gain.setTargetAtTime(on ? 0 : 1, this.ctx.currentTime, 0.02);
  };

  Engine.prototype.position = function () {
    if (!this.score) return 0;
    if (!this.playing) return this.pos;
    var p = this.anchorPos + (this.ctx.currentTime - this.anchorTime);
    if (p >= this.score.duration) {
      this._finish();
      return this.score.duration;
    }
    return Math.max(0, p);
  };

  Engine.prototype._finish = function () {
    if (this.ended) return;
    this.ended = true;
    this.playing = false;
    this.pos = this.score.duration;
    this._killAll();
    if (this.timer) { clearInterval(this.timer); this.timer = null; }
    if (this.onEnd) this.onEnd();
  };

  Engine.prototype.play = function () {
    if (!this.score || this.playing) return;
    this.ensure();
    if (this.ctx.state === 'suspended') this.ctx.resume();
    if (this.buses.length !== this.score.tracks.length) this._rebuildBuses();
    if (this.ended || this.pos >= this.score.duration - 0.05) { this.pos = 0; this.ended = false; }
    this.anchorPos = this.pos;
    this.anchorTime = this.ctx.currentTime + 0.07;
    this.playing = true;
    this.ended = false;
    this._seekCursor(this.pos);
    var self = this;
    if (this.timer) clearInterval(this.timer);
    this.timer = setInterval(function () { self._schedule(); }, 25);
    this._schedule();
  };

  Engine.prototype.pause = function () {
    if (!this.playing) return;
    this.pos = clamp(this.position(), 0, this.score.duration);
    this.playing = false;
    if (this.timer) { clearInterval(this.timer); this.timer = null; }
    this._killAll();
  };

  Engine.prototype.stop = function () {
    this.playing = false;
    this.pos = 0;
    if (this.timer) { clearInterval(this.timer); this.timer = null; }
    this._killAll();
  };

  Engine.prototype.seek = function (sec) {
    if (!this.score) return;
    var was = this.playing;
    this._killAll();
    this.pos = clamp(sec, 0, this.score.duration);
    this.ended = false;
    if (was) {
      this.anchorPos = this.pos;
      this.anchorTime = this.ctx.currentTime + 0.04;
      this._seekCursor(this.pos);
    }
  };

  Engine.prototype._seekCursor = function (sec) {
    var notes = this.score.notes;
    var lo = 0, hi = notes.length;
    while (lo < hi) {
      var mid = (lo + hi) >> 1;
      if (notes[mid].t0 < sec) lo = mid + 1; else hi = mid;
    }
    this.cursor = lo;
  };

  Engine.prototype._schedule = function () {
    if (!this.playing || !this.score) return;
    var notes = this.score.notes;
    var now = this.ctx.currentTime;
    var pos = this.anchorPos + (now - this.anchorTime);
    var horizon = pos + 0.42;

    while (this.cursor < notes.length && notes[this.cursor].t0 < horizon) {
      var n = notes[this.cursor++];
      if (n.t0 < pos - 0.03) continue;
      if (this.muted[n.track]) continue;
      var when = this.anchorTime + (n.t0 - this.anchorPos);
      if (when < now - 0.02) continue;
      this._voice(n, Math.max(now, when));
    }
  };

  Engine.prototype._voice = function (n, when) {
    if (this.voices.size > 140) {
      var it = this.voices.values().next();
      if (!it.done) it.value.kill();
    }
    var ctx = this.ctx;
    var bus = this.buses[n.track];
    if (!bus) return;
    var preset = this.timbres[n.track];

    if (!preset) { this._drum(n, when, bus.gain); return; }

    var dur = Math.max(0.04, n.t1 - n.t0);
    var f = 440 * Math.pow(2, (n.midi - 69) / 12);
    var gainScale = this.trackGains[n.track] || 1;
    var peak = preset.gain * (0.32 + n.vel * 0.85) * gainScale;
    if (peak < 0.0004) return;

    var g = ctx.createGain();
    var filt = ctx.createBiquadFilter();
    filt.type = 'lowpass';
    filt.Q.value = preset.q;
    var decay = preset.d;
    var baseCut = preset.cut;
    if (preset.tilt) {
      // 同一件钢琴：低音区余音长且暗，高音区短、亮、音量略收
      decay = preset.d * clamp(1 + (66 - n.midi) * 0.014, 0.5, 2.0);
      baseCut = preset.cut * clamp(1 + (n.midi - 58) * 0.016, 0.55, 2.2);
      peak *= clamp(1 - (n.midi - 72) * 0.017, 0.40, 1);
    }
    var cut = clamp(baseCut * (0.55 + n.vel * 0.9), 260, 14000);
    filt.frequency.setValueAtTime(cut * 1.8, when);
    filt.frequency.exponentialRampToValueAtTime(Math.max(220, cut * 0.55), when + Math.min(0.8, dur));

    var o1 = ctx.createOscillator();
    o1.type = preset.o1;
    o1.frequency.setValueAtTime(f, when);
    var o2 = ctx.createOscillator();
    o2.type = preset.o2;
    o2.frequency.setValueAtTime(f, when);
    o2.detune.setValueAtTime(preset.det, when);

    var t1 = when + preset.a;
    var t2 = Math.max(t1 + 0.001, when + decay + preset.a);
    var t3 = Math.max(t2, when + dur);
    var sus = Math.max(0.0002, peak * preset.s);

    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, t1);
    g.gain.exponentialRampToValueAtTime(sus, t2);
    g.gain.setValueAtTime(sus, t3);
    g.gain.exponentialRampToValueAtTime(0.0001, t3 + preset.r);

    o1.connect(filt);
    o2.connect(filt);
    filt.connect(g);
    g.connect(bus.gain);

    var stopAt = t3 + preset.r + 0.05;
    o1.start(when);
    o2.start(when);
    o1.stop(stopAt);
    o2.stop(stopAt);

    this._track_voice({ gain: g, nodes: [o1, o2], end: stopAt, bus: bus.gain });
  };

  Engine.prototype._track_voice = function (v) {
    var self = this;
    var obj = {
      end: v.end,
      kill: function () {
        if (obj.dead) return;
        obj.dead = true;
        var now = self.ctx.currentTime;
        try {
          v.gain.gain.cancelScheduledValues(now);
          v.gain.gain.setTargetAtTime(0.0001, now, 0.012);
        } catch (e) { }
        for (var i = 0; i < v.nodes.length; i++) {
          try { v.nodes[i].stop(now + 0.09); } catch (e) { }
        }
        self.voices.delete(obj);
      }
    };
    this.voices.add(obj);
    if (v.nodes[0].onended !== undefined) {
      v.nodes[0].onended = function () { obj.dead = true; self.voices.delete(obj); };
    }
    return obj;
  };

  Engine.prototype._killAll = function () {
    var list = Array.from(this.voices);
    for (var i = 0; i < list.length; i++) list[i].kill();
    this.voices.clear();
  };

  Engine.prototype._drum = function (n, when, bus) {
    var ctx = this.ctx;
    var vel = n.vel;
    var midi = n.midi;
    var scale = (this.trackGains[n.track] || 1) * 0.9;
    var type;
    if (midi <= 36) type = 'kick';
    else if (midi <= 40) type = midi === 40 ? 'snare' : (midi === 37 ? 'snare' : 'snare');
    else if (midi <= 44) type = 'hat';
    else if (midi <= 48) type = 'tom';
    else if (midi <= 52) type = 'cymbal';
    else if (midi <= 57) type = 'cymbal';
    else if (midi <= 60) type = 'tom';
    else type = 'hat';

    if (midi >= 35 && midi <= 36) type = 'kick';
    if (midi === 38 || midi === 40 || midi === 37) type = 'snare';
    if (midi === 39) type = 'snare';
    if (midi >= 42 && midi <= 44) type = 'hat';
    if (midi >= 46 && midi <= 48) type = 'hat';

    var g = ctx.createGain();
    g.connect(bus);
    var nodes = [];
    var end = when + 0.4;

    if (type === 'kick') {
      var o = ctx.createOscillator();
      o.type = 'sine';
      o.frequency.setValueAtTime(160, when);
      o.frequency.exponentialRampToValueAtTime(44, when + 0.09);
      var pk = 0.85 * vel * scale;
      g.gain.setValueAtTime(0.0001, when);
      g.gain.linearRampToValueAtTime(pk, when + 0.004);
      g.gain.exponentialRampToValueAtTime(0.0001, when + 0.30);
      o.connect(g);
      o.start(when); o.stop(when + 0.34);
      nodes.push(o);
      end = when + 0.34;
    } else if (type === 'snare') {
      var src = ctx.createBufferSource();
      src.buffer = this.noiseBuf;
      var bp = ctx.createBiquadFilter();
      bp.type = 'bandpass';
      bp.frequency.value = 1900;
      bp.Q.value = 0.9;
      var pk2 = 0.5 * vel * scale;
      g.gain.setValueAtTime(0.0001, when);
      g.gain.linearRampToValueAtTime(pk2, when + 0.003);
      g.gain.exponentialRampToValueAtTime(0.0001, when + 0.17);
      src.connect(bp); bp.connect(g);
      src.start(when, Math.random() * 0.4, 0.2);
      nodes.push(src);
      var o2 = ctx.createOscillator();
      o2.type = 'triangle';
      o2.frequency.setValueAtTime(196, when);
      var g2 = ctx.createGain();
      g2.gain.setValueAtTime(0.0001, when);
      g2.gain.linearRampToValueAtTime(0.22 * vel * scale, when + 0.003);
      g2.gain.exponentialRampToValueAtTime(0.0001, when + 0.11);
      o2.connect(g2); g2.connect(bus);
      o2.start(when); o2.stop(when + 0.13);
      nodes.push(o2);
      end = when + 0.2;
    } else if (type === 'hat') {
      var s2 = ctx.createBufferSource();
      s2.buffer = this.noiseBuf;
      var hp = ctx.createBiquadFilter();
      hp.type = 'highpass';
      hp.frequency.value = 8200;
      g.gain.setValueAtTime(0.0001, when);
      g.gain.linearRampToValueAtTime(0.34 * vel * scale, when + 0.002);
      g.gain.exponentialRampToValueAtTime(0.0001, when + 0.055);
      s2.connect(hp); hp.connect(g);
      s2.start(when, Math.random() * 0.6, 0.08);
      nodes.push(s2);
      end = when + 0.1;
    } else if (type === 'cymbal') {
      var s3 = ctx.createBufferSource();
      s3.buffer = this.noiseBuf;
      var hp2 = ctx.createBiquadFilter();
      hp2.type = 'highpass';
      hp2.frequency.value = 5200;
      g.gain.setValueAtTime(0.0001, when);
      g.gain.linearRampToValueAtTime(0.20 * vel * scale, when + 0.006);
      g.gain.exponentialRampToValueAtTime(0.0001, when + 0.9);
      s3.connect(hp2); hp2.connect(g);
      s3.start(when, Math.random() * 0.2, 1.0);
      nodes.push(s3);
      end = when + 0.92;
    } else {
      var o3 = ctx.createOscillator();
      o3.type = 'sine';
      var base = 120 + (midi - 41) * 22;
      o3.frequency.setValueAtTime(base * 1.6, when);
      o3.frequency.exponentialRampToValueAtTime(base * 0.7, when + 0.16);
      g.gain.setValueAtTime(0.0001, when);
      g.gain.linearRampToValueAtTime(0.42 * vel * scale, when + 0.004);
      g.gain.exponentialRampToValueAtTime(0.0001, when + 0.26);
      o3.connect(g);
      o3.start(when); o3.stop(when + 0.3);
      nodes.push(o3);
      end = when + 0.3;
    }

    this._track_voice({ gain: g, nodes: nodes, end: end, bus: bus });
  };

  global.LumenEngine = Engine;
})(window);
