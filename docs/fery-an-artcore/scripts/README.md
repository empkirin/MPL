# MIDI 分析工具

Python 3 + `pip install mido`。`python scripts/analyze_midi.py input.mid --out report.json`。

按轨道/通道分别统计音符数、key-held 时值、四分拍内起点分布、音域、单声部音程及三音及四音动机（音程+起点间隔指纹）。时间用精确分数；tempo/meter 事件保留。密度以该组首起音到末结束的跨度为分母，不是完整曲长。重复指纹仅说明局部匹配，不证明音乐动机身份。

限制：不推断复调主旋律，不自动识别和弦、乐句、切分或转调；不处理延音踏板为实际发声时值；同轨同通道同音高重叠按 FIFO 并报警；不支持 type 2/SMPTE；四分拍内起点分布不是变拍号下的重音统计。复调与鼓不做旋律分析。进一步声部标注与听觉验证见曲谱协议。

`python scripts/test_analyze_midi.py` 检查原创测试样例和边界行为。原创样例不作为研究曲目。

## V0.3

`python scripts/melodic_grammar.py input.mid --track 1 --channel 0 --gap 1 --out report.json` (zero-based track/channel, rational quarter-note gap). Requires manually separated monophonic pitched voice. Pedal durations not expanded. Candidate matches use interval/IOI/contour, no semantic phrase claim.

`python scripts/make_theme_v3.py` regenerates original fixture and analysis; `cd scripts && python -m unittest discover -v` runs all tests.

## V0.4

`python scripts/make_arrangement_v4.py` 生成多轨原创样例及角色分析。`python scripts/texture_analysis.py examples/original-191-v4.mid --roles examples/original-191-v4-roles.json --out report.json`。仅接受完整连续 4/4 小节分区，单音 lead，明确角色，不自动判断乐器功能；按 key-held 非实际发声时间统计。`python -m unittest discover -s scripts -v`。可选 GM 渲染：Linux libfluidsynth、numpy、mido、用户自有 GM SoundFont；`python scripts/render_gm_preview.py examples/original-191-v4.mid --sf2 /path/to/GM.sf2 --out preview.wav`。不附音色库。

## V0.5 narrative fixture
Run from the skill root:
```bash
python scripts/make_narrative_v5.py
python scripts/narrative_analysis.py examples/original-191-v5.mid --plan examples/original-191-v5-plan.json --theme examples/original-191-v3.mid --out examples/original-191-v5-analysis.json
python -m unittest discover -s scripts -p 'test_*.py'
```
The validator is specific to the seven-scene fixture and its four-note monophonic kernel, same PPQ, 4/4. Target state values are authored, not measurements. Optional `render_gm_preview.py` requires FluidSynth and an external licensed soundfont; no soundfont is distributed. MP3 encoded with ffmpeg.
