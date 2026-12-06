/* 流明 LUMEN — Standard MIDI File 解析器
 * 只做播放器需要的部分：节拍映射、音符配对、轨道拆分。
 * 无外部依赖，可在 file:// 下直接运行。 */
(function (global) {
  'use strict';

  var GM = ['Acoustic Grand Piano', 'Bright Acoustic', 'Electric Grand', 'Honky-tonk', 'Electric Piano 1', 'Electric Piano 2', 'Harpsichord', 'Clavinet',
    'Celesta', 'Glockenspiel', 'Music Box', 'Vibraphone', 'Marimba', 'Xylophone', 'Tubular Bells', 'Dulcimer',
    'Drawbar Organ', 'Percussive Organ', 'Rock Organ', 'Church Organ', 'Reed Organ', 'Accordion', 'Harmonica', 'Tango Accordion',
    'Acoustic Guitar (nylon)', 'Acoustic Guitar (steel)', 'Electric Guitar (jazz)', 'Electric Guitar (clean)', 'Electric Guitar (muted)', 'Overdriven Guitar', 'Distortion Guitar', 'Guitar Harmonics',
    'Acoustic Bass', 'Electric Bass (finger)', 'Electric Bass (pick)', 'Fretless Bass', 'Slap Bass 1', 'Slap Bass 2', 'Synth Bass 1', 'Synth Bass 2',
    'Violin', 'Viola', 'Cello', 'Contrabass', 'Tremolo Strings', 'Pizzicato Strings', 'Orchestral Harp', 'Timpani',
    'String Ensemble 1', 'String Ensemble 2', 'Synth Strings 1', 'Synth Strings 2', 'Choir Aahs', 'Voice Oohs', 'Synth Voice', 'Orchestra Hit',
    'Trumpet', 'Trombone', 'Tuba', 'Muted Trumpet', 'French Horn', 'Brass Section', 'Synth Brass 1', 'Synth Brass 2',
    'Soprano Sax', 'Alto Sax', 'Tenor Sax', 'Baritone Sax', 'Oboe', 'English Horn', 'Bassoon', 'Clarinet',
    'Piccolo', 'Flute', 'Recorder', 'Pan Flute', 'Blown Bottle', 'Shakuhachi', 'Whistle', 'Ocarina',
    'Lead 1 (square)', 'Lead 2 (sawtooth)', 'Lead 3 (calliope)', 'Lead 4 (chiff)', 'Lead 5 (charang)', 'Lead 6 (voice)', 'Lead 7 (fifths)', 'Lead 8 (bass + lead)',
    'Pad 1 (new age)', 'Pad 2 (warm)', 'Pad 3 (polysynth)', 'Pad 4 (choir)', 'Pad 5 (bowed)', 'Pad 6 (metallic)', 'Pad 7 (halo)', 'Pad 8 (sweep)',
    'FX 1 (rain)', 'FX 2 (soundtrack)', 'FX 3 (crystal)', 'FX 4 (atmosphere)', 'FX 5 (brightness)', 'FX 6 (goblins)', 'FX 7 (echoes)', 'FX 8 (sci-fi)',
    'Sitar', 'Banjo', 'Shamisen', 'Koto', 'Kalimba', 'Bagpipe', 'Fiddle', 'Shanai',
    'Tinkle Bell', 'Agogo', 'Steel Drums', 'Woodblock', 'Taiko Drum', 'Melodic Tom', 'Synth Drum', 'Reverse Cymbal',
    'Guitar Fret Noise', 'Breath Noise', 'Seashore', 'Bird Tweet', 'Telephone Ring', 'Helicopter', 'Applause', 'Gunshot'];

  function str(bytes, a, b) {
    var s = '';
    for (var i = a; i < b; i++) s += String.fromCharCode(bytes[i]);
    return s;
  }

  function readVar(bytes, p, end) {
    var v = 0, b, n = 0;
    do {
      if (p >= end) throw new Error('MIDI 数据在事件中途截断');
      b = bytes[p++];
      v = v * 128 + (b & 0x7f);
      n++;
    } while ((b & 0x80) && n < 5);
    return [v, p];
  }

  function decodeText(bytes, a, b) {
    var out = '';
    for (var i = a; i < b; i++) {
      var c = bytes[i];
      if (c < 0x80) out += String.fromCharCode(c);
      else if (c >= 0xc0 && c < 0xe0) { out += String.fromCharCode(((c & 0x1f) << 6) | (bytes[++i] & 0x3f)); }
      else if (c >= 0xe0) {
        out += String.fromCharCode(((c & 0x0f) << 12) | ((bytes[++i] & 0x3f) << 6) | (bytes[++i] & 0x3f));
      }
    }
    return out.replace(/\u0000/g, '').trim();
  }

  /* 解析成 { tick, sec } 分段，用于 tick -> 秒 */
  function tempoMap(tempos, ppq, smpte) {
    var pts = tempos.slice().sort(function (a, b) { return a.tick - b.tick; });
    var segs = [];
    if (!pts.length || pts[0].tick > 0) segs.push({ tick: 0, us: 500000 });
    for (var i = 0; i < pts.length; i++) segs.push(pts[i]);
    // 合并同 tick 的重复事件，保留最后一个
    var clean = [];
    for (i = 0; i < segs.length; i++) {
      var last = clean[clean.length - 1];
      if (last && last.tick === segs[i].tick) clean[clean.length - 1] = segs[i];
      else clean.push(segs[i]);
    }
    var sec = 0;
    for (i = 0; i < clean.length; i++) {
      if (i > 0) {
        var dt = clean[i].tick - clean[i - 1].tick;
        sec += smpte ? dt / (smpte.fps * smpte.tpf) : (dt / ppq) * (clean[i - 1].us / 1e6);
      }
      clean[i].sec = sec;
    }
    return clean;
  }

  /* 生成伪影清理（一）：整轨机械重击
   * 同一音高被以固定短间隔连续猛击、且所有音符时值极短，是补全模型刷同音的典型伪影。
   * 鼓组本来就是短促同音重复，不参与判定。 */
  function stripStutter(tracks) {
    return tracks.filter(function (t) {
      if (t.drums || t.count < 120) return true;
      var dur = 0, freq = {}, maxF = 0;
      for (var i = 0; i < t.notes.length; i++) {
        var n = t.notes[i];
        dur += n.t1 - n.t0;
        var f = (freq[n.midi] = (freq[n.midi] || 0) + 1);
        if (f > maxF) maxF = f;
      }
      var meanDur = dur / t.count;
      var stuck = maxF / t.count;
      return !(meanDur <= 0.06 && stuck >= 0.25);
    });
  }

  /* 生成伪影清理（二）：32 分音符连奏段
   * 连续 12 个以上间隔 ≤ 50ms 的起音，基本只出现在模型补半音阶或刷琶音时。 */
  function stripFastRuns(track) {
    if (track.drums) return;
    var ns = track.notes;
    var out = [];
    var i = 0;
    while (i < ns.length) {
      var j = i;
      while (j + 1 < ns.length && ns[j + 1].t0 - ns[j].t0 <= 0.05) j++;
      var onsets = 1;
      for (var k = i + 1; k <= j; k++) {
        if (ns[k].t0 - ns[k - 1].t0 > 0.0005) onsets++;
      }
      if (onsets < 12) {
        for (k = i; k <= j; k++) out.push(ns[k]);
      }
      i = j + 1;
    }
    track.notes = out;
  }

  function parse(buffer) {
    var bytes = new Uint8Array(buffer);
    var dv = new DataView(buffer);
    if (bytes.length < 14) throw new Error('文件太小，不是 MIDI');
    if (str(bytes, 0, 4) !== 'MThd') throw new Error('缺少 MThd 头，可能不是 .mid 文件');

    var headLen = dv.getUint32(4);
    var format = dv.getUint16(8);
    var ntrks = dv.getUint16(10);
    var division = dv.getUint16(12);

    var ppq = 480, smpte = null;
    if (division & 0x8000) {
      smpte = { fps: 256 - (division >> 8), tpf: division & 0xff };
    } else {
      ppq = division || 480;
    }

    var pos = 8 + headLen;
    var chunks = [];
    while (pos + 8 <= bytes.length && chunks.length < ntrks) {
      var id = str(bytes, pos, pos + 4);
      var len = dv.getUint32(pos + 4);
      var body = pos + 8;
      var end = Math.min(body + len, bytes.length);
      if (id === 'MTrk') chunks.push({ a: body, b: end });
      pos = body + len;
      if (len < 0) break;
    }
    if (!chunks.length) throw new Error('没有找到 MTrk 轨道');

    var tempos = [];
    var rawTracks = [];

    for (var ti = 0; ti < chunks.length; ti++) {
      var a = chunks[ti].a, bEnd = chunks[ti].b;
      var p = a;
      var tick = 0;
      var running = 0;
      var name = '';
      var program = null;
      var chans = {};
      var notes = [];
      var open = {};

      while (p < bEnd) {
        var d = readVar(bytes, p, bEnd);
        tick += d[0];
        p = d[1];
        if (p >= bEnd) break;

        var status = bytes[p];
        if (status < 0x80) {
          if (!running) { p++; continue; }
          status = running;
        } else {
          p++;
          if (status < 0xf0) running = status;
        }

        var hi = status & 0xf0;
        var ch = status & 0x0f;

        if (status === 0xff) {
          var type = bytes[p++];
          var vl = readVar(bytes, p, bEnd);
          var vlen = vl[0], vstart = vl[1];
          p = vstart + vlen;
          if (type === 0x03 && !name) name = decodeText(bytes, vstart, vstart + vlen);
          else if (type === 0x51 && vlen >= 3) {
            tempos.push({ tick: tick, us: (bytes[vstart] << 16) | (bytes[vstart + 1] << 8) | bytes[vstart + 2] });
          }
          continue;
        }
        if (status === 0xf0 || status === 0xf7) {
          var sl = readVar(bytes, p, bEnd);
          p = sl[1] + sl[0];
          continue;
        }

        if (hi === 0x90 || hi === 0x80) {
          var note = bytes[p], vel = bytes[p + 1];
          p += 2;
          var key = ch + ':' + note;
          if (hi === 0x90 && vel > 0) {
            if (!open[key]) open[key] = [];
            open[key].push({ tick: tick, vel: vel });
            chans[ch] = 1;
          } else {
            var stack = open[key];
            if (stack && stack.length) {
              var ev = stack.shift();
              notes.push({ on: ev.tick, off: tick, midi: note, vel: ev.vel, ch: ch });
            }
          }
        } else if (hi === 0xa0 || hi === 0xb0 || hi === 0xe0) {
          p += 2;
        } else if (hi === 0xc0) {
          var pr = bytes[p++];
          if (program === null) program = pr;
          chans[ch] = 1;
        } else if (hi === 0xd0) {
          p += 1;
        } else {
          p += 1;
        }
      }

      // 未收到 note-off 的悬空音符：以轨道末尾结束
      for (var k in open) {
        var list = open[k];
        for (var j = 0; j < list.length; j++) {
          var nn = list[j];
          notes.push({ on: nn.tick, off: Math.max(nn.tick + 10, tick), midi: parseInt(k.split(':')[1], 10), vel: nn.vel, ch: parseInt(k.split(':')[0], 10) });
        }
      }

      rawTracks.push({ name: name, program: program, notes: notes, chans: Object.keys(chans).map(Number) });
    }

    var segs = tempoMap(tempos, ppq, smpte);

    function toSec(tick) {
      if (smpte) return tick / (smpte.fps * smpte.tpf);
      var i = segs.length - 1;
      while (i > 0 && segs[i].tick > tick) i--;
      var s = segs[i];
      return s.sec + ((tick - s.tick) / ppq) * (s.us / 1e6);
    }

    // format 0 单轨多通道：按通道拆成虚拟轨道
    var groups = [];
    if (format === 0 && rawTracks.length === 1) {
      var byCh = {};
      var only = rawTracks[0];
      for (var q = 0; q < only.notes.length; q++) {
        var no = only.notes[q];
        (byCh[no.ch] || (byCh[no.ch] = [])).push(no);
      }
      Object.keys(byCh).map(Number).sort(function (x, y) { return x - y; }).forEach(function (c) {
        groups.push({ name: only.name || (c === 9 ? 'Drums' : 'Ch ' + (c + 1)), program: only.program, notes: byCh[c], chans: [c] });
      });
    } else {
      groups = rawTracks;
    }

    var tracks = [];
    var allNotes = [];

    for (var g = 0; g < groups.length; g++) {
      var grp = groups[g];
      if (!grp.notes.length) continue;
      var idx = tracks.length;
      var tn = [];
      for (var nI = 0; nI < grp.notes.length; nI++) {
        var rn = grp.notes[nI];
        var t0 = toSec(rn.on);
        var t1 = Math.max(t0 + 0.02, toSec(rn.off));
        var obj = { t0: t0, t1: t1, midi: rn.midi, vel: rn.vel / 127, track: idx };
        tn.push(obj);
        allNotes.push(obj);
      }
      tn.sort(function (x, y) { return x.t0 - y.t0; });

      var lo = 127, hi = 0, sum = 0;
      for (var m = 0; m < tn.length; m++) {
        if (tn[m].midi < lo) lo = tn[m].midi;
        if (tn[m].midi > hi) hi = tn[m].midi;
        sum += tn[m].midi;
      }
      var isDrum = grp.chans.length === 1 && grp.chans[0] === 9;
      var label = grp.name || (isDrum ? 'Drums' : (grp.program != null ? GM[grp.program] : 'Voice ' + (idx + 1)));

      tracks.push({
        index: idx,
        name: label.slice(0, 28),
        program: grp.program,
        drums: isDrum,
        notes: tn,
        count: tn.length,
        pitchLo: lo,
        pitchHi: hi,
        avgPitch: sum / tn.length
      });
    }

    if (!tracks.length) throw new Error('MIDI 中没有任何音符');

    // ── 剔除生成伪影 ──
    tracks = stripStutter(tracks);
    for (var qi = 0; qi < tracks.length; qi++) stripFastRuns(tracks[qi]);
    tracks = tracks.filter(function (t) { return t.notes.length > 0; });
    if (!tracks.length) throw new Error('MIDI 中没有任何可播放音符');

    allNotes = [];
    var duration = 0, maxDur = 0, pitchLo = 127, pitchHi = 0;
    for (var ti2 = 0; ti2 < tracks.length; ti2++) {
      var tr = tracks[ti2];
      tr.index = ti2;
      var blo = 127, bhi = 0, bsum = 0;
      for (var nj = 0; nj < tr.notes.length; nj++) {
        var note = tr.notes[nj];
        note.track = ti2;
        allNotes.push(note);
        if (note.midi < blo) blo = note.midi;
        if (note.midi > bhi) bhi = note.midi;
        bsum += note.midi;
        if (note.t1 > duration) duration = note.t1;
        var dl = note.t1 - note.t0;
        if (dl > maxDur) maxDur = dl;
        if (note.midi < pitchLo) pitchLo = note.midi;
        if (note.midi > pitchHi) pitchHi = note.midi;
      }
      tr.count = tr.notes.length;
      tr.pitchLo = blo;
      tr.pitchHi = bhi;
      tr.avgPitch = bsum / tr.notes.length;
    }

    allNotes.sort(function (x, y) { return x.t0 - y.t0 || x.midi - y.midi; });

    tracks.forEach(function (t) {
      t.density = t.count / Math.max(1, duration);
    });

    return {
      format: format,
      ppq: ppq,
      bpm: Math.round(60000000 / segs[0].us),
      tracks: tracks,
      notes: allNotes,
      duration: duration + 0.35,
      maxDur: maxDur,
      pitchLo: pitchLo,
      pitchHi: pitchHi,
      noteCount: allNotes.length
    };
  }

  global.LumenMidi = { parse: parse, GM: GM };
})(window);
