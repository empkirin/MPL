# 折射的记忆 V4 — 原创编曲验证草图
191 BPM, 4/4, F minor center, 16 bars; 20.105 seconds of MIDI, plus 2 s GM tail. 保留 V3 的 49 个 lead 音符（音高、起音、时值、力度不变）；其余声部可变化。9 音乐 MIDI 轨（另有 tempo 轨），11 个分析角色（鼓轨按音高分为 3）。不包含原曲素材。

| 小节 | 功能 | 织体/节奏 |
|---|---|---|
| 1–4 | A / identity | 稀疏钢琴+和声、短应答，局部 kick |
| 5–8 | A′ / motion | 交错琶音、backbeat、sub 与 midbass，8 小节末三连触发 |
| 9–12 | B / withdrawal | 大幅抽离运动层与鼓，和声、应答与主题回归 |
| 13–16 | A″ / convergence | 八度再现、节奏恢复与末尾收束；第16小节释放而非继续增密 |

角色统计：lead 49, foundation 40, answer 17, motion 32, sub 37, midbass 21, disruption 6, atmosphere 6, kick 28, snare 14, hat 56，共306音符。分区音符数38/125/39/104；事件密度不等于响度或能量。应答的17个起音均在 lead key-held 空隙，motion 起音无精确重合；kick/sub 4/28 精确同起。数值是刻意构造的 fixture 指标，不是通用优化目标。应答全部处于空隙是本样例决定，非强制风格规则。

MIDI 以通用 GM 程序号提供音色代理；Glitch 轨是触发音符，不含真实切片，sub/midbass 也不含合成器 patch。WAV 由 FluidSynth+TimGM6mb 合成，非原曲音源或专业 Artcore 工程。未主观试听。渲染报告只检查样本峰值/满幅样本，不证明真峰值、混音质量或无内部削波。导入 FL Studio 后先替换音源，再按 texture-grammar.md 的 S1–S5 路由执行；glitch 用原创钢琴采样替换，按段自动化；同响度试听比较后再优化。未导出 FLP/MPL。
