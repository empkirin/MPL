/* 流明 LUMEN — 可视化渲染器
 * 五个主题不是换色，而是五套构图隐喻：
 *   极光 = 横向光帘   水墨 = 纸面湿墨   星轨 = 环上弧线
 *   余烬 = 火线浮尘   潮汐 = 深海水母
 * 所有音符层都被限制在"画幅"内，右侧留给文字栏。 */
(function (global) {
  'use strict';

  var TAU = Math.PI * 2;
  var LOOKAHEAD = 9.6;
  var PAST = 2.6;

  function clamp(v, a, b) { return v < a ? a : v > b ? b : v; }

  function hexToRgb(h) {
    h = h.replace('#', '');
    if (h.length === 3) h = h[0] + h[0] + h[1] + h[1] + h[2] + h[2];
    return [parseInt(h.slice(0, 2), 16), parseInt(h.slice(2, 4), 16), parseInt(h.slice(4, 6), 16)];
  }

  function rgba(c, a) {
    return 'rgba(' + c[0] + ',' + c[1] + ',' + c[2] + ',' + (a < 0 ? 0 : a > 1 ? 1 : a) + ')';
  }

  /* 音符方块：带小圆角，避免硬边直角 */
  function roundBox(ctx, x, y, w, h, r) {
    if (w <= 0 || h <= 0) return;
    r = Math.min(r, w / 2, h / 2);
    ctx.beginPath();
    ctx.moveTo(x + r, y);
    ctx.lineTo(x + w - r, y);
    ctx.arcTo(x + w, y, x + w, y + r, r);
    ctx.lineTo(x + w, y + h - r);
    ctx.arcTo(x + w, y + h, x + w - r, y + h, r);
    ctx.lineTo(x + r, y + h);
    ctx.arcTo(x, y + h, x, y + h - r, r);
    ctx.lineTo(x, y + r);
    ctx.arcTo(x, y, x + r, y, r);
    ctx.closePath();
  }

  function Orbit(v) {
    var g = v.g;
    var rMax = Math.min(g.fieldW * 0.42, v.h * 0.40);
    var rMin = rMax * 0.25;
    var period = 12.0;
    var lo = v.plo, hi = v.phi, span = Math.max(10, hi - lo);
    return {
      cx: g.fieldW * 0.5, cy: v.h * 0.515, rMax: rMax, rMin: rMin, period: period,
      r: function (m) { return rMin + (rMax - rMin) * clamp((m - lo) / span, 0, 1); },
      th: function (t) { return -Math.PI / 2 + ((t - v.time) / period) * TAU; }
    };
  }

  function Visualizer(canvas) {
    this.canvas = canvas;
    this.ctx = canvas.getContext('2d', { alpha: false });
    this.dpr = 1;
    this.w = 0; this.h = 0;
    this.time = 0;
    this.lastTime = 0;
    this.t = 0;
    this.energy = 0;
    this.notes = [];
    this.tracks = [];
    this.maxDur = 1;
    this.plo = 24; this.phi = 96;
    this.muted = {};
    this.themeId = 'aurora';
    this.pendingTheme = null;
    this.transT = -1;
    this._sprites = new Map();
    this._colors = {};
    this.pulses = [];
    this.parts = [];
    this.lastNow = 0;
    this.g = {};
    this._makeStars();
    this.resize();
  }

  Visualizer.prototype._makeStars = function () {
    var s = 7, rnd = function () { s = (s * 16807) % 2147483647; return s / 2147483647; };
    this.stars = [];
    for (var i = 0; i < 170; i++) {
      this.stars.push({ x: rnd(), y: rnd() * 0.92, r: 0.4 + rnd() * 1.5, p: rnd() * TAU, sp: 0.25 + rnd() * 0.8 });
    }
  };

  Visualizer.prototype.resize = function () {
    var rect = this.canvas.getBoundingClientRect();
    var dpr = Math.min(2, global.devicePixelRatio || 1);
    this.dpr = dpr;
    this.w = Math.max(320, rect.width || global.innerWidth);
    this.h = Math.max(320, rect.height || global.innerHeight);
    this.canvas.width = Math.round(this.w * dpr);
    this.canvas.height = Math.round(this.h * dpr);
    this.ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    this.parts.length = 0;
    this.g = this.geom();
  };

  Visualizer.prototype.setScore = function (score) {
    this.notes = score.notes;
    this.tracks = score.tracks;
    this.maxDur = score.maxDur;
    this.plo = score.pitchLo - 1;
    this.phi = score.pitchHi + 1;
    this.pulses.length = 0;
    this.parts.length = 0;
    this.lastTime = this.time;
    this.g = this.geom();
  };

  Visualizer.prototype.setTheme = function (id) {
    if (this.transT >= 0) {
      this.themeId = id;
      this.pendingTheme = null;
      this.transT = -1;
      this._colors = {};
      this.parts.length = 0;
      this.pulses.length = 0;
      return;
    }
    if (id === this.themeId) return;
    this.pendingTheme = id;
    this.transT = 0;
  };

  Visualizer.prototype.theme = function () {
    for (var i = 0; i < global.LUMEN_THEMES.length; i++) {
      if (global.LUMEN_THEMES[i].id === this.themeId) return global.LUMEN_THEMES[i];
    }
    return global.LUMEN_THEMES[0];
  };

  Visualizer.prototype.colorOf = function (i) {
    if (this._colors[i]) return this._colors[i];
    var th = this.theme();
    var c = hexToRgb(th.palette[i % th.palette.length]);
    this._colors[i] = c;
    return c;
  };

  Visualizer.prototype.geom = function () {
    var w = this.w, h = this.h;
    var rail = w >= 980 ? 300 : (w >= 761 ? 252 : 0);
    var fieldW = Math.max(300, w - rail);
    var playX = fieldW * (w < 761 ? 0.30 : 0.265);
    var pps = (fieldW - playX) / LOOKAHEAD;
    var top = h * 0.14, bot = h * 0.825;
    var lo = this.plo, hi = this.phi, span = Math.max(10, hi - lo);
    var self = this;
    return {
      w: w, h: h, fieldW: fieldW, playX: playX, pps: pps, top: top, bot: bot,
      x: function (t) { return playX + (t - self.time) * pps; },
      y: function (m) { return bot - (bot - top) * ((m - lo) / span); }
    };
  };

  Visualizer.prototype.idx = function (sec) {
    var n = this.notes, lo = 0, hi = n.length;
    while (lo < hi) { var m = (lo + hi) >> 1; if (n[m].t0 < sec) lo = m + 1; else hi = m; }
    return lo;
  };

  Visualizer.prototype.range = function (look) {
    look = look || LOOKAHEAD;
    var lo = this.idx(this.time - PAST - this.maxDur);
    var end = lo, b = this.time + look, n = this.notes;
    while (end < n.length && n[end].t0 <= b) end++;
    return [lo, end];
  };

  Visualizer.prototype.fade = function (n) {
    if (n.t1 >= this.time) return 1;
    var k = (this.time - n.t1) / PAST;
    return k >= 1 ? 0 : 1 - k;
  };

  Visualizer.prototype.approach = function (n) {
    var g = this.g;
    var f = (g.x(n.t0) - g.playX) / Math.max(1, g.fieldW - g.playX);
    return 1 - clamp(f, 0, 1) * 0.72;
  };

  /* 音区刻度：每个八度一条极淡的横线，让画面读起来像乐器 */
  Visualizer.prototype.bed = function (col, alpha) {
    var ctx = this.ctx, g = this.g;
    ctx.save();
    ctx.strokeStyle = col;
    ctx.lineWidth = 1;
    ctx.globalAlpha = alpha;
    for (var m = Math.ceil(this.plo / 12) * 12; m <= this.phi; m += 12) {
      var y = Math.round(g.y(m)) + 0.5;
      ctx.beginPath();
      ctx.moveTo(g.fieldW * 0.03, y);
      ctx.lineTo(g.fieldW, y);
      ctx.stroke();
    }
    ctx.restore();
  };

  Visualizer.prototype.glow = function (rgb) {
    var k = 'g' + rgb.join('_');
    var c = this._sprites.get(k);
    if (c) return c;
    var S = 128;
    c = document.createElement('canvas');
    c.width = c.height = S;
    var g2 = c.getContext('2d');
    var rg = g2.createRadialGradient(S / 2, S / 2, 0, S / 2, S / 2, S / 2);
    rg.addColorStop(0, rgba(rgb, 0.95));
    rg.addColorStop(0.18, rgba(rgb, 0.44));
    rg.addColorStop(0.45, rgba(rgb, 0.12));
    rg.addColorStop(1, rgba(rgb, 0));
    g2.fillStyle = rg;
    g2.fillRect(0, 0, S, S);
    this._sprites.set(k, c);
    return c;
  };

  Visualizer.prototype.blob = function (rgb) {
    var k = 'b' + rgb.join('_');
    var c = this._sprites.get(k);
    if (c) return c;
    var S = 160, half = S / 2;
    c = document.createElement('canvas');
    c.width = c.height = S;
    var g2 = c.getContext('2d');
    var seed = 11 + rgb[0], rnd = function () { seed = (seed * 16807) % 2147483647; return seed / 2147483647; };
    for (var i = 0; i < 10; i++) {
      var px = half + (rnd() - 0.5) * S * 0.40;
      var py = half + (rnd() - 0.5) * S * 0.26;
      var rad = S * (0.16 + rnd() * 0.20);
      var rg = g2.createRadialGradient(px, py, 0, px, py, rad);
      rg.addColorStop(0, rgba(rgb, 0.26));
      rg.addColorStop(0.5, rgba(rgb, 0.12));
      rg.addColorStop(1, rgba(rgb, 0));
      g2.fillStyle = rg;
      g2.beginPath();
      g2.arc(px, py, rad, 0, TAU);
      g2.fill();
    }
    this._sprites.set(k, c);
    return c;
  };

  Visualizer.prototype.streak = function (rgb) {
    var k = 's' + rgb.join('_');
    var c = this._sprites.get(k);
    if (c) return c;
    var W = 6, H = 128;
    c = document.createElement('canvas');
    c.width = W; c.height = H;
    var g2 = c.getContext('2d');
    var lg = g2.createLinearGradient(0, 0, 0, H);
    lg.addColorStop(0, rgba(rgb, 0.55));
    lg.addColorStop(0.35, rgba(rgb, 0.22));
    lg.addColorStop(1, rgba(rgb, 0));
    g2.fillStyle = lg;
    g2.fillRect(0, 0, W, H);
    this._sprites.set(k, c);
    return c;
  };

  /* 极光帘幕用低分辨率离屏绘制再放大贴回：缩放插值本身就是一层柔化，
     不会像逐条宽描边那样出现一道道光带硬边 */
  Visualizer.prototype.auroraLayer = function () {
    var L = this._aL;
    if (!L || L.w !== this.w || L.h !== this.h) {
      var c = document.createElement('canvas');
      L = this._aL = {
        canvas: c,
        ctx: c.getContext('2d'),
        w: this.w,
        h: this.h,
        s: 0.26
      };
      c.width = Math.max(2, Math.round(this.w * L.s));
      c.height = Math.max(2, Math.round(this.h * L.s));
    }
    return L;
  };

  Visualizer.prototype.paper = function () {
    if (this._paper) return this._paper;
    var S = 300;
    var c = document.createElement('canvas');
    c.width = c.height = S;
    var g2 = c.getContext('2d');
    for (var i = 0; i < 7200; i++) {
      g2.fillStyle = 'rgba(104,88,64,' + (Math.random() * 0.045).toFixed(3) + ')';
      g2.fillRect(Math.random() * S, Math.random() * S, 1, 1);
    }
    for (i = 0; i < 120; i++) {
      var x = Math.random() * S, y = Math.random() * S;
      g2.strokeStyle = 'rgba(126,108,80,' + (Math.random() * 0.05).toFixed(3) + ')';
      g2.lineWidth = 0.6;
      g2.beginPath();
      g2.moveTo(x, y);
      g2.lineTo(x + (Math.random() - 0.5) * 26, y + (Math.random() - 0.5) * 7);
      g2.stroke();
    }
    this._paper = this.ctx.createPattern(c, 'repeat');
    return this._paper;
  };

  Visualizer.prototype.drawStars = function (amp) {
    var ctx = this.ctx, w = this.w, h = this.h;
    ctx.save();
    ctx.globalCompositeOperation = 'lighter';
    for (var i = 0; i < this.stars.length; i++) {
      var s = this.stars[i];
      var tw = 0.4 + 0.6 * (0.5 + 0.5 * Math.sin(this.t * s.sp * 1.6 + s.p));
      ctx.globalAlpha = tw * 0.5 * amp;
      ctx.fillStyle = '#d6ecff';
      ctx.beginPath();
      ctx.arc(s.x * w, s.y * h, s.r, 0, TAU);
      ctx.fill();
    }
    ctx.restore();
  };

  Visualizer.prototype.spawn = function (n) {
    var rgb = this.colorOf(n.track), g = this.g;
    var p = {
      n: n, life: 0, max: 1.4,
      x: g.playX, y: g.y(n.midi),
      ang: 0, r: 0,
      rgb: rgb,
      size: 0.6 + n.vel * 0.9
    };
    if (this.themeId === 'orbit') {
      var o = Orbit(this);
      p.ang = o.th(n.t0);
      p.r = o.r(n.midi);
    }
    this.pulses.push(p);
    if (this.pulses.length > 96) this.pulses.shift();
  };

  Visualizer.prototype.tickPulses = function (dt) {
    var t = this.time, lt = this.lastTime;
    if (t < lt - 0.15 || t > lt + 1.5) { this.lastTime = t; return; }
    if (t > lt && this.notes.length) {
      var lo = this.idx(lt), hi = this.idx(t), count = 0;
      for (var i = lo; i < hi && count < 26; i++) {
        if (this.muted[this.notes[i].track]) continue;
        this.spawn(this.notes[i]);
        count++;
      }
    }
    this.lastTime = t;
  };

  Visualizer.prototype.frame = function (now) {
    var dt = this.lastNow ? Math.min(0.05, (now - this.lastNow) / 1000) : 0.016;
    this.lastNow = now;
    this.t += dt;
    this.g = this.geom();

    var act = 0;
    var r0 = this.range(0.001);
    for (var i = r0[0]; i < r0[1]; i++) {
      var n = this.notes[i];
      if (n.t0 <= this.time && n.t1 >= this.time) act++;
    }
    this.energy += (clamp(act / 8, 0, 1) - this.energy) * Math.min(1, dt * 3.4);

    this.tickPulses(dt);

    var R = RENDER[this.themeId] || RENDER.aurora;
    var ctx = this.ctx;
    ctx.setTransform(this.dpr, 0, 0, this.dpr, 0, 0);
    ctx.globalAlpha = 1;
    ctx.globalCompositeOperation = 'source-over';

    R.bg(this, dt);
    R.notes(this, dt);
    R.fx(this, dt);

    if (this.transT >= 0) {
      this.transT += dt;
      var ph = 0.34, total = 0.92;
      var col = this.theme().veil;
      var a = 0;
      if (this.transT < ph) a = this.transT / ph;
      else if (this.transT < ph + 0.05) {
        if (this.pendingTheme) {
          this.themeId = this.pendingTheme;
          this.pendingTheme = null;
          this._colors = {};
          this.parts.length = 0;
          this.pulses.length = 0;
          col = this.theme().veil;
        }
        a = 1;
      } else a = Math.max(0, 1 - (this.transT - ph - 0.05) / (total - ph - 0.05));
      if (a > 0) {
        ctx.globalAlpha = clamp(a, 0, 1);
        ctx.fillStyle = col;
        ctx.fillRect(0, 0, this.w, this.h);
        ctx.globalAlpha = 1;
      }
      if (this.transT > total) this.transT = -1;
    }

    ctx.globalCompositeOperation = 'source-over';
  };

  /* ───────────────────────── 极光 ───────────────────────── */
  var aurora = {
    bg: function (v) {
      var ctx = v.ctx, w = v.w, h = v.h;
      var g = ctx.createLinearGradient(0, 0, w * 0.4, h);
      g.addColorStop(0, '#02040a');
      g.addColorStop(0.45, '#04121a');
      g.addColorStop(1, '#01060b');
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, w, h);

      var rg = ctx.createRadialGradient(w * 0.62, h * 1.05, 0, w * 0.62, h * 1.05, h * 0.95);
      rg.addColorStop(0, rgba([40, 220, 186], 0.13 + v.energy * 0.10));
      rg.addColorStop(0.45, rgba([24, 110, 140], 0.045));
      rg.addColorStop(1, 'rgba(0,0,0,0)');
      ctx.fillStyle = rg;
      ctx.fillRect(0, 0, w, h);

      var L = v.auroraLayer();
      var lc = L.ctx, s = L.s;
      lc.setTransform(1, 0, 0, 1, 0, 0);
      lc.clearRect(0, 0, L.canvas.width, L.canvas.height);
      lc.setTransform(s, 0, 0, s, 0, 0);
      lc.globalCompositeOperation = 'lighter';
      lc.lineCap = 'round';
      for (var i = 0; i < 3; i++) {
        var base = h * (0.30 + i * 0.115);
        var amp = h * (0.05 + 0.026 * i) * (1 + v.energy * 0.55);
        var col = i === 0 ? [66, 240, 200] : i === 1 ? [108, 148, 255] : [92, 250, 214];
        for (var pass = 0; pass < 6; pass++) {
          lc.beginPath();
          for (var x = -60; x <= w + 60; x += 26) {
            var p = x / w;
            var y = base
              + Math.sin(p * 2.9 + v.t * 0.21 + i * 1.9) * amp
              + Math.sin(p * 7.3 - v.t * 0.36 + i * 0.7) * amp * 0.26;
            if (x === -60) lc.moveTo(x, y); else lc.lineTo(x, y);
          }
          lc.lineWidth = [150, 104, 70, 44, 26, 12][pass];
          lc.strokeStyle = rgba(col, [0.026, 0.032, 0.038, 0.044, 0.052, 0.062][pass] * (0.75 + v.energy * 0.9));
          lc.stroke();
        }
      }
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      ctx.imageSmoothingEnabled = true;
      if ('filter' in ctx) ctx.filter = 'blur(6px)';
      ctx.drawImage(L.canvas, 0, 0, w, h);
      if ('filter' in ctx) ctx.filter = 'none';
      ctx.restore();
      v.drawStars(0.5 + v.energy * 0.45);
      v.bed('rgba(150,220,235,1)', 0.045);
    },

    notes: function (v) {
      var ctx = v.ctx, g = v.g, w = g.fieldW;
      var r = v.range();
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      for (var i = r[0]; i < r[1]; i++) {
        var n = v.notes[i];
        var f = v.fade(n);
        if (f <= 0) continue;
        var x0 = g.x(n.t0), x1 = g.x(n.t1);
        if (x1 < -60 || x0 > w + 10) continue;
        var y = g.y(n.midi);
        var rgb = v.colorOf(n.track);
        var hgt = 4 + n.vel * 7;
        var wid = Math.max(hgt, Math.min(x1, w + 6) - x0);
        var a = (0.20 + n.vel * 0.62) * f * v.approach(n);
        if (v.muted[n.track]) a *= 0.1;

        var sp = v.glow(rgb);
        var gw = wid + hgt * 3 + 14, gh = hgt * 5 + 14;
        ctx.globalAlpha = Math.min(1, a * 0.5);
        ctx.drawImage(sp, x0 - gw * 0.06, y - gh / 2, gw, gh);

        ctx.globalAlpha = Math.min(1, a);
        ctx.fillStyle = rgba(rgb, 1);
        roundBox(ctx, x0, y - hgt / 2, wid, hgt, Math.min(2.6, hgt * 0.34));
        ctx.fill();

        var s = 24 + n.vel * 70;
        ctx.globalAlpha = Math.min(1, a * 0.5);
        ctx.drawImage(sp, x0 - s / 2, y - s / 2, s, s);
      }
      ctx.restore();
    },

    fx: function (v, dt) {
      var ctx = v.ctx, g = v.g, h = v.h;
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';

      var lg = ctx.createLinearGradient(g.playX - 34, 0, g.playX + 34, 0);
      lg.addColorStop(0, 'rgba(120,240,220,0)');
      lg.addColorStop(0.34, rgba([120, 245, 220], 0.04 + v.energy * 0.05));
      lg.addColorStop(0.5, rgba([120, 245, 220], 0.05 + v.energy * 0.07));
      lg.addColorStop(0.68, rgba([120, 245, 220], 0.03 + v.energy * 0.04));
      lg.addColorStop(1, 'rgba(120,240,220,0)');
      ctx.fillStyle = lg;
      ctx.fillRect(g.playX - 34, 0, 68, h);

      var vg = ctx.createLinearGradient(0, 0, 0, h);
      vg.addColorStop(0, rgba([180, 255, 238], 0));
      vg.addColorStop(0.2, rgba([180, 255, 238], 0.22 + v.energy * 0.16));
      vg.addColorStop(0.8, rgba([180, 255, 238], 0.22 + v.energy * 0.16));
      vg.addColorStop(1, rgba([180, 255, 238], 0));
      ctx.fillStyle = vg;
      ctx.fillRect(g.playX - 0.5, 0, 1, h);

      for (var i = v.pulses.length - 1; i >= 0; i--) {
        var p = v.pulses[i];
        p.life += dt;
        var k = p.life / p.max;
        if (k >= 1) { v.pulses.splice(i, 1); continue; }
        var rad = 6 + k * 80 * p.size;
        ctx.globalAlpha = (1 - k) * (1 - k) * 0.5;
        ctx.strokeStyle = rgba(p.rgb, 1);
        ctx.lineWidth = 1.3 * (1 - k);
        ctx.beginPath();
        ctx.ellipse(p.x, p.y, rad, rad * 0.4, 0, 0, TAU);
        ctx.stroke();
      }
      ctx.restore();
    }
  };

  /* ───────────────────────── 水墨 ───────────────────────── */
  var ink = {
    bg: function (v) {
      var ctx = v.ctx, w = v.w, h = v.h;
      var g = ctx.createLinearGradient(0, 0, w * 0.6, h);
      g.addColorStop(0, '#faf5ea');
      g.addColorStop(0.5, '#f4ecdd');
      g.addColorStop(1, '#e9dfc9');
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, w, h);

      var vg = ctx.createRadialGradient(w * 0.46, h * 0.44, Math.min(w, h) * 0.28, w * 0.46, h * 0.44, Math.max(w, h) * 0.78);
      vg.addColorStop(0, 'rgba(118,98,68,0)');
      vg.addColorStop(1, 'rgba(118,98,68,0.07)');
      ctx.fillStyle = vg;
      ctx.fillRect(0, 0, w, h);

      ctx.globalAlpha = 0.5;
      ctx.fillStyle = v.paper();
      ctx.fillRect(0, 0, w, h);
      ctx.globalAlpha = 1;

      for (var i = 0; i < 3; i++) {
        var cx = w * (0.2 + i * 0.28) + Math.sin(v.t * 0.1 + i * 2) * w * 0.05;
        var cy = h * (0.28 + i * 0.22) + Math.cos(v.t * 0.08 + i) * h * 0.05;
        var rad = Math.min(w, h) * (0.4 + i * 0.09);
        var rg = ctx.createRadialGradient(cx, cy, 0, cx, cy, rad);
        rg.addColorStop(0, 'rgba(88,76,58,0.035)');
        rg.addColorStop(1, 'rgba(88,76,58,0)');
        ctx.fillStyle = rg;
        ctx.fillRect(0, 0, w, h);
      }
      v.bed('rgba(70,58,42,1)', 0.05);
    },

    notes: function (v) {
      var ctx = v.ctx, g = v.g, w = g.fieldW;
      var r = v.range();
      ctx.save();
      ctx.globalCompositeOperation = 'multiply';
      for (var i = r[0]; i < r[1]; i++) {
        var n = v.notes[i];
        var f = v.fade(n);
        if (f <= 0) continue;
        var x0 = g.x(n.t0), x1 = g.x(n.t1);
        if (x1 < -60 || x0 > w + 10) continue;
        var y = g.y(n.midi);
        var rgb = v.colorOf(n.track);
        var hgt = 4.5 + n.vel * 6;
        var wid = Math.max(hgt, Math.min(x1, w + 6) - x0);
        var a = (0.58 + n.vel * 0.38) * f * v.approach(n);
        if (v.muted[n.track]) a *= 0.16;

        ctx.globalAlpha = Math.min(1, a * 0.18);
        ctx.drawImage(v.blob(rgb), x0 - wid * 0.1, y - hgt * 1.9, wid * 1.2, hgt * 3.8);

        ctx.globalAlpha = Math.min(1, a);
        ctx.fillStyle = rgba(rgb, 1);
        roundBox(ctx, x0, y - hgt / 2, wid, hgt, Math.min(2.4, hgt * 0.32));
        ctx.fill();
      }
      ctx.restore();
    },

    fx: function (v, dt) {
      var ctx = v.ctx, g = v.g, h = v.h;
      var acc = hexToRgb('#a8452f');

      ctx.save();
      ctx.globalCompositeOperation = 'multiply';
      for (var i = v.pulses.length - 1; i >= 0; i--) {
        var p = v.pulses[i];
        p.life += dt;
        var k = p.life / p.max;
        if (k >= 1) { v.pulses.splice(i, 1); continue; }
        var rad = 5 + k * 64 * p.size;
        ctx.globalAlpha = (1 - k) * 0.24;
        ctx.strokeStyle = rgba(acc, 1);
        ctx.lineWidth = 1.1 * (1 - k) + 0.3;
        ctx.beginPath();
        ctx.ellipse(p.x, p.y, rad, rad * 0.52, 0, 0, TAU);
        ctx.stroke();
      }
      ctx.restore();

      var lg = ctx.createLinearGradient(0, 0, 0, h);
      lg.addColorStop(0, 'rgba(168,69,47,0)');
      lg.addColorStop(0.14, 'rgba(168,69,47,0.38)');
      lg.addColorStop(0.86, 'rgba(168,69,47,0.38)');
      lg.addColorStop(1, 'rgba(168,69,47,0)');
      ctx.fillStyle = lg;
      ctx.fillRect(g.playX - 0.6, 0, 1.2, h);

      ctx.fillStyle = 'rgba(168,69,47,' + (0.5 + v.energy * 0.3) + ')';
      ctx.fillRect(g.playX - 4, h * 0.072, 8, 8);
    }
  };

  /* ───────────────────────── 星轨 ───────────────────────── */
  var orbit = {
    bg: function (v) {
      var ctx = v.ctx, w = v.w, h = v.h, o = Orbit(v);
      var rg = ctx.createRadialGradient(o.cx, o.cy, 0, o.cx, o.cy, Math.max(w, h) * 0.85);
      rg.addColorStop(0, '#0a0b1b');
      rg.addColorStop(0.28, '#080916');
      rg.addColorStop(0.6, '#05050f');
      rg.addColorStop(1, '#020208');
      ctx.fillStyle = rg;
      ctx.fillRect(0, 0, w, h);

      v.drawStars(0.55 + v.energy * 0.4);

      ctx.save();
      ctx.lineWidth = 1;
      for (var i = 0; i <= 6; i++) {
        var rad = o.rMin + (o.rMax - o.rMin) * (i / 6);
        ctx.strokeStyle = rgba([190, 205, 235], i === 6 ? 0.10 : 0.045);
        ctx.beginPath();
        ctx.arc(o.cx, o.cy, rad, 0, TAU);
        ctx.stroke();
      }
      for (i = 0; i < 48; i++) {
        var a = (i / 48) * TAU - Math.PI / 2;
        var r1 = o.rMax + 7, r2 = o.rMax + (i % 4 === 0 ? 19 : 12);
        ctx.strokeStyle = rgba([230, 196, 138], i % 4 === 0 ? 0.18 : 0.06);
        ctx.beginPath();
        ctx.moveTo(o.cx + Math.cos(a) * r1, o.cy + Math.sin(a) * r1);
        ctx.lineTo(o.cx + Math.cos(a) * r2, o.cy + Math.sin(a) * r2);
        ctx.stroke();
      }
      ctx.restore();
    },

    notes: function (v) {
      var ctx = v.ctx, o = Orbit(v);
      var r = v.range(o.period + 1);
      ctx.save();
      ctx.lineCap = 'round';
      ctx.globalCompositeOperation = 'lighter';
      for (var i = r[0]; i < r[1]; i++) {
        var n = v.notes[i];
        var f = v.fade(n);
        if (f <= 0) continue;
        var rad = o.r(n.midi);
        var a0 = o.th(n.t0), a1 = o.th(n.t1);
        if (a1 - a0 < 0.014) a1 = a0 + 0.014;
        if (a1 - a0 > 0.6) a1 = a0 + 0.6;
        var rgb = v.colorOf(n.track);
        var al = (0.18 + n.vel * 0.58) * f;
        if (v.muted[n.track]) al *= 0.10;

        ctx.globalAlpha = Math.min(1, al * 0.45);
        ctx.strokeStyle = rgba(rgb, 1);
        ctx.lineWidth = 5 + n.vel * 9;
        ctx.beginPath();
        ctx.arc(o.cx, o.cy, rad, a0, a1);
        ctx.stroke();

        ctx.globalAlpha = Math.min(1, al);
        ctx.lineWidth = 0.9 + n.vel * 3.0;
        ctx.strokeStyle = rgba(rgb, 1);
        ctx.beginPath();
        ctx.arc(o.cx, o.cy, rad, a0, a1);
        ctx.stroke();

        var sp = v.glow(rgb);
        var s = 22 + n.vel * 68;
        var px = o.cx + Math.cos(a0) * rad, py = o.cy + Math.sin(a0) * rad;
        ctx.globalAlpha = Math.min(1, al * 0.9);
        ctx.drawImage(sp, px - s / 2, py - s / 2, s, s);

        var sq = 3 + n.vel * 4.5;
        ctx.globalAlpha = Math.min(1, al);
        ctx.fillStyle = rgba(rgb, 1);
        roundBox(ctx, px - sq / 2, py - sq / 2, sq, sq, Math.min(2, sq * 0.34));
        ctx.fill();
      }
      ctx.restore();
    },

    fx: function (v, dt) {
      var ctx = v.ctx, o = Orbit(v);
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';

      var ca = -Math.PI / 2;
      var x1 = o.cx + Math.cos(ca) * o.rMin * 0.55, y1 = o.cy + Math.sin(ca) * o.rMin * 0.55;
      var x2 = o.cx + Math.cos(ca) * (o.rMax + 16), y2 = o.cy + Math.sin(ca) * (o.rMax + 16);
      var lg = ctx.createLinearGradient(x1, y1, x2, y2);
      lg.addColorStop(0, rgba([230, 196, 138], 0.04));
      lg.addColorStop(0.62, rgba([230, 196, 138], 0.30 + v.energy * 0.3));
      lg.addColorStop(1, rgba([255, 235, 200], 0.6 + v.energy * 0.35));
      ctx.strokeStyle = lg;
      ctx.lineWidth = 1.1;
      ctx.beginPath();
      ctx.moveTo(x1, y1);
      ctx.lineTo(x2, y2);
      ctx.stroke();

      ctx.fillStyle = rgba([255, 242, 214], 0.9);
      ctx.beginPath();
      ctx.arc(x2, y2, 2.4 + v.energy * 2, 0, TAU);
      ctx.fill();

      var cg = ctx.createRadialGradient(o.cx, o.cy, 0, o.cx, o.cy, o.rMin * 0.9);
      cg.addColorStop(0, rgba([255, 238, 205], 0.16 + v.energy * 0.22));
      cg.addColorStop(0.45, rgba([230, 196, 138], 0.05));
      cg.addColorStop(1, 'rgba(0,0,0,0)');
      ctx.fillStyle = cg;
      ctx.beginPath();
      ctx.arc(o.cx, o.cy, o.rMin * 0.9, 0, TAU);
      ctx.fill();

      for (var i = v.pulses.length - 1; i >= 0; i--) {
        var p = v.pulses[i];
        p.life += dt;
        var k = p.life / p.max;
        if (k >= 1) { v.pulses.splice(i, 1); continue; }
        var rr2 = p.r + k * 28 * p.size;
        ctx.globalAlpha = (1 - k) * (1 - k) * 0.62;
        ctx.strokeStyle = rgba(p.rgb, 1);
        ctx.lineWidth = 1.2 * (1 - k);
        ctx.beginPath();
        ctx.arc(o.cx, o.cy, rr2, p.ang - 0.11, p.ang + 0.11);
        ctx.stroke();
      }
      ctx.restore();
    }
  };

  /* ───────────────────────── 余烬 ───────────────────────── */
  var ember = {
    bg: function (v) {
      var ctx = v.ctx, w = v.w, h = v.h;
      var g = ctx.createLinearGradient(0, 0, 0, h);
      g.addColorStop(0, '#090403');
      g.addColorStop(0.5, '#170b06');
      g.addColorStop(1, '#0a0503');
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, w, h);

      var rg = ctx.createRadialGradient(w * 0.42, h * 1.08, 0, w * 0.42, h * 1.08, h * 1.05);
      rg.addColorStop(0, rgba([255, 128, 60], 0.20 + v.energy * 0.13));
      rg.addColorStop(0.42, rgba([160, 58, 24], 0.06));
      rg.addColorStop(1, 'rgba(0,0,0,0)');
      ctx.fillStyle = rg;
      ctx.fillRect(0, 0, w, h);

      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      for (var i = 0; i < 4; i++) {
        var x = w * (0.14 + i * 0.22) + Math.sin(v.t * 0.17 + i * 1.4) * w * 0.045;
        var sw = w * 0.17;
        var sg = ctx.createLinearGradient(x - sw, 0, x + sw, 0);
        sg.addColorStop(0, 'rgba(255,120,50,0)');
        sg.addColorStop(0.5, rgba([255, 130, 60], 0.024 + v.energy * 0.02));
        sg.addColorStop(1, 'rgba(255,120,50,0)');
        ctx.fillStyle = sg;
        ctx.fillRect(x - sw, h * 0.1, sw * 2, h * 0.9);
      }
      var floor = ctx.createLinearGradient(0, h * 0.955, 0, h);
      floor.addColorStop(0, rgba([255, 140, 70], 0));
      floor.addColorStop(1, rgba([255, 150, 80], 0.15 + v.energy * 0.1));
      ctx.fillStyle = floor;
      ctx.fillRect(0, h * 0.955, w, h * 0.045);
      ctx.restore();
      v.bed('rgba(255,170,110,1)', 0.04);
    },

    notes: function (v) {
      var ctx = v.ctx, g = v.g, w = g.fieldW;
      var r = v.range();
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      for (var i = r[0]; i < r[1]; i++) {
        var n = v.notes[i];
        var f = v.fade(n);
        if (f <= 0) continue;
        var x = g.x(n.t0);
        if (x < -60 || x > w + 10) continue;
        var y = g.y(n.midi);
        var rgb = v.colorOf(n.track);
        var flick = 0.76 + 0.24 * Math.sin(v.t * 6.2 + n.midi * 0.7 + n.t0 * 3.1);
        var a = (0.27 + n.vel * 0.70) * f * v.approach(n) * flick;
        if (v.muted[n.track]) a *= 0.1;

        var st = v.streak(rgb);
        var hh = Math.max(4, g.bot + (g.h - g.bot) * 0.14 - y);
        ctx.globalAlpha = Math.min(1, a * 0.5);
        ctx.drawImage(st, x - 1.1, y, 2.2, hh);

        var sp = v.glow(rgb);
        var s = 18 + n.vel * 58;
        ctx.globalAlpha = Math.min(1, a);
        ctx.drawImage(sp, x - s / 2, y - s / 2, s, s);

        var sq = 3.6 + n.vel * 5.4;
        ctx.globalAlpha = Math.min(1, a);
        ctx.fillStyle = rgba(rgb, 1);
        roundBox(ctx, x - sq / 2, y - sq / 2, sq, sq, Math.min(2.2, sq * 0.34));
        ctx.fill();

        ctx.globalAlpha = Math.min(1, a * 0.85);
        ctx.fillStyle = rgba([255, 240, 216], 1);
        roundBox(ctx, x - sq / 2 + 0.9, y - sq / 2 + 0.9, sq * 0.4, sq * 0.4, 1);
        ctx.fill();
      }
      ctx.restore();
    },

    fx: function (v, dt) {
      var ctx = v.ctx, g = v.g, h = v.h;
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';

      var lg = ctx.createLinearGradient(g.playX - 26, 0, g.playX + 26, 0);
      lg.addColorStop(0, 'rgba(255,140,70,0)');
      lg.addColorStop(0.42, rgba([255, 150, 80], 0.05 + v.energy * 0.06));
      lg.addColorStop(0.58, rgba([255, 150, 80], 0.04 + v.energy * 0.05));
      lg.addColorStop(1, 'rgba(255,140,70,0)');
      ctx.fillStyle = lg;
      ctx.fillRect(g.playX - 26, 0, 52, h);

      var vg = ctx.createLinearGradient(0, h * 0.08, 0, h * 0.92);
      vg.addColorStop(0, rgba([255, 200, 150], 0));
      vg.addColorStop(0.5, rgba([255, 200, 150], 0.24 + v.energy * 0.2));
      vg.addColorStop(1, rgba([255, 200, 150], 0));
      ctx.fillStyle = vg;
      ctx.fillRect(g.playX - 0.5, h * 0.08, 1, h * 0.84);

      for (var i = v.pulses.length - 1; i >= 0; i--) {
        var p = v.pulses[i];
        if (p.life === 0) {
          for (var k = 0; k < 6; k++) {
            v.parts.push({
              x: p.x + (Math.random() - 0.5) * 14,
              y: p.y + (Math.random() - 0.5) * 10,
              vx: (Math.random() - 0.5) * 20,
              vy: -16 - Math.random() * 44,
              life: 0,
              max: 1.4 + Math.random() * 1.6,
              size: 2 + Math.random() * 6,
              rgb: p.rgb
            });
          }
        }
        p.life += dt;
        if (p.life / p.max >= 1) v.pulses.splice(i, 1);
      }

      if (v.parts.length > 220) v.parts.splice(0, v.parts.length - 220);
      for (i = v.parts.length - 1; i >= 0; i--) {
        var e = v.parts[i];
        e.life += dt;
        if (e.life >= e.max) { v.parts.splice(i, 1); continue; }
        e.vy -= 6 * dt;
        e.x += (e.vx + Math.sin(v.t * 1.6 + e.y * 0.02) * 12) * dt;
        e.y += e.vy * dt;
        var kk = e.life / e.max;
        var sp = v.glow(e.rgb);
        var s = e.size * (1 + kk * 0.7);
        ctx.globalAlpha = (1 - kk) * (1 - kk) * 0.85;
        ctx.drawImage(sp, e.x - s, e.y - s, s * 2, s * 2);
      }
      ctx.restore();
    }
  };

  /* ───────────────────────── 潮汐 ───────────────────────── */
  var tide = {
    bg: function (v) {
      var ctx = v.ctx, w = v.w, h = v.h;
      var g = ctx.createLinearGradient(0, 0, 0, h);
      g.addColorStop(0, '#082631');
      g.addColorStop(0.32, '#05202b');
      g.addColorStop(0.7, '#031119');
      g.addColorStop(1, '#01080c');
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, w, h);

      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      for (var i = 0; i < 3; i++) {
        var x = w * (0.22 + i * 0.24) + Math.sin(v.t * 0.08 + i * 2) * w * 0.045;
        var sw = w * (0.09 + i * 0.028);
        var sg = ctx.createLinearGradient(x - sw, 0, x + sw, h * 0.74);
        sg.addColorStop(0, 'rgba(120,230,230,0)');
        sg.addColorStop(0.5, rgba([110, 220, 225], 0.032 + v.energy * 0.03));
        sg.addColorStop(1, 'rgba(120,230,230,0)');
        ctx.fillStyle = sg;
        ctx.beginPath();
        ctx.moveTo(x - sw, 0);
        ctx.lineTo(x + sw, 0);
        ctx.lineTo(x + sw * 2.6, h * 0.82);
        ctx.lineTo(x - sw * 2.2, h * 0.82);
        ctx.closePath();
        ctx.fill();
      }
      for (i = 0; i < 5; i++) {
        var yy = h * (0.1 + i * 0.075);
        ctx.beginPath();
        for (var x2 = -40; x2 <= w + 40; x2 += 30) {
          var y2 = yy + Math.sin(x2 * 0.008 + v.t * 0.5 + i) * 8 + Math.sin(x2 * 0.02 - v.t * 0.3 + i * 2) * 3;
          if (x2 === -40) ctx.moveTo(x2, y2); else ctx.lineTo(x2, y2);
        }
        ctx.lineWidth = 26;
        ctx.strokeStyle = rgba([130, 235, 235], 0.013);
        ctx.stroke();
      }
      for (i = 0; i < 30; i++) {
        var sx = ((i * 137.5 + v.t * 6 * (0.4 + (i % 5) * 0.15)) % (w + 80)) - 40;
        var sy = ((i * 91.7 + v.t * 11 * (0.3 + (i % 3) * 0.2)) % (h * 0.85));
        ctx.globalAlpha = 0.12 + 0.1 * Math.sin(v.t + i);
        ctx.fillStyle = '#9ff0e8';
        ctx.beginPath();
        ctx.arc(sx, sy, 0.8 + (i % 3) * 0.5, 0, TAU);
        ctx.fill();
      }
      ctx.restore();
      v.bed('rgba(150,240,235,1)', 0.04);
    },

    notes: function (v) {
      var ctx = v.ctx, g = v.g, w = g.fieldW;
      var r = v.range();
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';
      for (var i = r[0]; i < r[1]; i++) {
        var n = v.notes[i];
        var f = v.fade(n);
        if (f <= 0) continue;
        var x0 = g.x(n.t0), x1 = g.x(n.t1);
        if (x1 < -60 || x0 > w + 10) continue;
        var sway = Math.sin(v.t * 0.8 + n.midi * 0.31) * 9;
        var y = g.y(n.midi) + sway;
        var rgb = v.colorOf(n.track);
        var hgt = 4 + n.vel * 6;
        var wid = Math.max(hgt, Math.min(x1, w + 6) - x0);
        var a = (0.16 + n.vel * 0.52) * f * v.approach(n);
        if (v.muted[n.track]) a *= 0.1;

        var wg = ctx.createLinearGradient(x0, y, x0 + wid, y);
        wg.addColorStop(0, rgba(rgb, a * 0.45));
        wg.addColorStop(1, rgba(rgb, 0));
        ctx.globalAlpha = 1;
        ctx.fillStyle = wg;
        roundBox(ctx, x0 + hgt * 0.5, y - hgt * 0.3, wid, hgt * 0.6, hgt * 0.3);
        ctx.fill();

        var sp = v.glow(rgb);
        var gw = wid + hgt * 3 + 12, gh = hgt * 5 + 12;
        ctx.globalAlpha = Math.min(1, a * 0.45);
        ctx.drawImage(sp, x0 - gw * 0.06, y - gh / 2, gw, gh);

        ctx.globalAlpha = Math.min(1, a);
        ctx.fillStyle = rgba(rgb, 1);
        roundBox(ctx, x0, y - hgt / 2, wid, hgt, Math.min(2.6, hgt * 0.34));
        ctx.fill();
        ctx.globalAlpha = 1;
      }
      ctx.restore();
    },

    fx: function (v, dt) {
      var ctx = v.ctx, g = v.g, w = g.fieldW, h = v.h;
      ctx.save();
      ctx.globalCompositeOperation = 'lighter';

      var lg = ctx.createLinearGradient(g.playX - 44, 0, g.playX + 16, 0);
      lg.addColorStop(0, 'rgba(120,230,230,0)');
      lg.addColorStop(0.55, rgba([120, 235, 228], 0.04 + v.energy * 0.05));
      lg.addColorStop(0.8, rgba([190, 255, 245], 0.08 + v.energy * 0.07));
      lg.addColorStop(1, 'rgba(120,230,230,0)');
      ctx.fillStyle = lg;
      ctx.fillRect(g.playX - 44, 0, 60, h);

      var vg = ctx.createLinearGradient(0, 0, 0, h);
      vg.addColorStop(0, rgba([190, 255, 245], 0));
      vg.addColorStop(0.22, rgba([190, 255, 245], 0.18 + v.energy * 0.14));
      vg.addColorStop(0.78, rgba([190, 255, 245], 0.18 + v.energy * 0.14));
      vg.addColorStop(1, rgba([190, 255, 245], 0));
      ctx.fillStyle = vg;
      ctx.fillRect(g.playX - 0.5, 0, 1, h);

      for (var i = v.pulses.length - 1; i >= 0; i--) {
        var p = v.pulses[i];
        p.life += dt;
        var k = p.life / p.max;
        if (k >= 1) { v.pulses.splice(i, 1); continue; }
        var rad = 4 + k * 58 * p.size;
        ctx.globalAlpha = (1 - k) * (1 - k) * 0.28;
        ctx.strokeStyle = rgba(p.rgb, 1);
        ctx.lineWidth = 1.1 * (1 - k);
        ctx.beginPath();
        ctx.ellipse(p.x, p.y, rad, rad * 0.72, 0, 0, TAU);
        ctx.stroke();
      }

      if (v.parts.length > 110) v.parts.splice(0, v.parts.length - 110);
      for (i = v.parts.length - 1; i >= 0; i--) {
        var e = v.parts[i];
        e.life += dt;
        if (e.life >= e.max) { v.parts.splice(i, 1); continue; }
        e.y += e.vy * dt;
        e.x += Math.sin(v.t * 0.9 + e.y * 0.014) * 16 * dt;
        var kk = e.life / e.max;
        ctx.globalAlpha = Math.sin(kk * Math.PI) * 0.32;
        ctx.fillStyle = rgba(e.rgb, 1);
        ctx.beginPath();
        ctx.arc(e.x, e.y, e.size * 0.5, 0, TAU);
        ctx.fill();
      }
      if (Math.random() < 0.3 && v.parts.length < 110) {
        v.parts.push({
          x: Math.random() * w, y: h * (0.4 + Math.random() * 0.55),
          vy: -4 - Math.random() * 10, life: 0, max: 5 + Math.random() * 5,
          size: 1 + Math.random() * 1.6,
          rgb: hexToRgb('#8ff0e4')
        });
      }
      ctx.restore();
    }
  };

  var RENDER = { aurora: aurora, ink: ink, orbit: orbit, ember: ember, tide: tide };

  global.LumenVisualizer = Visualizer;
})(window);
