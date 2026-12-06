# VESPERLINE / 薄暮线 — 184 BPM · F# minor · 3:31

用 `docs/fery-an-artcore` 技能写的原创叙事型 artcore。34 轨、235 个 clip、12,734 个音符、
162 个全音符（211.30 s）的 4/4 + 7/8 音乐时间，母带 16-bit 成品 213.60 s；左右声道相关 0.87（drop 0.82 / break 0.96）。

- 源文件：`projects/vesperline/vesperline.mpl`
- 成品：`projects/vesperline/vesperline-master-16bit.wav`
- 渲染：`projects/vesperline/build/vesperline.wav`（48 kHz float）
- 图像：`waveform.png`、`spectrogram.png`（项目目录），另见 `docs/images/vesperline-*.png`

## 0. 一句话

一条信号穿过冻结的山谷被逐站转发：每一跳都更清晰，也更不像人。终局（Final，G# 小调）
是传输的峰值；尾声退回原调 F# 小调，开头那句动机由钟琴奏出，但已经没有呼吸了。

## 1. 叙事合同

- **前提**：信号必须被转发；转发越多，人的痕迹越少。
- **矛盾**：清晰度 vs 人性。两个量同时上升，互为代价。
- **不可逆变化**：第 137 小节整体 +2 半音到 G# 小调；主题由“唱”变成“发送”。
- **终态**：回到 F# 小调的 F#m9(add9)，9 音（G#5）留在最高声部，不再解决。

状态向量 S(t) =（主题完整度, 张力, 密度, 粗糙度, 律动稳定度, 空间）：

| 段 | I | H | D | R | G | W | 可听事件 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Intro | .3 | .2 | .15 | .10 | .10 | .75 | 只有 pad/drone + 钟点；第 9 小节才进 kick |
| VerseA | .7 | .35 | .40 | .20 | .55 | .55 | half-time 鼓、钢琴动机、3+3+2 felt |
| Lift | .6 | .6 | .55 | .40 | .70 | .50 | 16 分 arp、snare roll、riser |
| Drop1 | .9 | .7 | .80 | .75 | .95 | .45 | Seraph 主奏、reese、全套鼓、ride |
| Break 7/8 | .9 | .45 | .20 | .20 | .25 | .90 | 真 7/8、无 backbeat、D5(b9) 悬置 |
| Bridge | .8 | .5 | .30 | .30 | .40 | .75 | 半速鼓、主题回来、cello 对位 |
| Build | .7 | .85 | .60 | .55 | .85 | .50 | 7 小节后留 1 小节洞 |
| Drop2 | .9 | .95 | .90 | .85 | 1.0 | .50 | Prism 八度、growl、half-time 中段 |
| Final | 1.0 | .75 | .90 | .50 | .90 | .80 | +2 转调、新主题 D、全奏 |
| Outro | .4 | .2 | .12 | .10 | 0 | 1.0 | 只留钢琴/choir/弦/钟；master 收尾 |

## 2. 形式与时间

148 小节 4/4 + 16 小节 7/8 = 648 个四分音符 = 162 whole = 211.30 s（不含尾音）。
7/8 段 16 小节 = 14 whole，所以全曲仍是整 162 whole。

| 段 | 小节 | 拍号 | whole | 时间 | 功能 |
| --- | ---: | --- | ---: | --- | --- |
| Intro | 1–12 | 4/4 | 0–12 | 0:00.0–0:15.7 | 碎片记忆，无完整节拍 |
| VerseA | 13–28 | 4/4 | 12–28 | 0:15.7–0:36.5 | 主题 A，half-time 鼓 |
| Lift | 29–36 | 4/4 | 28–36 | 0:36.5–0:47.0 | 加速，B2 预示 |
| Drop1 | 37–68 | 4/4 | 36–68 | 0:47.0–1:28.7 | 第一次声明 |
| Break | 69–84 | 7/8 (3+2+2) | 68–82 | 1:28.7–1:47.0 | 度量断裂 |
| Bridge | 85–96 | 4/4 | 82–94 | 1:47.0–2:02.6 | 主题回来，重建 |
| Build | 97–104 | 4/4 | 94–102 | 2:02.6–2:13.0 | 7 小节 + 1 小节空 |
| Drop2 | 105–136 | 4/4 | 102–134 | 2:13.0–2:54.8 | 加宽 + half-time 中段 |
| Final | 137–152 | 4/4 | 134–150 | 2:54.8–3:15.7 | +2 到 G# 小调 |
| Outro | 153–164 | 4/4 | 150–162 | 3:15.7–3:31.3 | 退回 F#，溶解 |

## 3. 动机档案

四个独立主题，节奏指纹、音区和轮廓都不同；互相之间只共享调性世界。

| 主题 | 功能 | 节奏指纹 | 音域 | 终止 | 用在哪 |
| --- | --- | --- | --- | --- | --- |
| A | 渴望 / verse | 3/8+1/8+1/4，句尾 1/4 休止 | G#4–F#5（10 半音） | C#5（5 音，问句） | 钢琴、小提琴、钟 |
| AAnswer | 回答 | 同节奏，改轮廓 | F#4–F#5 | F#4（主音） | 钢琴、cello 对位 |
| B | 反抗 / drop | 1/4+1/4+1/8+1/8+1/4，短长短 | C#5–B5（10 半音） | E5（b7，留环） | Seraph、Prism、WideSaw |
| B2 | drop 后半 | 同族节奏，低起高收 | B4–B5 | E5 | drop 第 5–8 小节 |
| C | 脆弱 / 7/8 | 3+2+2，每格长音 | F#4–E5 | C#5（5 音） | 钢琴、choir、钟、提琴 |
| CLast | break 末句 | 同 C2 | A4–F#5 | **D5（b9）7/8 长音** | 第 81–84 小节，悬置进 Bridge |
| D | 宣泄 / final | 3/8+1/8+1/4（附点） | B4–D#6（16 半音） | D#5（5 音） | G# 小调终局 |

**A（4 小节，13 音）**：`C#5 3/8 · E5 1/8 · F#5 1/4 · A4 1/4 · B4 1/8 · C#5 1/4 ·
E5 1/4 · F#5 1/8 · E5 1/8 · C#5 1/2 · B4 1/4 · G#4 1/4 · C#5 1/2`。
起于 5 音；第 2 小节 F#5→A4 是下行**大六度**（9 半音）的叹息；第 4 小节落到 5 音 C#5，
是问句。休止占 15.6%。

**B（4 小节，16 音）**：`C#5 1/4 · A5 1/4` 的小六度上跳是全曲签名音程；
第 4 小节 B5 是最高音（75%），随后 A5–G#5–E5 落到 b7 并留 1/4 休止回环。
第二遍接 B2，第三遍接 BAnswer，第四遍再回 B2——同一个 hook 在 drop 里出现 4 次，
但每次的配器/对位不同。

**B2（4 小节）**：为 Bm9 | C#7b9 | Dmaj7#11 | E6 写的后半句，起于 B4，第 4 小节 B5（75%）。
它让 8 小节循环的两半各有自己的旋律，而不是把 B 硬套在后四个和弦上。

**C（4 小节 7/8）**：`F#4 3/8 · A4 2/8 · C#5 2/8 | E5 3/8 · D5 2/8 · C#5 2/8 |
B4 3/8 · A4 2/8 · G#4 2/8 | C#5 7/8`。级进下行，3+2+2 的分组必须听见。
最后一次陈述换成 CLast，末音改 D5（C#7b9 的 b9）拖满 7/8，留给 Bridge 解决。

**D（4 小节，G# 小调）**：`D#5 3/8 · F#5 1/8 · G#5 1/4 | B4 3/8 · D#5 1/8 · E5 1/4 |
G#5 3/8 · B5 1/8 · D#6 1/2 | C#6 3/8 · A#5 1/8 · D#5 1/2`。
附点细胞和 B 的十六分/八分细胞不同；D#6 在 62.5% 到达，是全曲最高音。

**对位**：`Counter8` 是 8 小节二分音符线（A3–C#4–A3–F#3…），在 Drop1/Drop2 的 cello
上原样重复。它是有意的“不变量”：信号在变，人的那条线不变。Drop2 的差异由主奏、
Prism 八度、growl 半速段承担，而不是改对位。

## 4. 和声

主循环（8 小节，F# 小调）：

`F#m9 | Dmaj9 | A6 | E/G# | Bm9 | C#7b9 | Dmaj7#11 | E6`

（i – VI – III – VII – iv – V – VI – VII）。根音 F#-D-A-E-B-C#-D-E 基本级进；
C#7b9 提供导音与 b9（D）；Dmaj7#11 的 #11（G#）是调内 9 音，用来把 VI 变成色彩和弦。
E/G# 是唯一转位，为了得到 G#→A 的低音线。

- **Drop2 变体**：第 2/7 小节互换 maj9 与 maj7#11（`Dmaj7#11 | … | Dmaj9`），
  只改色彩不改功能。
- **7/8 Break**：`F#m11 (2 小节) | Emaj7 (2) | Dmaj9 (2) | C#7b9 (2)`，i–VII–VI–V 下行，
  与主循环不同，让断裂段有自己的和声身份。
- **Final（+2）**：`G#m9 | Emaj9 | B6 | F#6 | C#m9 | D#7b9 | Emaj7#11 | F#6`，
  后 8 小节改为 `Emaj9 | F#6 | G#m9 | D#7b9 | Emaj9 | F#6 | G#m9 | G#m9` 的终止进行。
- **终止**：Outro 最后两小节是 `F#m9` 的具体 voicing F#2–C#3–A3–F#4–G#4–C#5，
  9 音 G#4 在最高声部，没有 b7，所以是解决的。

声部原则：9、maj7、b9 放内声；低音只放根音/五度；每小节四个持续层（Pad/Choir/Strings/Veil）
用 `zip(overlay(...), chordNotes(...))` 同时发声，快速层（钢琴 16 分、arp、felt 3+3+2）
从同一 voicing 里取音，所以色彩音不会只出现在低音。

## 5. 节奏与鼓组

- **R1 稳定（Verse）**：kick 在第 1、3 拍，snare 在第 3 拍（half-time 感），8 分 hat。
- **R2 扰动（Drop）**：kick 1、3.5、4.5；snare 2、4 + 7/8 鬼音；16 分 closed hat 带重音；
  offbeat open hat；Drop1 后半与 Drop2 加 ride。
- **R3 断裂（Break）**：真 7/8，分组 3+2+2；kick 只在 0 与 3/8，rim 在 5/8，hat 稀疏；
  没有 backbeat、没有 16 分。16 小节 = 14 whole，是结构事件而不是 fill。
- **R4 抽离（Build 末 / Outro）**：Build 第 8 小节全部内容停止，只留混响尾巴；
  Outro 从第 1 小节起就没有 hat/snare。
- **3+3+2 felt 细胞**：`hit 3/8, hit 3/8, rest 1/4`，每小节 0 与 3/8 起音、3/4 留空。
  它是 4/4 内部的重音错位，不是真正的 3-against-4；真正的变拍是 7/8 段。
- **Fill**：Lift/Build 的 roll 放在独立段落，不再与 backbeat 同轨重叠；
  Drop 的 tom fill 在最后 2 小节。

## 6. 声音与信号流

| 轨 | 音色 | 角色 | 处理 |
| --- | --- | --- | --- |
| Lead | `VitalSeraph` | drop 主奏 | drive → LPF 自动化 → width → pingpong/hall |
| Lead2 | `VitalPrism` | 八度/玻璃加宽 | drive → LPF → width → echo |
| LeadOct | `WideSaw` | 八度加宽 | chorus → hall |
| EmberLead | `VitalEmber` | 半速段暖对位 | drive → echo |
| Arp | `VitalCrystal` | 16 分琶音 | flanger → bitcrusher(0.1) → echo |
| Pad / Veil | `VitalAurora` / `VitalVeil` | 和声床 | HP 170 / phaser / width / kick 侧链 → hall |
| Choir | `VitalChoir` | 构造语言人声 | width → hall |
| Nocturne | `VitalNocturne` | Intro/Break drone | width → hall |
| Halo / Glass / Box | `VitalHalo` / `GlassBell` / `MusicBox` | 钟、玻璃、音乐盒 | echo + hall |
| Piano / PianoHigh / Felt / Stab | `ConcertPiano` / `FeltPiano` | 主题、16 分、3+3+2 | HP/EQ/chorus/LPF 自动化 → hall+plate |
| Strings / Violin / Cello | 混合波导弦乐 | 长线、独奏、对位 | HP/chorus/width/侧链 → hall |
| Sub / Reese / Growl | `VitalAbyss` / `VitalRift` / `VitalMaw` | 40–80 Hz / 宽度 / 半速段 | 各自 drive/comp + kick 侧链 |
| Kick/Click/Snare/Clap/Hats/Open/Ride/Crash/Impact/Riser/Toms/Rim | 采样/程序化 | 节奏组 | 各自 EQ/HP/压缩，鼓组短混响、crash 长 hall |

母带：glue comp（3:1，10.1 dB makeup）→ width 1.12 / mono 0.1 → limiter ceiling −2.6 dB，
master gain −0.2 dB；`MasterArc` 从 0.68 推到 1.0，再在最后 12 小节收尾；尾音在 211.3 s
后还有约 2.1 s 可听混响，之后才是数字静音。

## 7. 验证

### 符号

- `mplc check`：0 diagnostics；`mplc report`：394 music objects、34 tracks、235 clips、12,734 notes。
- 总时长 162 whole = 211.30 s；7/8 段 16 小节 = 14 whole；拍号图 4/4 → 7/8（3+2+2）→ 4/4。
- 34 轨全部有 clip；所有 clip 不越过段末；无重复 pitch+position；无空轨。
- Build 第 8 小节确实无事件（第 104 小节），Drop2 从第 105 小节 impact 进入。

### 信号（48 kHz / stereo / 16-bit 成品）

| 指标 | 值 |
| --- | ---: |
| Integrated loudness | **-11.50 LUFS** |
| True peak（4× oversample） | **-1.73 dBTP** |
| Sample peak | -2.80 dBFS |
| Crest factor | 10.75 dB |
| 削波 / NaN | 0 / 无 |
| 时长 | 213.60 s |

分段（RMS、crest、频段占比）：

| 段 | RMS dBFS | crest | sub | low | lowmid | mid | himid |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Intro | -19.41 | 14.44 | 0.283 | 0.182 | 0.250 | 0.267 | 0.004 |
| VerseA | -14.67 | 10.45 | 0.333 | 0.271 | 0.174 | 0.181 | 0.011 |
| Lift | -13.56 | 10.75 | 0.308 | 0.317 | 0.184 | 0.109 | 0.021 |
| Drop1 | -12.99 | 10.19 | 0.207 | 0.142 | 0.202 | 0.358 | 0.049 |
| Break 7/8 | -14.43 | 10.91 | 0.278 | 0.403 | 0.131 | 0.170 | 0.010 |
| Bridge | -14.49 | 10.77 | 0.369 | 0.283 | 0.144 | 0.163 | 0.012 |
| Build | -13.45 | 10.53 | 0.234 | 0.253 | 0.333 | 0.130 | 0.013 |
| Drop2 | -12.86 | 10.06 | 0.200 | 0.130 | 0.197 | 0.372 | 0.056 |
| Final | -12.89 | 10.09 | 0.206 | 0.148 | 0.201 | 0.349 | 0.066 |
| Outro | -15.51 | 12.36 | 0.454 | 0.160 | 0.115 | 0.232 | 0.011 |

读数：

- Drop1 比 VerseA 高约 1.7 dB；Break 比 Drop1 低约 1.4 dB；Outro 最低。
- 中频占比在 drop 是 0.35–0.37，在 verse 是 0.18；drop 的“更大”主要来自中频和宽度，
  不是单纯把总线推响。
- Break 的低频从第一版的 sub 0.57 改为 low(F#2) 为主的 0.40，sub 只剩 0.28；
  这是为了让 drop 的低频更有落点，而不是让 7/8 段最轰。
- 末尾 quiet run 从 213.44 s 开始，即最后一个和弦后约 2.1 s 仍有可听混响。

## 8. 关于试听

**没有试听能力。** 以上是符号与信号证据，不是听感结论。需要人耳确认：

1. 0:00–0:15 的 Intro 是否太空；第 5 小节钢琴进入是否自然？
2. 第 69 小节 7/8 进来时，3+2+2 的分组能否立刻听出“拍号变了”？
3. Drop1 第 9–16 小节的“问句（B）+ 答句（BAnswer）”是否成立，还是像掉了一句？
4. 第 97–104 小节的 7 小节 + 1 小节洞，洞是否像呼吸而不是掉音？
5. Final 第 137 小节 +2 转调是否被听成“又高了一层”，还是只是换了和弦？
6. 尾声从 G# 小调退回 F# 小调是否自然（G#m9 → F#m9 的半音下行）？
7. 小音量下 kick 与 sub 是否还能分开？

## 9. 修订记录

- v1：和声床用 `cycle(RWhole, chordNotes(...))`，每个和弦只响最低音（IR 显示 1 note/bar），
  和声色彩只存在于快速层。v2 改为 `zip(overlay(RWhole×n), chordNotes(...))`，
  Pad/Choir/Strings/Veil 每小节真正同时发声；对应地降低 bed 的增益与力度。
- v1 的主题按 8 小节段落整除放置，但 BAnswer/B2 类的后半句被放到了循环的前四个和弦上。
  v2 为 Bm9/C#7b9/Dmaj7#11/E6 写了 B2，并重新对齐所有主题：前半句只落 1–4 小节和弦，
  后半句只落 5–8 小节和弦。
- v2 修正 Final 的低音 cell（B6/F#6/Emaj9/D#7b9 的 3、7 音不再写成 b3/b7）、
  Break 的 bass 升八度、Impact7 降八度、Build/Lift 的 roll 不再与 backbeat 同轨重叠、
  Final 的 LeadOct 改为前 8 小节八度加宽。

## 10. 复现

```powershell
build/Release/mplc.exe check projects/vesperline/vesperline.mpl
build/Release/mplc.exe build projects/vesperline/vesperline.mpl `
  -o projects/vesperline/build --sample-rate 48000 --channels 2 --tail 2.0
build/Release/mplc.exe analyze projects/vesperline/build/vesperline.wav --json
python projects/vesperline/analyze.py projects/vesperline/build/vesperline.wav `
  projects/vesperline/build/analysis
python projects/vesperline/finalize.py projects/vesperline/build/vesperline.wav `
  projects/vesperline/vesperline-master-16bit.wav 213.6
python projects/vesperline/waveform.py projects/vesperline/vesperline-master-16bit.wav `
  projects/vesperline/waveform.png
python projects/vesperline/spectrogram_card.py `
  projects/vesperline/vesperline-master-16bit.wav projects/vesperline/spectrogram.png
```

## 11. 已知限制

- MPL 只能按名字选 Vital patch，不能写 patch 内部参数；lead 的“说话感”来自 LPF/驱动
  自动化和音区，不是调制矩阵。
- 没有 granular、pitch automation、采样切片；细节层用 16/32 分重触发、bell 点缀和
  pingpong throw 代替。
- `ThemeDOct`、`Riser3`、`RHalf` 等是本轮保留但未进入编排的素材。
- 波形/频谱图只是可视化，不是感知指标。
