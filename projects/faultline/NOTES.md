# FAULTLINE / 断层 — 150 BPM · F minor · 152 s

用 `virtual-riot-production` 技能写的第一首完整作品。28 轨、95 个全音符（152.0 s）、
4/4 为主，第 7 段是 8 小节 7/8。文件：`faultline.mpl`。

## 0. 一句话

"干净的旋律正在裂开"：3+3+2 的 hook 从头到尾不变，包着它的低频从 sub 长成
growl、机器枪、colour bass；7/8 的 `Switch` 就是曲名里的那条断层。

## 1. 种子（S0）

意象先翻译成可操作的关系，不直接写形容词：

| 意象 | 音乐关系 |
| --- | --- |
| 干净的表面 | Fm9 的稳定和声；钢琴/choir 的清晰中频；单音 lead |
| 正在裂开 | Gb（b2）经过音；growl 的 16 分机械运动；失真随段落增加 |
| 断层 | 段落交界处的"洞"：Build 最后 1 拍半、Drop 前的 impact、7/8 突变 |

入口选的是 **melody**（不是鼓或和弦）：先有 4 小节 hook，再让节奏组和低频去服务它。

## 2. Hook 身份（S1）

两个不变量，变形时至少保留一个：

- **A 节奏指纹**：每小节 `3+3+2` 十六分格，第 4 小节换成 `3+2+3`，每小节末留 `1/16` 休止。
- **B 轮廓指纹**：先向上跳进（m6 或 P5），再级进下行"叹息"，句尾落在长音。

| 变体 | 生成方式 | 用在哪 |
| --- | --- | --- |
| `ThemeQ` / `ThemeA` | 原始 call / answer | Intro、Drop1/2/3 主体、Break |
| `ThemeVar` | 只改第 4 小节为 `3+2+3` 上行 | 每个 Drop 的第 2 遍，推向下一相 |
| `ThemeDbl` | `stretch(Theme, 1/2)` | Drop 尾部的加速段 |
| `ThemeLift` / `ThemeALift` | `transpose(+2 st)` | Drop3 后 8 小节升到 G minor |
| `ThemeC` | 同一 `3+3+2` 格放进 7/8，加入小二度 C-Db | `Switch` |
| `ThemeHalf` | `stretch(Theme, 2)` | 写了但未使用，留作 Outro 的备用扩展 |

和声：F 小调 8 小节循环
`Fm9 | Dbmaj9 | Ab6 | Eb/G | Bbm9 | Gbmaj7 | Dbmaj7 | C7b9`
（i – bVI – III – VII – iv – bII – bVI – V）。`Gbmaj7` 是借来的 bII，
是"裂开"的和声记号；最后 8 小节整体 +2 到 G 小调。

## 3. 声音角色（S2B）

每个声音先有角色再选音色；同族音色靠处理和音区区分，不靠堆叠。

| 轨 | 音色 | 角色 | 处理 | 与其他声部的关系 |
| --- | --- | --- | --- | --- |
| Lead | VitalSeraph | 声明身份 | drive 4.5 / LPF 自动化 / width / pingpong | 占 1–4 kHz |
| Lead2 | VitalEmber | 同节奏、异频谱 | HP 260 / drive | 只在 Drop2 后段与 Drop3 |
| LeadOct | VitalPrism | 八度加宽 | drive / width | Drop 后半 |
| Growl | VitalMaw | 回答 lead 的空隙 | drive 9 / LPF 400–2400 自动化 | 与 lead 错开，不与它抢 1 kHz |
| Gun | VitalMaw | 机器枪段 | LPF 2.6 k / drive | 替代 growl，不叠加 |
| Colour | VitalPrism | 玻璃感 16 分 | peaking 1.75 k Q6.5 +6.5 dB | 高频细节，不承担低频 |
| Sub | VitalAbyss | 只负责 40–80 Hz | mono 折叠 / 侧链 kick | 与 kick 互让 |
| Reese | VitalRift | Drop2 起的宽度 | drive / width / 侧链 | 在 growl 之下 |
| Pad / Choir / Strings | Aurora / Choir / Ensemble | 和声床 | 各自 HP + width + hall | 200–400 Hz 让给 bass |
| Piano / Felt | ConcertPiano / FeltPiano | 情感面 | HP + EQ + 可自动化的 LPF | 只在 Intro/Break/Outro |

## 4. 对比与 Call & Response（S3）

- **Drop 内的两相**（每相 8 小节）：0–8 是 hook + growl；8–12 lead 退出，由 gun + colour
  接管；12–16 用 `ThemeA + ThemeDbl` 收束。lead 的空隙就是回答的位置。
- **Break**：同一个 hook 换成钢琴 + choir + 弦乐 + 大提琴对位，bass 变成持续 sub。
- **Switch**：不换速度、不换调，只换拍号；`3+3+2` 的指纹在 7/8 里变成 `3+3+2 / 2+2+3` 的拼贴。
- **过渡手段轮换**（同一手段不连续使用两次）：

| 位置 | 手段 |
| --- | --- |
| Intro → Build1 | 2 小节 riser + crash |
| Build1 → Drop1 | 2 小节空掉 + 最后一拍半静音 + impact |
| Drop1 → Break | crash + 直接抽掉鼓与 lead |
| Break → Build2 | riser + 军鼓滚奏 |
| Drop2 → Switch | crash + 立刻换拍号 |
| Switch → Drop3 | 7/8 的 tom fill + riser + impact |
| Drop3 → Outro | 抽掉鼓，只留钢琴/choir/sub，master 收尾 |

## 5. 编排（S4）

| 段 | 小节 | 起始(whole) | 功能 | hook 形态 | 出口 |
| --- | ---: | ---: | --- | --- | --- |
| Intro | 8 | 0 | 碎片记忆，无鼓 | 单音 bell + felt 片段 | riser |
| Build1 | 8 | 8 | 脉冲建立 | 无 lead，stab/arp 预示 | 静音洞 |
| Drop1 | 16 | 16 | 第一次声明 | Theme ×2 + ThemeVar | 抽空 |
| Break | 8 | 32 | 情感面 | 钢琴 Theme + choir 变奏 | riser |
| Build2 | 8 | 40 | 加速 | arp 1/16 → 1/32 | 静音洞 |
| Drop2 | 16 | 48 | 加宽 | Theme + double + octave | crash |
| Switch | 8×7/8 | 64 | 断层 | ThemeC | tom fill |
| Drop3 | 16 | 71 | 终局 | 0–8 三重 lead；8–15 升 G minor | 抽空 |
| Outro | 8 | 87 | 溶解 | ThemeQ 只留 2 小节 | fade |

## 6. 验证（S5）

### 符号

- `mplc check` 通过，0 diagnostics；`mplc report`：247 music objects、28 tracks、165 clips、
  4,463 notes、95 whole notes = 152.00 s。
- 段落边界由 `arrangement` 顺序累加，7/8 段 8 小节 = 7 whole，总长仍为 95 whole。
- 锁定项：BPM 150、4/4、F minor 自始至终未变（`Switch` 只改拍号不改调）。

### 信号

交付文件 `faultline-master-16bit.wav`（48 kHz / 16-bit / 152.4 s）：

| 指标 | 值 |
| --- | ---: |
| Integrated loudness | **-11.57 LUFS** |
| True peak (4× oversample) | **-0.88 dBTP** |
| Sample peak | -2.80 dBFS |
| Crest factor | 10.55 dB |
| 削波 / NaN | 0 / 无 |

分段（RMS dBFS、crest、20–60 Hz 能量占比）：

| 段 | RMS | crest | sub 占比 | 段 | RMS | crest | sub 占比 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| Intro | -17.0 | 10.6 | 0.386 | Build2 | -14.2 | 11.1 | 0.407 |
| Build1 | -14.5 | 11.6 | 0.413 | Drop2 | -12.9 | 9.9 | 0.327 |
| Drop1 | -13.1 | 10.3 | 0.322 | Switch | -12.5 | 9.7 | 0.309 |
| Break | -14.0 | 9.4 | 0.412 | Drop3 | -13.4 | 10.6 | 0.332 |
| | | | | Outro | -15.6 | 10.7 | 0.523 |

读数说明：

- 每个 Build 都比它后面的 Drop 低 **1.3–1.4 dB**，并且最后一小节没有 sub，drop 的 F1 才有落点。
- Drop1 → Drop2 是 +0.2 dB，Drop3 比 Drop2 **低 0.5 dB**，但层数最多、crest 最高（10.6 dB）。
  这正是仓库 A/B 实验说的那件事：**密度不会变成响度**，只会被限制器换回掩蔽。
  Drop3 的"更大"来自 G minor 升调与三重 lead，而不是 RMS。若要它更响，下一步应该减层
  （例如拿走 Cello 或 Reese），而不是继续加。
- 中频（400–2k）占比在 drop 是 0.30，在 build 只有 0.023，说明 build 的 stab/arp 仍被 sub 压住；
  这是下一轮最该修的地方。

### 关于试听

**没有试听能力。** 以上全部是符号与信号证据，不是听感结论。下面这些必须由人耳确认：

1. 0:12 之前的 intro 是否太空、sub 从第 4 小节进入是否自然？
2. Drop1 第 8 小节 lead 退出时，是"呼吸"还是"掉东西"？
3. growl 的 16 分在 F2 上是否清楚，还是糊成一团低频？
4. 7/8 段第一拍进来时，听众能否立刻感到拍号变了？
5. Drop3 第 8 小节升 G minor 是否被听成"又高了一层"，还是只是"换了个和弦"？
6. 母带在小音量下，kick 与 sub 是否还能分开？

## 7. 复现

```powershell
build/Release/mplc.exe check projects/faultline/faultline.mpl
build/Release/mplc.exe build projects/faultline/faultline.mpl `
  -o projects/faultline/build --sample-rate 48000 --tail 1.5
python projects/faultline/analyze.py projects/faultline/build/faultline.wav projects/faultline/build/analysis
python projects/faultline/finalize.py projects/faultline/build/faultline.wav `
  projects/faultline/faultline-master-16bit.wav 152.4
```

母带参数已经写进 `.mpl`（`MasterGlue` + `MasterLimit ceiling = -9.7 dB` + `master gain = 6.9 dB`），
这组数是 `mplc master --target-lufs -10` 求解到第 3 轮后得到的，直接固化后每次渲染都可复现。
`mplc master` 每轮都要重渲染，三次迭代约 8 分钟；调试阶段用固定参数的单次 build（约 80 s）更快。

## 8. 已知限制

- MPL 只能按名字选 Vital patch，不能写 patch 内部参数：growl 的"说话感"是靠
  LPF/驱动自动化 + 音区写法做的，不是调制矩阵。
- MPL 没有 granular、没有 pitch automation、没有采样切片：所谓"细节层"是用
  16/32 分重触发、bell 点缀和 pingpong throw 代替的。
- `ThemeHalf` 与部分 Bass 变体是预留的，没有进入最终编排。
