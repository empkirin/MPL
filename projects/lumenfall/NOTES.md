# LUMENFALL / 光坠 — 纯钢琴 artcore

**188 BPM · F# 小调 · 149 个全音符 = 190.21 s · 5,371 个音符 · 10 条钢琴轨 · 94 个 clip**

文件：

| 文件 | 内容 |
| --- | --- |
| `lumenfall.mpl` | 乐谱程序（唯一的真源；音频由它渲染） |
| `lumenfall-master-16bit.wav` | 交付母带：48 kHz / 16-bit / 193.0 s，-12.61 LUFS，-1.29 dBTP |
| `build/lumenfall.wav` | 32-bit float 渲染（含 9.3 s 混响尾） |
| `lumenfall.mid` | MIDI 导出：Type 1 / 480 PPQ / 5,371 note-ons / 10 条钢琴通道（副本在 `build/`） |
| `build/analysis/piano-roll.png` | 全曲钢琴卷帘 |
| `build/analysis/spectrogram.png` | 频谱图 |
| `build/analysis/analysis.json` | 分段电平/频谱/静音检测 |
| `build/analysis/audit.json` | 乐谱侧审计（音域、网格、和弦音、最高音位置） |

MIDI：`lumenfall.mid` 是这支曲子的完整符号版本——11 个轨（1 个 conductor + 10 个钢琴轨），
全部使用 GM program 0（Acoustic Grand Piano），没有鼓通道；188 BPM，4/4 → 7/8
（whole 68）→ 4/4（whole 89），最后一个事件在 149 whole。clip 的 velocity、gate、
timing 三条 lane 已写入 MIDI；母带音量自动化、pan lane 和所有混音处理（EQ、混响、
bitcrush、压缩）不属于 MIDI。

一句话：**一架钢琴假装自己是一整支 artcore 乐队**——低音是低音区八度，鼓是经
bitcrush 与 gate 处理的预置钢琴（prepared piano），弦乐/合唱是 FeltPiano 的宽
排列，主奏是 ConcertPiano 的高音区。没有第二种乐器。

---

## 1. 为什么"纯钢琴"仍然成立

10 条轨全部使用 `ConcertPiano` 或 `FeltPiano`。所谓"鼓"不是采样，是把 FeltPiano
的低音/高音短音符送进 `bitcrusher → highpass → peaking → compressor → lowpass`，
再用 clip 的 `gate` 把时值压到 11–26 ms，得到敲击声；"sub"是低音区钢琴的八度
与低频 shelf；"pad"是 FeltPiano 的宽排列加长混响。Prep 轨的 `role` 记为 `texture` 而不是
`percussion`，这样 MIDI 导出不会把它送进 GM 第 10 通道；音频侧不使用 `role`，
所以声音与 role 无关。

| 轨 | 音色 | 角色 | 关键处理 | 音域 |
| --- | --- | --- | --- | --- |
| Grand | ConcertPiano | 主题/主奏 | HP 62、2.9 k +2.4 dB、chorus、可自动化 LPF | C#4–E6 |
| Weave | ConcertPiano | 宽琶音/织体 | HP 190、LP 3.2–12 k 自动化、1.6 k −1.6 dB | F#2–C6 |
| Felt | FeltPiano | 内声部/和声床/合唱 | HP 105、LP 4.3 k、620 Hz +2 dB | F#2–F#5 |
| Bass | ConcertPiano | 低音 | HP 38、LP 320、90 Hz +1.2 dB、压缩 | E1–G3 |
| Prep | FeltPiano | 预置钢琴打击乐 | bitcrush 6 bit / ÷3、HP 65、压缩、门限 | F#1–A6 |
| Spark | ConcertPiano | 泛音/高频闪光 | HP 900、chorus、长混响 | E5–C#7 |
| Ghost | FeltPiano | 回声/记忆 | LP 5.2 k、ping-pong 245 ms | F#4–F#5 |
| Mirror | ConcertPiano | 卡农/对位 | LP 6.4 k、chorus | C#3–G#5 |
| Cluster | ConcertPiano | 音簇/撞击 | HP 100、230 Hz −2.6 dB、LP 3 k、drive | F#1–F#6 |
| Deep | FeltPiano | 低音持续音 | HP 36、LP 1.9 k、大混响 | G#1–F#4 |

---

## 2. 形式

| # | 段 | 小节 | 拍号 | 起止 (s) | 功能 |
| --- | --- | ---: | --- | --- | --- |
| 1 | Intro | 12 | 4/4 | 0:00–0:15 | 错调开场（A 大调碎片）→ F# 小调；碎片记忆 |
| 2 | VerseA | 16 | 4/4 | 0:15–0:36 | 主题 A；3 对 4 的 hemiola |
| 3 | VerseA2 | 16 | 4/4 | 0:36–0:56 | 八度卡农、反向进行对位、琶音升高八度 |
| 4 | Lift | 8 | 4/4 | 0:56–1:06 | 琶音加速、音簇滚奏、半音阶滑奏、最后一小节留白 |
| 5 | Drop1 | 16 | 4/4 | 1:06–1:27 | 主题 B；预置钢琴鼓组；低音八度 |
| 6 | Break | 24 | 7/8 (3+2+2) | 1:27–1:54 | 节拍断裂；主题 C；四声部合唱；溶解；几乎无鼓 |
| 7 | Bridge | 8 | 4/4 | 1:54–2:04 | 主题 A 扩增；倒影与逆行；G#→F# 持续音 |
| 8 | Build | 8 | 4/4 | 2:04–2:14 | 琶音/音簇加速；第 8 小节一个撞击后留白 |
| 9 | Drop2 | 16 | 4/4 | 2:14–2:35 | 主题 B + 卡农 + 主题 A 对位；bII 借和弦 |
| 10 | Final | 16 | 4/4 | 2:35–2:55 | +2 升调至 G# 小调；主题 D；反向进行对位；75% 处最高音 |
| 11 | Outro | 12 | 4/4 | 2:55–3:10 | 溶解；主题 A 在 G# 小调回响；停在 9 音 |

总计 128 小节 4/4 + 24 小节 7/8 = 596 拍 = 149 whole = **190.21 s**。

Break 的三段式（24 小节）：

| 小节 | 内容 | 织体 |
| --- | --- | --- |
| 1–8 | 主题 C 的两次陈述（C1 中音区、C2 高音区） | Grand 单线 + 低音持续音 + 高音泛音 |
| 9–16 | 主题 C 低八度的答句 | Felt 低音区 + Weave 7/8 琶音 |
| 17–20 | **四声部合唱版**：C 的 3+2+2 节奏变成柱式和声 | Felt 三声部 + Deep 低音 |
| 21–23 | 十六分琶音溶解（F#m9 → Gmaj7#11 → C#7b9） | Weave + Grand 碎片 |
| 24 | 只留 C#2 持续音与一个高音 C#6 | Deep + Spark |

---

## 3. 和声

**H_A（Verse / Drop1）**

`F#m9 | Dmaj9 | A6 | E6/G# | Bm11 | C#7b9 | Dmaj7#11 | E6add9`

**H_B（Drop2，换和声）**

`F#m9 | Dmaj9 | Bm11 | C#7b9 | Gmaj7#11 | C#7b9 | Dmaj7#11 | E6`

第 5 小节的 `Gmaj7#11` 是 F# 小调的 bII（那不勒斯和弦），全曲最"亮而危险"的一刻；
第 6 小节回到 `C#7b9` 把张力按住。

**Break（7/8，24 小节）**

`Bm9 | Dmaj7#11 | G#m7b5 | C#7b9`（1–16 小节，四轮）
`Bm9 | Gmaj7#11 | Dmaj7#11 | C#7b9`（17–20 小节，合唱段）
`F#m9 | Gmaj7#11 | C#7b9 | C#7b9`（21–24 小节，溶解段）

**Final（G# 小调，+2）**

`G#m9 | Emaj9 | B6 | F#7 | C#m11 | D#7b9 | Emaj7#11 | F#6add9`

写法规则：9 音/7 音放在内声部；b9 用 appoggiatura 下行解决（`C#7b9` 上的 D→C#）；
每段只借一个和弦，不整段换调；最后停在 `G#m9` 的 9 音 A# 上，不做完全终止。

---

## 4. 四个主题与动机变形

| 主题 | 情绪 | 节奏指纹 | 音域 | 首次出现 |
| --- | --- | --- | --- | --- |
| A | 渴望 | 长音 + 邻音 `C#–D–C#`，跨小节长音 | F#4–F#5 | Intro 碎片 / VerseA |
| B | 反抗 | 1/8 对 1/8 的切分、短—长 | F#4–D6 | Drop1 |
| C | 脆弱 | 7/8 的 3+2+2，长音不解决 | F#3–D6 | Break |
| D | 宣泄 | 1/2 + 1/4 的宽呼吸 | G#4–B5 | Final |

变形表：

| 手法 | 实现 | 位置 |
| --- | --- | --- |
| 模进/换和声 | `ThemeA2` 同头异尾；`ThemeB2` 16 分减缩；H_B 换和声 | VerseA、Drop1/2 |
| 扩增 | `ThemeAAug4`（主题 A 头 4 小节拉宽一倍） | Bridge 1–4 |
| 倒影 | `InvertedHead`：主题 B 头在 C#5 上做 F# 小调倒影（F#5 A5 C#6 B5 A5 → G#5 E5 C#5 D5 E5） | Bridge 5–6 |
| 逆行 | `reverse(ThemeAAug4)` | Bridge 5–8（Ghost） |
| 碎片化 | 只取主题 B 的头两小节作 teaser | Lift 7–8、Build 7 |
| 卡农/模仿 | 主题 A 低八度延迟 1/2 小节；主题 B 低八度从第 9 小节进入 | VerseA2、Drop2 |
| 反向进行对位 | `CounterA` / `CounterFinal` 与主题反向 | VerseA2、Final |
| 3 对 4 | 8 个 3/8 击点跨 3 小节 + 1 小节落点，循环 4 次 | VerseA（Felt） |
| 7/8 断裂 | 24 小节 `grouping 3+2+2`，第 17–20 小节变成合唱织体 | Break |
| 升调 | 整体 +2 半音，并写新和弦（不是移旧和弦） | Final |

主题 A 的第一次问答在第 4 小节停在 F#5（E6 上的 9 音），第 8 小节才落到 A4；
主题 B 的第 4 小节停在 C#5（属和弦根音），第 8 小节落到 F#4。问句不解决、答句
低八度收束，是这首曲子的句式骨架。

---

## 5. 手法清单（按层面）

**旋律**：邻音动机、级进叹息、六度/七度跳进、appoggiatura 下行解决、9 音悬置、
跨小节长音、16 分经过音、半音经过、装饰性 32 分滑奏、八度加厚。

**和声**：m9/maj9/6/maj7#11/7b9/m7b5、bII 那不勒斯、持续音上的 V、借用和弦、
换和声、未解决终止。

**节奏**：3 对 4、7/8 的 3+2+2、切分、跨小节延音、节奏减缩、节奏扩增、留白、
最后一拍/一小节的静默、渐快（8 分→16 分→32 分）。

**织体**：宽琶音、分解八度、柱式和弦、四声部合唱、断奏和弦、音簇、卡农、
主调+对位、单声部到多声部的密度梯度。

**音色**：ConcertPiano 的明亮/低音区、FeltPiano 的弱音毡、预置钢琴（bitcrush +
gate）、高音区"泛音"、chorus/drive/滤波/长混响、ping-pong 回声。

**结构**：错调开场、碎片记忆、两次 drop、24 小节 7/8 断裂、桥段、build 的"洞"、
升调终段、溶解式尾声、停在 9 音。

---

## 6. 自动化与母带

| 对象 | 曲线 | 作用 |
| --- | --- | --- |
| `master.volume` | `MasterArc` | 全曲动态弧：Intro 0.90 → Drop 1.0 → Break 0.94/0.92 → Final 1.0 → Outro 0.86 |
| `Weave.WeaveLp.frequency` | `WeaveSweep` | 3.2 k → 12 k，按章节开合织体亮度 |
| `Grand.GrandLp.frequency` | `GrandSweep` | 4.2 k → 16 k，主奏从暗到亮 |
| `Prep.PrepCrush.mix` | `PrepMixArc` | 打击层的粗糙度随段落变化 |
| clip `velocity` 曲线 | `SwellIntro/Break/Bridge/Outro`、`CloseSoft` | 安静章节的力度补偿与溶解淡出，不靠改音符 |

母带链：`MasterGlue`（−23 dB, 2.8:1, 22 ms/210 ms, +3.6 dB）→ `MasterTone`
（8.2 k −1.4 dB）→ `MasterWarm`（260 Hz +0.8 dB）→ `MasterWidth`（1.14）→
`MasterLimit`（ceiling −9.95 dB）→ master gain +8.6 dB。limiter 在增益之前，
所以最终峰值由 ceiling + gain 决定。

---

## 7. 验证

### 符号侧（`mplc check` / `report` / `audit.py`）

- `mplc check`：0 diagnostics。
- 10 tracks、94 clips、5,371 notes、149 whole = 190.21 s；段落累加与 7/8 的
  meter map 一致（Break 从 whole 68 到 89，Bridge 从 89 开始）。
- 99.78% 的音符落在 1/16 网格上，75.83% 落在 1/8 网格上；其余是 1/32 滑奏
  与装饰音。
- 主题声部在 8 分网格上的和弦音命中率：VerseA 84.1%、VerseA2 84.1%、
  Drop1 85.1%、Break 97.0%、Drop2 89.2%、Final 89.6%、Outro 77.5%；
  非和弦音都是 9/11/13 音、邻音或经过音（audit.json 逐条列出）。
- 最高音：主题声部 B5 在 Final 第 7 小节（42%）；全曲记谱最高音是 Break 高音
  泛音层的 C#7（ppp，vel 24）；听觉上的最高点是 Final 第 13 小节（75%）的
  G#6 描旋律，力度 78——高潮位置落在 70–85% 的目标区间。
- 音域：低音 E1（41 Hz）到 C#7（2.22 kHz）；10 条轨的低/中/高分工见第 1 节。

### 信号侧（16-bit 交付文件）

| 指标 | 值 |
| --- | ---: |
| Integrated loudness | **−12.61 LUFS** |
| True peak (4× oversample) | **−1.29 dBTP** |
| Sample peak | −1.35 dBFS |
| Crest factor | 13.43 dB |
| 削波 / NaN | 0 / 无 |
| 长度 | 193.00 s（音乐 190.21 s + 2.8 s 尾，末端 1.5 s 淡出） |

分段（LUFS / crest / sub / low / lowmid / mid / 2–6 k）：

| 段 | LUFS | crest | sub | low | lowmid | mid | hi |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Intro | −17.98 | 14.8 | .148 | .109 | .410 | .314 | .020 |
| VerseA | −12.98 | 13.0 | .179 | .175 | .230 | .409 | .007 |
| VerseA2 | −12.62 | 12.8 | .171 | .167 | .282 | .372 | .007 |
| Lift | −12.35 | 12.8 | .081 | .187 | .573 | .150 | .008 |
| Drop1 | −11.12 | 12.0 | .078 | .157 | .336 | .408 | .019 |
| Break | −14.48 | 15.1 | .024 | .035 | .539 | .392 | .010 |
| Bridge | −15.76 | 15.5 | .045 | .011 | .372 | .567 | .005 |
| Build | −11.86 | 12.5 | .106 | .170 | .595 | .125 | .003 |
| Drop2 | −10.94 | 11.8 | .084 | .146 | .349 | .402 | .018 |
| Final | −11.37 | 12.0 | .135 | .160 | .363 | .331 | .010 |
| Outro | −13.34 | 14.2 | .030 | .017 | .179 | .759 | .015 |

读法：Drop1/Drop2 的 sub+low 约 23–24%，中频 40% 左右，没有出现低频糊掉中频
的情况；Final 的 sub+low 是 29.5%（升调后低音更重）；Break 的 sub+low 仅 5.9%，
是真正的"抽空"，但 Felt 的 120–400 Hz 仍在，所以不是单薄，而是变轻。Lift/Build
的 120–400 Hz 占 57–60%，这是刻意的"低音区蓄力"：两个 build 把能量压在中低音，
Drop 才把高音区打开；Build（−11.86）比 Drop2（−10.94）低 0.9 dB，符合"先蓄力、
后落下"的层级。Bridge 的 crest 15.5 dB 是全曲最动态的一段，符合"水下"的定位。
Intro 比 Drop 低 6.9 dB，Break 低 3.4 dB，Outro 低 2.2 dB——安静的章节是安静的，
但没有安静到听不见。

**没有试听能力**：以上是符号与信号证据，不是听感结论。以下必须由人耳确认：

1. 0:00–0:15 的错调开场（A 大调碎片）是否被听成"还没到调上"，而不是"走音"；
2. VerseA 的 3 对 4 hemiola 是否清楚，还是只是"有点乱"；
3. 1:27 的 7/8 是否一耳朵就能听出拍号变了；
4. 1:27–1:54 的 24 小节 Break 是否撑得住：合唱段是否被听成"同一个主题换衣服"，
   而不是新段落；溶解段落到第 24 小节是否自然；
5. 1:54 的倒影/逆行桥段是否被听成"同一个主题的记忆"，而不是新素材；
6. Drop2 第 5 小节的 `Gmaj7#11` 是否被听成"亮了一下"，而不是错和弦；
7. Final 的 +2 升调是否被听成"又高一层"，而不只是"换了个和弦"；
8. 结尾停在 A#（9 音）是否成立，还是需要落到 G#。

---

## 8. 复现

```powershell
build/Release/mplc.exe check projects/lumenfall/lumenfall.mpl
build/Release/mplc.exe build projects/lumenfall/lumenfall.mpl `
  -o projects/lumenfall/build --tail 4
python projects/lumenfall/analyze.py projects/lumenfall/build/lumenfall.wav `
  projects/lumenfall/build/analysis
python projects/lumenfall/audit.py projects/lumenfall/build/lumenfall.production.ir `
  projects/lumenfall/build/analysis
python projects/lumenfall/finalize.py projects/lumenfall/build/lumenfall.wav `
  projects/lumenfall/lumenfall-master-16bit.wav 193.0 1.5
```

`tools/patch_mix*.py` 与 `tools/patch_break24.py` 是历次混音/结构调整的补丁脚本，
保留下来是为了说明"为什么 Bass 从 −7 dB 降到 −12 dB、为什么 Deep 的高通从
105 Hz 改到 36 Hz、为什么 Break 从 16 小节扩到 24 小节"这类决定；最终以
`lumenfall.mpl` 为准，补丁脚本不必再运行。

---

## 9. 限制

- 渲染器只提供 `ConcertPiano` / `FeltPiano` 两种钢琴模型，没有真实钢琴采样；
  音色差异靠音区、力度、EQ、滤波、bitcrush 和混响做出，而不是靠不同的钢琴。
- MPL 没有踏板事件、没有琴弦共鸣建模、没有逐音微 timing（只有 clip 级的
  `timing` 曲线）；所谓"踏板"是长音符 + 长混响。
- 预置钢琴的"鼓"是设计出来的合成结果，不是鼓采样；它的可信度取决于听感，
  而这台机器无法试听。
- MIDI 导出会把 `timing` 量化到 tick，跳过 master 自动化，且不支持 clip 的 `pan` lane
  （构建时有 warning）。混音处理不在 MIDI 里，换到别的合成器不会得到同样的音色。
- 没有做 mid/side 处理以外的立体声增强；S/M 比只有 0.06–0.19，这是钢琴独奏
  的正常值，不是缺陷。
