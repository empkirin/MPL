# UTPMP Technical Report 编辑日志

目标文件：`docs/papers/UTPMP-technical-report.docx`

原始文件：`docs/papers/UTPMP-full-research-manuscript.docx`（未改动，SHA-256 `8A45EF87FF99CC0ECF301ACCF7C77824FCEC76A80E45AFCE872CA9AA825418C1`）。

基线：段落 9379；表格 257；inline shapes 0；OMML `m:oMathPara` 1265；`m:oMath` 1849。

结果：段落 9414；表格 260（原有 257 + 新增 3）；inline shapes 0；OMML `m:oMathPara` 1265；`m:oMath` 1849。

说明：替换表的 `para` 为原始 docx 段落索引；插入表的 `final_para` 为最终 docx 段落索引。表格本身不是段落，`table` 行指向其 caption 段落。

## 1. 主要文本替换（original → replacement）

| # | para | 类型 | 原文 | 替换 |
|---|---|---|---|---|
| 1 | 3 | replace | 本文提出统一可编程音乐生产理论（UTPMP） | 本文提出一个候选理论框架——统一可编程音乐生产理论（UTPMP） |
| 2 | 3 | replace | 文中给出可从定义推出的命题、适用条件和反例 | 主文列出核心定义与命题的编号索引；完整陈述、证明与反例见附编 UTPMP-D01–D08、T01–T11。主文通过 MPL 说明哪些部分已有工程对应。本文不主张 UTPMP 的首创性；其候选贡献的优先权仍待系统文献核对。 |
| 3 | 4 | replace | 语义验证 | 编译保真与语义验证 |
| 4 | 5 | replace | 其措辞应结合版本阅读。 | 其措辞应结合版本阅读。UTPMP 为工作名称，V1.0 记为暂定名称。本文件为技术报告（研究草案与版本档案），不是同行评审论文。 |
| 5 | 49 | replace | 本研究将表达 | 本文将表达 |
| 6 | 50 | replace | MPL 是用于检验其中一部分定义的参考实现。 | MPL（Music Production Language，音乐生产语言）是用于检验其中一部分定义的参考实现。 |
| 7 | 50 | replace | 下文分别使用这三种证据。 | 主文与补充材料按这三种证据分别标注；未完成的实验明确标为设计。 |
| 8 | 51 | replace | 已有方法与本稿候选原创贡献的详细对照保留在审计 007 §29–31，优先权判断仍需系统文献核对。 | 已有方法的初步文献定位与本稿四项候选贡献见审计 007 §29–31；本文不主张 UTPMP 的首创性，逐篇新颖性审查与系统检索尚未完成。 |
| 9 | 54 | replace | 渲染 R 还需要资产及采样配置。 | 渲染步骤 Render 还需要资产及采样配置。 |
| 10 | 55 | replace | 定义时间平移 Tₐ，A 后接 B 的跨度为 Lₐ+Lᵦ，事件为 Eₐ ⊎ Tₗₐ(Eᵦ)。 | 定义时间平移 τ_a，片段 X 后接片段 Y 的跨度为 L_X+L_Y，事件为 E_X ⊎ τ_{L_X}(E_Y)。 |
| 11 | 55 | replace | 并行组合跨度为 max(Lₐ,Lᵦ) | 并行组合跨度为 max(L_X,L_Y) |
| 12 | 55 | replace | A、B、C 的平移分别是零、Lₐ、Lₐ+Lᵦ | X、Y、Z 的平移分别是零、L_X、L_X+L_Y |
| 13 | 55 | replace | 空跨度和空事件 | 空片段（零长度、空事件） |
| 14 | 60 | replace | 给定保持定义域的可逆变换群 G | 给定论域 U 上的可逆变换群 G（并要求 G 保持 U） |
| 15 | 65 | replace | 这里的最小是各输入周期的共同倍数中的最小值。 | 这里的最小指所有公共周期中的最小正周期。 |
| 16 | 71 | replace | MPL 的声部求解是该框架的受限案例，具体正确性由对应的规则、搜索完整性标记与测试支持。 | MPL 的声部求解是该框架的受限且近似案例：搜索完整性标记区分穷尽搜索与预算耗尽，候选不保证全局最优；正确性由规则、标记与测试共同支持。 |
| 17 | 74 | replace | P≡ₒQ | P≡_O Q |
| 18 | 74 | replace | 将每个操作 δ 的响应写成 Rδ(P) | 将每个操作 δ 的编辑响应写成 R_δ(P) |
| 19 | 76 | replace | 一般地，对编译映射 C 与编辑响应 R，要在 C 的像上存在恢复函数 f 使 R=f∘C，充要条件是 R 在 C 的每个纤维上常值。 | 一般地，对编译映射 Cₑ 与编辑响应族 R，要在 Cₑ 的像上存在恢复函数 f 使 R=f∘Cₑ，充要条件是 R 在 Cₑ 的每个纤维上常值。 |
| 20 | 76 | replace | 充分性由给 c 赋值为任一满足 C(P)=c 的程序的 R(P) 得到 | 充分性由定义 f(c) 为任一满足 Cₑ(P)=c 的程序的 R(P) 得到 |
| 21 | 79 | replace | 将任务写为基线 P、目标 T、保持条件 K、授权规则 A、有效性条件 V 和预算 B。 | 将任务写为基线 P₀、目标 T、保持条件 K、授权框架 F（Frame）、有效性条件 V 和预算 B。 |
| 22 | 79 | replace | 保持比较 P 与 Q | 保持比较 P₀ 与 Q |
| 23 | 79 | replace | 说明这三类判定可以彼此独立。 | 说明目标、保持与授权这三类判定可以彼此独立（有效性另计）。 |
| 24 | 85 | replace | 超过后端上限时，应报告受影响属性、量化规则和误差； | 超过后端上限时，应报告受影响属性、量化规则和误差上界；当前实现中，PPQ 超出 1–32767 时拒绝导出，不可精确表示的边界发 midi-quantization 警告，最小 PPQ 选择仍是设计目标； |
| 25 | 91 | replace | 设抽象建立成本 A、每次调用成本 c、每次独立编写成本 d。若 d>c，则 A+nc<nd 等价于 n>A/(d−c)。 | 设抽象建立成本 c_A、每次调用成本 c、每次独立编写成本 d。若 d>c，则 c_A+nc<nd 等价于 n>c_A/(d−c)。 |
| 26 | 96 | replace | 原稿提出的 MIPB-001 因此包含重建、复用和后续编辑，而非仅比较单次波形。 | 原稿（审计 005 §13）仅将 MIPB-001 设计为包含重建、复用和后续编辑，尚未实现，也未与单次波形基线做对照。 |
| 27 | 104 | replace | 选择性自动化要求 | 选择性控制要求 |
| 28 | 111 | replace | 原稿中关于惊异度 | 原稿（审计 006 §5、§21）中关于惊异度 |
| 29 | 114 | replace | 类型系统与 Music IR 承载值及生成关系 | 类型系统与音乐中间表示（Music IR；代码标识符 MusicIR）承载值及生成关系 |
| 30 | 114 | replace | 该登记让一个命题能追溯到真实入口、测试和已知反例。 | 截至 2026-12-03，该登记共 18 项；该登记为每项工程主张记录实现入口、验证证据、适用限制与已知反例，并非每项都有反例。其中 UTPMP-MIX-AUTOMATION-TIME 与 UTPMP-MIX-LATENCY-COMPENSATION 指向本节。 |
| 31 | 115 | replace | 本次已有的内核修订扩展了 | Semantic Delta 的本次修订扩展了 |
| 32 | 115 | replace | 并通过源码级 Frame 测试 | 并通过 Frame 契约测试 |
| 33 | 115 | replace | Release 结果为 370/370。 | Release 构建的默认测试配置为 398/398 通过（0.5.0-beta，2026-12-03；CTest 2/2；core-only 369/369）。参考后端已实现固定处理延迟的对齐；任意信号图的通用 PDC 仍不支持。 |
| 34 | 115 | replace | 这个案例验证的是所列配置与授权机制之间的工程联系。 | 这个案例验证的是所列配置与 Frame 授权判定之间的工程联系，不验证听感或所有后端。 |
| 35 | 116 | full |  | 生成依赖的非干涉已有 Semantic Delta/Frame 原型，但完整依赖记录与跨工程非干涉仍需证据；模型可达性已有 30 次受控 Pilot，但无 held-out；跨后端性能/信号保真与听评仍缺。附编保留原稿对这些接口的候选设计与基准，便于继续按理论逐项检验。 |
| 36 | 117 | full |  | 来源　V1.0 §13–14、23；审计 007 §39–40（§32 为早期证据快照，测试数与 Pilot 状态已过时）；Semantic Delta 与 Frame Contract 规范 [3a–3d]；最新 Release 证据见 [5]。 |
| 37 | 120 | replace | 项目试点中的六组 30 次全部通过 | 项目试点中 5 个任务 × 6 个条件（arms）共 30 次调用全部通过（该报告共记录 117 次真实模型调用） |
| 38 | 120 | replace | SMA 审计的通过记数也应随观察级别解释 [5]。 | SMA-001 为 8/10 通过、2 项因列表组合缺口 unsupported；01 的 interval 数值没有直接观察接口，因此只证明可执行，不证明数值完全正确 [5]。 |
| 39 | 120 | replace | 作用域失败 | Frame 失败 |
| 40 | 121 | replace | 附编中 MKB、MIPB、MSFB 与 MPB 等基准 | 附编中 MKB-001、MIPB-001、MSFB-001/002 与 MPB-001 等基准 |
| 41 | 121 | replace | 音频和听感实验采用分别定义的证据。 | 音频和听感实验采用分别定义的证据；本文按 L0–L5 标注证据级别（表 3）。 |
| 42 | 122 | full |  | 来源　V1.0 §21–22；审计 003 §21–22；审计 004 §13；审计 005 §13–15；审计 006 §19–21；审计 007 §33–35（§32 为早期快照，Pilot 与测试数已被 [4][5] 取代）。 |
| 43 | 124 | replace | 本稿把音乐生产的形式对象扩展到 | 本稿尝试把音乐生产的形式对象扩展到 |
| 44 | 125 | replace | 章节索引支持从统一结论回查完整推导及反例，也支持把将来的工程修订登记到具体理论条目。 | 各章来源注、附编 D/T 编号与 theory/v1/interface.json 的 claim id 共同支持回查；完整索引表见表 2。 |
| 45 | 127 | full |  | HUDAK P, MAKUCEVICH T, GADDE S, et al. Haskore music notation: an algebra of music[J]. Journal of Functional Programming, 1996, 6(3): 465–483. DOI:10.1017/S0956796800001805. |
| 46 | 128 | full |  | ROOS F, MCLEAN A. Strudel: live coding patterns on the web[C]//Proceedings of the 7th International Conference on Live Coding (ICLC 2023). Utrecht, 2023. DOI:10.5281/zenodo.7842142. 访问日期 2026-12-06. |
| 47 | 129 | full |  | [3a] MPL 项目. Semantic Model（Core v0.0.3）. docs/semantic-model.md. |
| 48 | 130 | full |  | [4] MPL 项目. Pilot / Learnability Experiment Report（V0.4.0-rc，2026-11-25）. docs/reports/pilot-experiment-v0.4.0-rc.md. |
| 49 | 131 | full |  | [5] MPL 项目. V0.5.0-beta Release Audit（2026-11-25）与 Public Release Regression Report（2026-12-06）. docs/reports/v0.5.0-beta-release-audit.md; docs/reports/public-release-regression.md. |
| 50 | 132 | replace | 来源原稿　article.docx | 来源原稿　项目内部 archive（不随本稿发布） |
| 51 | 133 | replace | 理论原文与形式化审计 | 版本档案与研究史（非同行评审补充材料） |
| 52 | 25 | xml | 理论原文与形式化审计 | 版本档案与研究史（非同行评审补充材料） |


## 2. 插入内容（final paragraph index）

| # | final_para | 类型 | 内容 | 样式 |
|---|---|---|---|---|
| 1 | 3 | insert | metadata line | Research Note |
| 2 | 4 | insert | author | Research Note |
| 3 | 5 | insert | status/licence | Research Note |
| 4 | 8 | insert | English abstract | Research Note |
| 5 | 9 | insert | English keywords | Research Note |
| 6 | 57 | insert | related-work heading | Heading 3 |
| 7 | 58 | insert | related work 1 | Research Text |
| 8 | 59 | insert | related work 2 | Research Text |
| 9 | 60 | insert | related work 3 | Research Text |
| 10 | 61 | table | table 1 caption + table | Research Text |
| 11 | 62 | table | table 2 caption + table | Research Text |
| 12 | 95 | insert | compile-fidelity definition | Research Text |
| 13 | 132 | insert | 15.1 heading | Heading 3 |
| 14 | 134 | insert | 15.2 heading | Heading 3 |
| 15 | 136 | table | table 3 caption + table | Research Text |
| 16 | 137 | insert | 15.3 heading | Heading 3 |
| 17 | 138 | insert | limitation 1 | Research Text |
| 18 | 139 | insert | limitation 2 | Research Text |
| 19 | 140 | insert | limitation 3 | Research Text |
| 20 | 141 | insert | limitation 4 | Research Text |
| 21 | 142 | insert | limitation 5 | Research Text |
| 22 | 143 | insert | limitation 6 | Research Text |
| 23 | 148 | insert | §16 source note | Research Note |
| 24 | 153 | insert | ref 3b | Research Note |
| 25 | 154 | insert | ref 3c | Research Note |
| 26 | 155 | insert | ref 3d | Research Note |
| 27 | 158 | insert | ref 6 | Research Note |
| 28 | 159 | insert | ref 7 | Research Note |
| 29 | 160 | insert | ref 8 | Research Note |
| 30 | 161 | insert | ref 9 | Research Note |
| 31 | 162 | insert | ref 10 | Research Note |
| 32 | 163 | insert | ref 11 | Research Note |
| 33 | 164 | insert | ref 12 | Research Note |
| 34 | 165 | insert | ref 13 | Research Note |
| 35 | 168 | insert | appendix editorial note | Research Note |

## 2.1 插入段落全文（final_para | style | text）

```text
3 | Research Note | UTPMP Technical Report · research draft, preprint and version archive · 2026-12
4 | Research Note | 作者：lcr-yeyan
5 | Research Note | 状态：研究草案/预印本，未经同行评审。文档许可 CC BY 4.0；代码许可 GPL-3.0-or-later。仓库：https://github.com/lcr-yeyan/MPL
8 | Research Note | Abstract　This technical report presents UTPMP, a candidate framework for programmable music production. It treats a musical work as the result of a typed program whose construction, variation, reuse, recompilation and execution belong to one lifecycle. The report distinguishes output equivalence from edit equivalence, formalises selective control under target, preserve, frame and budget constraints, and relates symbolic structures to temporal, production and audio layers. It gathers a 16-chapter synopsis, a terminology and symbol table, an index of UTPMP-D01–D08 and T01–T11, and an evidence-maturity table. MPL 0.5.0-beta is the reference implementation: the Debug and Release suites both pass 398/398 tests, core-only passes 369/369, and MRP-001 reproduces 144 objects, 247 notes and 921,818 frames. This is a research draft, not a peer-reviewed publication. Its contributions are candidate claims, not established results. It does not claim priority; systematic related-work comparison, held-out model studies and listening experiments remain future work. The appendix is a version archive, not a peer-reviewed supplement.
9 | Research Note | Keywords　programmable music production; musical lifecycle semantics; edit equivalence; selective control; compilation fidelity; MPL
57 | Heading 3 | 1.1 相关工作
58 | Research Text | 与本文最接近的工作包括 Haskore 的音乐代数 [1]、Strudel 的周期模式 [2]、Tidal 的现场编码模式 [6]、OpenMusic 的响应式求值 [7]，以及 Tymoczko 对声部连接几何的分析 [8]。这些工作分别提供了可组合的音乐值、模式对齐、响应式数据流与声部距离的数学描述。
59 | Research Text | 在约束与验证方面，Anders 与 Miranda 总结了音乐理论建模的约束编程方法 [9]；Leroy 的 CompCert 展示了经过形式验证的编译器 [10]；Dannenberg 的音乐编程语言综述 [11] 与 Wiggins 等人的表示评价框架 [13] 为语言边界与评价提供了参照。感知层则与 Pearce 与 Wiggins 的听觉期待模型相关 [12]。
60 | Research Text | 上述工作构成本文的直接基础。UTPMP 的候选贡献在于把编辑响应、跨层观察与资源预算纳入同一生命周期语义；这一贡献仍是候选，本文不主张首创，逐篇新颖性审查尚未完成（审计 007 §30）。全文术语与符号约定见表 1，形式定义与结果索引见表 2。
61 | Research Text | 表 1　术语与符号约定
62 | Research Text | 表 2　UTPMP-D01–D08 与 T01–T11 索引
95 | Research Text | 本节所称编译保真，指音乐编译在结构、生产计划、后端事件及信号各层契约所声明观察上的保持；它不等同于任务正确性，也不等同于包含感知层的语义保真。
132 | Heading 3 | 15.1 已完成证据
134 | Heading 3 | 15.2 设计中的实验
136 | Research Text | 表 3　主张—证据—成熟度（L0–L5 定义见 Audit 007 §40）
137 | Heading 3 | 15.3 限制与效度威胁
138 | Research Text | （1）无 held-out 模型实验。Pilot 的 30/30 全部通过属于 ceiling effect，只说明管线与验证器可运行，不构成表示优劣或模型能力结论。
139 | Research Text | （2）无听评或感知实验。MPB-001 仍是实验设计，本文不报告听者反应数据。
140 | Research Text | （3）无跨后端性能或信号保真测量。参考音频后端为离线实现，不是低延迟引擎。
141 | Research Text | （4）声部求解为近似实现。搜索完整性标记区分穷尽搜索与预算耗尽，候选不保证全局最优。
142 | Research Text | （5）依赖记录完整性未证明。Semantic Delta 与 Frame 契约提供原型，跨工程非干涉仍需完整依赖记录。
143 | Research Text | （6）形式证明未机器检查。UTPMP-D/T 的证明为人工梗概，未用 Coq/Lean/Isabelle 等工具复核。
148 | Research Note | 来源　V1.0 §20–23；审计 007 §43–45；工程数字见 [5]。
153 | Research Note | [3b] MPL 项目. Semantic Delta Specification（V0.4.0-beta）. docs/semantic-delta-spec.md.
154 | Research Note | [3c] MPL 项目. Frame Contract Specification（V0）. docs/frame-contract-spec.md.
155 | Research Note | [3d] MPL 项目. Theory–Engineering Interface（format 1；theoryVersion UTPMP draft (external)）. theory/v1/interface.json.
158 | Research Note | [6] MCLEAN A. Making programming languages to dance to: live coding with Tidal[C]//Proceedings of the 2nd ACM SIGPLAN International Workshop on Functional Art, Music, Modeling & Design (FARM '14). 2014: 63–70.
159 | Research Note | [7] BRESSON J, GIAVITTO J L. A reactive extension of the OpenMusic visual programming language[J]. Journal of Visual Languages & Computing, 2014, 25(4): 363–375. DOI:10.1016/j.jvlc.2014.03.003.
160 | Research Note | [8] TYMOCZKO D. Scale theory, serial theory and voice leading[J]. Music Analysis, 2008, 27(1): 1–49. DOI:10.1111/j.1468-2249.2008.00257.x.
161 | Research Note | [9] ANDERS T, MIRANDA E R. Constraint programming systems for modeling music theories and composition[J]. ACM Computing Surveys, 2011, 43(4): Article 30. DOI:10.1145/1978802.1978809.
162 | Research Note | [10] LEROY X. Formal verification of a realistic compiler[J]. Communications of the ACM, 2009, 52(7): 107–115. DOI:10.1145/1538788.1538814.
163 | Research Note | [11] DANNENBERG R B. Languages for computer music[J]. Frontiers in Digital Humanities, 2018, 5: 26. DOI:10.3389/fdigh.2018.00026.
164 | Research Note | [12] PEARCE M T, WIGGINS G A. Auditory expectation: the information dynamics of music perception and cognition[J]. Topics in Cognitive Science, 2012.
165 | Research Note | [13] WIGGINS G A, MIRANDA E, SMAILL A, et al. A framework for the evaluation of music representation systems[J]. Computer Music Journal, 1993, 17(3): 31–42. DOI:10.2307/3680941.
168 | Research Note | 编辑说明　本编是 UTPMP 的版本档案与研究史，不是同行评审补充材料。V0.1–V1.0 与 Formal Audit 001–007 保留历史表述，其中可能包含已被主文取代的数字、定义、术语和主张；引用与实现状态以主文和最新 Release 证据为准。
```

## 3. 表格修订

- 表 1：16 行 → 17 行；在 Frame 行后新增“A / B（旧稿）”行，明确旧稿 A/B 的片段、授权、预算与成本用法，并映射到 X/Y/Z、F、c_A。
- 表 2：按“编号 / 主文节 / 附编节 / 证明位置 / 状态”五列重写；D08 更正为“可复用音乐知识单元”（§9 / Audit 007 §20），T11 更正为“保守扩展的描述成本”（§11 / Audit 007 §23）；“证明位置”改为“定义”或“§x 定理 Txx”，不再使用提取文本行号。
- 表 3：第 1 行“§6 A/B 反例”改为“§6 共享主题/展开事件反例”，避免与 §2 的片段符号混淆。

## 3.1 新表内容

### 表 1 术语与符号约定

```text
术语/符号 | 含义 | 约定
MPL | Music Production Language，音乐生产语言 | 参考实现 0.5.0-beta
UTPMP | 统一可编程音乐生产理论（工作名称） | 候选框架；不主张首创
Music IR | 音乐中间表示（代码标识符 MusicIR） | 值、生成关系
Temporal IR | 时变参数与曲线 | 与 Music IR 分离
Production IR | 轨道、片段、资产与混音 | 编译产物
Frame | 授权框架（target/preserve/frame/validity） | 旧稿的“授权规则 A”改称 F
A / B（旧稿） | §2 片段 / §7 授权与预算 / §9 成本 | 旧稿 A：片段→X/Y/Z，授权→F，成本→c_A；旧稿 B：片段→X/Y/Z，预算保留 B。
M | 有限片段 M=(L,E) | L 为逻辑跨度，E 为事件多重集
Cₑ | 编译映射/结果 | 全文统一 Cₑ；不再用裸 C
O | 观察函数 | P≡_O Q
R | 编辑响应族 R_δ | 渲染步骤用 Render
D | 共同编辑接口 | 操作 δ
T / τ_a | 目标观察 / 时间平移 | 时间平移用 τ_a，目标保留 T
X / Y / Z | §2 的片段记号 | 替换旧稿的 A/B/C 片段
F / K / V / B | 授权框架 / 保持条件 / 有效性 / 预算 | 任务六元组的分量
P₀ | 基线程序 | 旧稿的 P
```

### 表 2 UTPMP-D01–D08 与 T01–T11 索引

```text
编号 | 主文节 | 附编节 | 证明位置 | 状态
D01 | §2 | Audit 007 §5 | 定义 | 当前
D02 | §2 | Audit 007 §6 | 定义 | 当前
D03 | §6 | Audit 007 §7 | 定义 | 当前
D04 | §7 | Audit 007 §9 | 定义 | 当前
D05 | §6 | Audit 007 §15 | 定义 | 当前
D06 | §8 | Audit 007 §17 | 定义 | 当前
D07 | §8 | Audit 007 §19 | 定义 | 当前
D08 | §9 | Audit 007 §20 | 定义 | 当前
T01 | §6 | Audit 007 §7 | §7 定理 T01 | L2 证明梗概
T02 | §6 | Audit 007 §8 | §8 定理 T02 | L2 证明梗概
T03 | §6 | Audit 007 §8 | §8 定理 T03 | L2 证明梗概
T04 | §7 | Audit 007 §11 | §11 定理 T04 | L2 证明梗概
T05 | §7 | Audit 007 §11 | §11 定理 T05 | L2 证明梗概
T06 | §7 | Audit 007 §12 | §12 定理 T06 | L2 证明梗概
T07 | §7 | Audit 007 §13 | §13 定理 T07 | L2 证明梗概
T08 | §6 | Audit 007 §15 | §15 定理 T08 | L2 证明梗概
T09 | §8 | Audit 007 §17 | §17 定理 T09 | L2 证明梗概
T10 | §9 | Audit 007 §21 | §21 定理 T10 | L2 证明梗概
T11 | §11 | Audit 007 §23 | §23 定理 T11 | L2 证明梗概
```

### 表 3 主张—证据—成熟度

```text
主张 | 证据类型 | 当前证据 | 成熟度 | 缺口
编辑等价不可由输出等价推出 | 数学反例 | §6 共享主题/展开事件反例；UTPMP-T08 | L2 | 独立证明检查
观察等价与细化 | 定义/定理 | D03、T01–T03 | L2 | 主文编号
选择性控制单调性 | 定理 | T04–T07 | L2 | 完整证明
编译保真与证据携带 | 契约/测试 | T09；MIDI/IR golden；398 测试 | L3 | 跨后端测量
知识复用经济性 | 模型/假设 | T10–T11；尚无实验 | L1–L2 | 受控实验
模型可达性 | 实验 | Pilot 30/30（ceiling）；无 held-out | L3–L4 | held-out
感知控制 | 实验设计 | 无听评；MPB-001 为设计 | L0–L1 | 听评
```

## 4. 后期修订

- 文档行：`research draft and version archive` → `research draft, preprint and version archive`。
- 状态行：`研究草案，未经同行评审` → `研究草案/预印本，未经同行评审`。
- 参考文献 [3a]：`V0.5.0-beta` → `Core v0.0.3`（按 `docs/semantic-model.md` 的标题）。
- 参考文献 [3d]：`theoryVersion UTPMP draft` → `theoryVersion UTPMP draft (external)`。
- 参考文献 [12]：移除未在仓库中核实的卷期页码，仅保留作者、标题、期刊、年份。
- §14：`与Frame 失败` → `与 Frame 失败`；`Rδ 响应` → `R_δ 响应`；删除“含两项未提交的 mix 登记”；`完整索引表见补充材料` → `完整索引表见表 2`。
- §14 接口句：补充 18 项登记与两项 mix claim（`UTPMP-MIX-AUTOMATION-TIME`、`UTPMP-MIX-LATENCY-COMPENSATION`）指向 §14 的说明。
- §15 来源注：`审计 007 §32–35` → `§33–35`，并注明 §32 为早期快照。
- §14 测试句：`Release 构建的默认测试配置为 398/398` → `Debug/Release 构建的默认测试配置均为 398/398`；英文摘要同步为 `Debug and Release suites both pass 398/398`。
- §1 相关工作末段追加表引用：“全文术语与符号约定见表 1，形式定义与结果索引见表 2。”

## 5. 最终验证

- 段落：9379 → 9414。
- 表格：257 → 260；逐表签名比对 `all(original[i] == new[i+3])` 为 True（新表位于索引 0–2，原有表整体后移 3 位）。
- inline shapes：0 → 0。
- OMML：`m:oMathPara` 1265 → 1265；`m:oMath` 1849 → 1849。
- 关键替换：`370/370` 0 处；`398/398` 2 处；`六组 30 次` 0 处；`详细对照` 0 处；`P≡ₒQ` 0 处；`本次已有的内核修订` 0 处；`理论原文与形式化审计` 0 处。
- 新内容：`1.1 相关工作`、`表 1`、`表 2`、`表 3`、`15.1 已完成证据`、`15.2 设计中的实验`、`15.3 限制与效度威胁` 各 1 处；`Abstract　` 1 处；`Keywords　` 1 处。
- 英文摘要：153 words（用户要求约 150–200）。
- 表格：表 1 17 行；表 2 20 行；表 3 8 行。表 2 已无 L 行号；表 3 第 1 行已改为“共享主题/展开事件反例”。
- 元数据：`author=lcr-yeyan`；`title=UTPMP Technical Report`；`revision=3`；`settings.xml` 的 `updateFields=true`。
- TOC：第二编条目已改为“版本档案与研究史（非同行评审补充材料）”；页码为 Word 域缓存，打开时应更新。

## 6. 有意未改 / 残余风险

- 标题未改：保留“统一可编程音乐生产理论”，用元数据行、摘要和 §1 明确“候选框架/研究草案/预印本”；避免破坏文档身份与目录。
- 图 1–3 未生成（E38 跳过）：没有用示意图或虚构内容填充。
- Faust 未加入参考文献：仓库没有可核对的完整条目，未编造出处。
- §14 未改成整表（E39 跳过）：保留两段正文，增补 18 项登记与 mix/PDC 说明，避免重排 257 张表与公式。
- 未拆分为 Paper I–IV：按 owner 的“technical report + preprint”定位保留 427 页结构。
- 未把附编改为在线补充材料：技术报告保留版本档案，仅改标签与编辑说明。
- commit hash 未写入正文：当前工作树含未提交的发布改动；发布打 tag 后再补。
- README 仍写 MIT，元数据行按 owner 指令写 GPL-3.0-or-later；发布前必须核对 LICENSE/README。
- `docProps/app.xml` 的 Pages/Words 为 Word 缓存；实际页数以 Word 重新计算为准。
- 原始 `article.docx` 已从仓库移除，正文来源注已改为“项目内部 archive（不随本稿发布）”。
- 表格总数为 260，不是 257：257 张原有表全部保留，新增 3 张主文表。
