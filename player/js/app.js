/* 流明 LUMEN — 控制层 */
(function () {
  'use strict';

  var canvas = document.getElementById('viz');
  var viz = new window.LumenVisualizer(canvas);
  var engine = new window.LumenEngine();
  var themes = window.LUMEN_THEMES;

  var score = null;
  var themeId = document.body.dataset.theme || 'aurora';
  var muted = {};
  var dragging = false;
  var clockCache = -1;
  var playingCache = false;
  var toastTimer = null;
  var themeTimer = null;

  var el = {
    title: document.getElementById('title'),
    meta: document.getElementById('meta'),
    themes: document.getElementById('themes'),
    tracks: document.getElementById('tracks'),
    mood: document.getElementById('mood'),
    play: document.getElementById('play'),
    seek: document.getElementById('seek'),
    seekFill: document.getElementById('seekFill'),
    seekDot: document.getElementById('seekDot'),
    tnow: document.getElementById('tnow'),
    ttotal: document.getElementById('ttotal'),
    vol: document.getElementById('vol'),
    file: document.getElementById('file'),
    loadBtn: document.getElementById('loadBtn'),
    toast: document.getElementById('toast')
  };

  function fmt(sec) {
    sec = Math.max(0, Math.floor(sec));
    var m = Math.floor(sec / 60);
    var s = sec % 60;
    return (m < 10 ? '0' : '') + m + ':' + (s < 10 ? '0' : '') + s;
  }

  function themeById(id) {
    for (var i = 0; i < themes.length; i++) if (themes[i].id === id) return themes[i];
    return themes[0];
  }

  function toast(msg) {
    el.toast.textContent = msg;
    el.toast.classList.add('on');
    if (toastTimer) clearTimeout(toastTimer);
    toastTimer = setTimeout(function () { el.toast.classList.remove('on'); }, 2600);
  }

  /* ── 主题 ── */
  function buildThemes() {
    el.themes.setAttribute('role', 'listbox');
    el.themes.innerHTML = '';
    themes.forEach(function (t) {
      var li = document.createElement('li');
      var b = document.createElement('button');
      b.type = 'button';
      b.className = 'theme';
      b.dataset.id = t.id;
      b.setAttribute('role', 'option');
      b.setAttribute('aria-selected', t.id === themeId ? 'true' : 'false');
      b.title = t.mood;
      var cn = document.createElement('span');
      cn.className = 'cn';
      cn.textContent = t.cn;
      var en = document.createElement('span');
      en.className = 'en';
      en.textContent = t.en;
      b.appendChild(cn);
      b.appendChild(en);
      b.addEventListener('click', function () { setTheme(t.id); });
      li.appendChild(b);
      el.themes.appendChild(li);
    });
  }

  function setTheme(id) {
    if (!id || id === themeId) return;
    themeId = id;
    viz.setTheme(id);
    el.mood.classList.remove('on');

    if (themeTimer) clearTimeout(themeTimer);
    themeTimer = setTimeout(function () {
      if (themeId !== id) return;
      document.body.dataset.theme = id;
      var metaTag = document.querySelector('meta[name="theme-color"]');
      if (metaTag) metaTag.setAttribute('content', themeById(id).veil);

      var items = el.themes.querySelectorAll('.theme');
      for (var i = 0; i < items.length; i++) {
        items[i].setAttribute('aria-selected', items[i].dataset.id === id ? 'true' : 'false');
      }
      el.mood.textContent = themeById(id).mood;
      el.mood.classList.add('on');
      refreshDots();
    }, 340);
  }

  function refreshDots() {
    var rows = el.tracks.querySelectorAll('.track .dot');
    var pal = themeById(themeId).palette;
    for (var i = 0; i < rows.length; i++) {
      rows[i].style.color = pal[i % pal.length];
    }
  }

  /* ── 轨道 ── */
  function buildTracks() {
    el.tracks.innerHTML = '';
    score.tracks.forEach(function (t, i) {
      var li = document.createElement('li');
      var b = document.createElement('button');
      b.type = 'button';
      b.className = 'track';
      b.dataset.muted = muted[i] ? '1' : '0';
      b.title = (t.drums ? '打击乐轨' : (t.program != null ? 'GM ' + (t.program + 1) + ' ' : '')) + '· 点击静音';

      var dot = document.createElement('span');
      dot.className = 'dot';
      var nm = document.createElement('span');
      nm.className = 'nm';
      nm.textContent = t.name;
      var ct = document.createElement('span');
      ct.className = 'ct';
      ct.textContent = t.count;

      b.appendChild(dot);
      b.appendChild(nm);
      b.appendChild(ct);
      b.addEventListener('click', function () {
        muted[i] = !muted[i];
        b.dataset.muted = muted[i] ? '1' : '0';
        engine.setMuted(i, !!muted[i]);
      });
      li.appendChild(b);
      el.tracks.appendChild(li);
    });
    refreshDots();
  }

  /* ── 载入 ── */
  function loadScore(s, label) {
    engine.pause();
    score = s;
    muted = {};
    engine.muted = {};
    engine.load(s);
    viz.setScore(s);
    viz.time = 0;
    viz.lastTime = 0;

    el.title.textContent = label;
    el.ttotal.textContent = fmt(s.duration);
    el.meta.textContent = fmt(s.duration) + ' · ' + s.tracks.length + ' 轨 · ' +
      s.noteCount.toLocaleString('en-US') + ' 音符 · ' + s.bpm + ' BPM';
    updateSeek(0);
    clockCache = -1;
    updateClock(0);
    buildTracks();
  }

  function readFile(file) {
    if (!file) return;
    if (!/\.(mid|midi)$/i.test(file.name)) {
      toast('仅支持 .mid / .midi 文件');
      return;
    }
    var fr = new FileReader();
    fr.onload = function () {
      try {
        var s = window.LumenMidi.parse(fr.result);
        loadScore(s, file.name.replace(/\.[^.]+$/, ''));
        toast('已载入 ' + file.name);
      } catch (err) {
        toast('无法解析：' + (err && err.message ? err.message : '未知错误'));
      }
    };
    fr.onerror = function () { toast('读取文件失败'); };
    fr.readAsArrayBuffer(file);
  }

  /* ── 走带 ── */
  function toggle() {
    if (!score) return;
    if (engine.playing) engine.pause();
    else engine.play();
  }

  function updateSeek(pos) {
    if (!score) return;
    var r = Math.max(0, Math.min(1, pos / score.duration));
    var pct = (r * 100).toFixed(3) + '%';
    el.seekFill.style.width = pct;
    el.seekDot.style.left = pct;
    if (!dragging) el.seek.setAttribute('aria-valuenow', String(Math.round(r * 100)));
  }

  function updateClock(pos) {
    var s = Math.floor(pos);
    if (s === clockCache) return;
    clockCache = s;
    el.tnow.textContent = fmt(pos);
  }

  function ratioFrom(e) {
    var r = el.seek.getBoundingClientRect();
    if (!r.width) return 0;
    return Math.max(0, Math.min(1, (e.clientX - r.left) / r.width));
  }

  function applySeek(r) {
    if (!score) return;
    engine.seek(r * score.duration);
    updateSeek(r * score.duration);
    updateClock(r * score.duration);
  }

  /* ── 主循环 ── */
  function loop(now) {
    var pos = engine.position();
    viz.time = pos;
    viz.muted = muted;
    viz.frame(now);

    if (!dragging) updateSeek(pos);
    updateClock(pos);

    if (engine.playing !== playingCache) {
      playingCache = engine.playing;
      document.body.classList.toggle('playing', playingCache);
    }
    requestAnimationFrame(loop);
  }

  /* ── 事件 ── */
  el.play.addEventListener('click', toggle);

  el.seek.addEventListener('pointerdown', function (e) {
    if (!score) return;
    dragging = true;
    try { el.seek.setPointerCapture(e.pointerId); } catch (err) { }
    applySeek(ratioFrom(e));
  });

  el.seek.addEventListener('pointermove', function (e) {
    if (!dragging) return;
    applySeek(ratioFrom(e));
  });

  function endDrag(e) {
    if (!dragging) return;
    dragging = false;
    try { el.seek.releasePointerCapture(e.pointerId); } catch (err) { }
  }
  el.seek.addEventListener('pointerup', endDrag);
  el.seek.addEventListener('pointercancel', endDrag);

  el.vol.addEventListener('input', function () {
    engine.setVolume(Number(el.vol.value) / 100);
  });

  el.loadBtn.addEventListener('click', function () { el.file.click(); });

  el.file.addEventListener('change', function () {
    if (el.file.files && el.file.files[0]) readFile(el.file.files[0]);
    el.file.value = '';
  });

  window.addEventListener('keydown', function (e) {
    var tag = e.target && e.target.tagName;
    if (tag === 'INPUT' || tag === 'TEXTAREA') return;
    if (!score) return;
    if (e.code === 'Space') {
      e.preventDefault();
      toggle();
    } else if (e.code === 'ArrowLeft') {
      e.preventDefault();
      applySeek(Math.max(0, engine.position() - 5) / score.duration);
    } else if (e.code === 'ArrowRight') {
      e.preventDefault();
      applySeek(Math.min(score.duration, engine.position() + 5) / score.duration);
    } else if (/^Digit[1-9]$/.test(e.code)) {
      var idx = Number(e.code.slice(5)) - 1;
      if (themes[idx]) setTheme(themes[idx].id);
    }
  });

  var dragDepth = 0;
  window.addEventListener('dragenter', function (e) {
    e.preventDefault();
    dragDepth++;
    document.body.classList.add('dropping');
  });
  window.addEventListener('dragover', function (e) { e.preventDefault(); });
  window.addEventListener('dragleave', function (e) {
    e.preventDefault();
    dragDepth = Math.max(0, dragDepth - 1);
    if (!dragDepth) document.body.classList.remove('dropping');
  });
  window.addEventListener('drop', function (e) {
    e.preventDefault();
    dragDepth = 0;
    document.body.classList.remove('dropping');
    var f = e.dataTransfer && e.dataTransfer.files && e.dataTransfer.files[0];
    if (f) readFile(f);
  });

  var rz = null;
  window.addEventListener('resize', function () {
    if (rz) clearTimeout(rz);
    rz = setTimeout(function () { viz.resize(); }, 140);
  });

  /* ── 启动 ── */
  function boot() {
    buildThemes();
    var raw = atob(window.LUMEN_DEMO.b64);
    var bytes = new Uint8Array(raw.length);
    for (var i = 0; i < raw.length; i++) bytes[i] = raw.charCodeAt(i);

    var s = window.LumenMidi.parse(bytes.buffer);
    loadScore(s, window.LUMEN_DEMO.name);

    el.mood.textContent = themeById(themeId).mood;
    engine.setVolume(Number(el.vol.value) / 100);

    requestAnimationFrame(function () {
      document.body.classList.add('ready');
      setTimeout(function () { el.mood.classList.add('on'); }, 900);
    });
    requestAnimationFrame(loop);
  }

  try {
    boot();
  } catch (err) {
    document.body.classList.add('ready');
    toast('初始化失败：' + err.message);
    requestAnimationFrame(loop);
  }
})();
