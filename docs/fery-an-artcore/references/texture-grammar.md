# V0.4: 织体、复调、鼓组与音色语法

## 证据边界
本章全部 T/R/S 规则为受叙事型 Artcore 启发的原创创作假设，尚非 Feryquitous 或 An 的实测统计。作者披露的作品主题与同行访谈支持研究方向，但不能证明具体鼓型、FM 参数、插件选择、声部运动。见 reference-acquisition-v4.md。禁止把生成样例混入参考语料。

## 功能层和织体状态
Identity (主题/复调应答)、Foundation (低音/和声)、Motion (鼓、琶音、节奏低音)、Disruption (切片/中断)、Atmosphere (尾音/环境)。一个轨道可在不同段落切换功能；每段明确主焦点、次焦点、留白。T1 独白：单音及稀疏低音；T2 和声延展：持续共同音；T3 交错琶音：从实际 voicing 选音，变化音区及重音；T4 应答复调：标注问句及答句，独立轮廓；T5 节奏钢琴：短和弦、重复音、切分；T6 聚合：选择性同度/八度强化、主题与应答汇合；T7 解构：取动机切片，改变节奏/音色并保留至少一个身份轴。选择 2–4 种即可，不强行遍历。

### 规则 T-A：织体合同
逐段记录每个声部 role, source motif, register, event density, onset accents, allowed overlap, intentional dissonance, transition。先做可听的纯钢琴版本，再加入独立声部。内声不得随机从调式抽音；需来自 chord voicing、明确经过/倚音或独立对位。复调要写出可独立演奏的线条，避免连续重音相撞、无目的交叉和同音域拥挤。不是所有 Artcore 都必须遵循古典严格对位规则；连续平行八度若用于同一主题强化，应标记为 doubling 而非独立声部。

### 规则 T-B：互锁与复杂度预算
区分音符起音与声音持续；对 lead 标注 anchor、ornament、rest；先从空隙挑选答句时机，保留部分真实留白。持续音期间可用内声做 motion，必要时重音同步强化。评估 onset coincidence、key-held gap、密度、音区；它们不是好听的充分条件。高密度声部不一定高显著度。任何固定数值均为项目先验，可根据听觉撤销。

## R1–R4 律动状态
R1 stable：明确 backbeat 与节拍锚点；R2 perturb：kick 切分、不同周期 accents；R3 fracture：局部连击、静音、采样切片、三连音；R4 withdraw：少量节拍残留或彻底抽离。转态须关联主题/叙事，安排回归重拍。区分拍内分组（如 3+3+2 八分音符）与实际变拍。190+ BPM 时注意 half-time 感、快慢层次。先写两小节骨架、再写一个变化版本；力度分层，不随机打乱全部事件。低音 sub 负责音高基础，mid-bass 负责可听节奏和粗糙度；不要求同时演奏。kick/sub 优先试听瞬态冲突与 sustain 重叠，精确起音相合率并不能测量相位或遮蔽。节奏分数用精确有理数；切片标注源事件与回归点。

## S1–S5 音色设计合同（非作者预设）
- S1 Piano: 源钢琴 → 独立 dry → EQ/轻动态（必要时）→ music bus；并行 send → 100% wet reverb/delay。起点: predelay 15–35 ms, decay 0.7–2.5 s; 长尾仅按叙事自动化。高通湿声从 150–250 Hz 试起，听是否损害温暖度。保持干声起音。
- S2 同源异化: 从原创钢琴或原创人声导出单独片段 → 切片（1/8、1/16、1/12 四分拍等精确单位，按需要选）→ gate/crossfade → reverse 或 pitch/formant → bandpass/饱和 → 独立 FX bus。用 2–8 ms 边缘淡化作为起点，必要时更短以保持瞬态。1/16 音符=1/4 四分拍，不要混淆计量。保留源片段 ID、offset、变换、输出事件；避免直接采样参考曲。
- S3 Sub: 正弦/三角 → 包络 → 低通（按音高调节）→ gain duck → bass bus。GM bass 或 MIDI 不等于实际 sub。起点 duck attack 0–5 ms、release 40–100 ms，依据 kick 长度与节奏调整；用相位/单声道/时域 A/B，不盲目固定参数。低音过低可移八度。
- S4 Mid-bass: FM/wavetable（原创基础波形）→ filter → saturation → EQ → 并行调制；从 pitch-stable 原音开始，使用 envelope/automation 变化 brightness、FM index、filter cutoff，明确其与主题或 drum 的关系。保留 sub 独立，不把强失真下的低频直接混为同一层。
- S5 Space: pad/弦乐尾音 → 声像/空间发送 → 高通湿声 → bus；对比段可以拉长空间，高潮不必更湿。避免全轨共享长混响掩盖快速旋律。

每个参数只作设计初值，不是测量或作者使用值。输出 dry/wet 路由、自动化事件（开始/结束/曲线/单位）、目标、响度匹配 A/B 及回退操作。无音频能力时必须标注未渲染或代理音色，不得声称真实重采样/sidechain 已完成。

## 验收/迭代门
1. 保留用户主题（如改编需显式授权），对比原始事件；2. 比较纯钢琴、加应答、加鼓/低音的 A/B；3. 检查音符范围、重叠、跨段落边界、role map 覆盖；4. 检查听觉前景、重复疲劳、静态段对比；5. 真实音色与混音后再做主观评价。无试听则明确待评价。GM 渲染仅供检查节奏与音高，不是完成音色。参考谱可用后以手工标注段落、声部、谱源可信度，按相同协议测量；加入同 BPM/同流派对照组，不使用原创 fixture 推断作者偏好。
