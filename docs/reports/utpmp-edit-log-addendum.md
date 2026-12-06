# UTPMP Technical Report 编辑日志 — 补记

本文件是 `utpmp-edit-log.md` 的补记，记录该日志写定之后由发布方完成的两次修正。
两者应一起阅读；`utpmp-edit-log.md` 中的 398/369 数字已被本补记取代。

目标文件：`docs/papers/UTPMP-technical-report.docx`

## 1. 测试计数更新（399 / 370）

编辑日志写定时依据的是 2026-12-03 的构建（398/398、core-only 369/369）。在公开发布前的
Debug 全量验证中发现了**一个真实的栈溢出缺陷**，修复后新增 1 项回归测试，因此当前计数为：

| 配置 | 编辑日志写作时 | 当前实测 |
| --- | --- | --- |
| 默认（实验层 ON），Debug 与 Release | 398/398 | **399/399** |
| Core-only（OFF） | 369/369 | **370/370** |

缺陷与修复（详见 `docs/technical-debt.md` TD-54 与 `docs/frontend-architecture.md`）：

- Lowering 以递归方式求值函数调用，调用深度预算 32 兼作编译期栈上界；
- Debug 构建每层约 17 KiB 栈，默认线程栈 1 MiB，因此 40 层非递归调用链在
  `limit-call-depth` 诊断产生之前就触发栈溢出（`0xC00000FD`）；
- 将该预算下调为 16，新增回归测试
  `FunctionDeepCallChainReportsLimitWithoutStackOverflow`（20/64/256 层调用链均须报告
  `limit-call-depth` 且不崩溃）。

已替换的段落与单元格：

| 位置 | 原文 | 替换 |
| --- | --- | --- |
| 段落 8（英文摘要） | "both pass 398/398 tests, core-only passes 369/369" | "both pass 399/399 tests, core-only passes 370/370" |
| 段落 127（§14） | "…均为 398/398 通过（0.5.0-beta，2026-12-03；CTest 2/2；core-only 369/369）" | "…均为 399/399 通过（0.5.0-beta；CTest 2/2；core-only 370/370）" |
| 表 3 第 4 行第 2 列（编译保真与证据携带） | "T09；MIDI/IR golden；398 测试" | "T09；MIDI/IR golden；399 测试" |

替换仅修改目标 run 的文本，未改动段落样式、其他 run 或表格结构。

## 2. 附编 Audit 007 §32 编辑注

新增一段 `Research Note`，紧接原 §32 的证据表（"工程数据来自此前开发报告，未独立运行
测试或复核原始实验文件。"）之后：

> 编辑注　本节 32 为 V0.4.0-rc 之前的证据快照（322/322、8 次 Smoke Test、"正式六组
> Pilot 未执行"）。此后 Pilot 已执行，结果为 5 任务 × 6 条件共 30 次调用；当前工程回归为
> 399/399。以主文 §14–§15 与 [4][5] 为准。

这条编辑注对应主文审计的 F2/E04：主文与附编 §32 曾对 Pilot 是否执行给出相反陈述。

## 3. 校验

| 项目 | 编辑日志写作时 | 当前 |
| --- | --- | --- |
| 段落 | 9,414 | **9,415**（+1 编辑注） |
| 表格 | 260 | 260（原有 257 + 新增 3） |
| inline shapes | 0 | 0 |
| `398/398` | 2 | **0** |
| `369/369` | 2 | **0** |
| `399/399` | 0 | **5** |
| `370/370` | 0 | **4** |
| PDF 渲染 | — | 479 页，2.4 MB，标题页与表格渲染正常 |

`docs/papers/UTPMP-full-research-manuscript.docx` 始终未被修改：
SHA-256 `8A45EF87FF99CC0ECF301ACCF7C77824FCEC76A80E45AFCE872CA9AA825418C1`。
