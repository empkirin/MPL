# MPL Public Release Regression Report

日期：2026-12-06  
版本：Compiler **0.5.0-beta**、Language **0.4.0**、Stdlib **0.4.0**、MPL Studio **0.1.0**

本报告记录公开仓库首次发布前的实测状态。所有数字来自对当前工作树的直接构建与运行，
不沿用任何历史报告。

## 1. 测试

| 配置 | 测试数 | 结果 | 命令 |
| --- | --- | --- | --- |
| 默认（`MPL_BUILD_EXPERIMENTAL_AI=ON`），Release | **399/399** | 通过 | `build/Release/mpl_tests.exe` |
| 默认，Debug | 399/399 | 通过 | `build/Debug/mpl_tests.exe` |
| Core-only（OFF），Release | **370/370** | 通过 | `build-core-only/Release/mpl_tests.exe` |
| CTest | 2/2 | 通过 | `mpl_core_tests` + `mpl_architecture_independence` |

与 V0.5.0-beta（2026-11-25，346/346）相比新增 53 项，集中在列表索引与切片、
`tie`、标准库契约、信号图时延补偿、音频分析的跨块大小比较，以及调用深度预算的
栈安全回归。Core-only 配置的 370 项为 399 项减去实验层专属的 29 项：`test_lab`（19）、
`test_repair`（5）、`test_stats`（2）这三个文件整体排除，另加 `test_knowledge` 中 3 个
`#if defined(MPL_EXPERIMENTAL_AI)` 用例。

## 2. MRP-001 参考工程

```text
mplc build examples/math-rock.mpl
  tempo      132 bpm, meter 7/8, key D minor
  music IR   144 objects
  production 4 tracks, 14 clips, 247 notes
  duration   10 whole notes (18.18 s)
```

| 指标 | 实测值 | 与 V0.5.0-beta 报告 |
| --- | --- | --- |
| 采样帧数 @48 kHz | **921,818** | 一致 |
| Sample Peak | **-3.64 dBFS** | 一致 |
| True Peak | **-3.26 dBTP** | 一致 |
| Integrated Loudness | **-15.69 LUFS** | 一致 |
| Clipped / Non-finite | 否 / 否 | 一致 |
| Crest factor | 14.40 dB | — |

理论值 18.1818 s × 48,000 + 1.0 s 尾音 = 921,818 帧，与实测逐帧一致。

## 3. 架构独立性

```text
mpl_core        -> (none)
mpl_knowledge   -> mpl_core
mpl_experiment  -> mpl_core, mpl_knowledge, winhttp (Windows only)
mpl_demo        -> mpl_core
mplc            -> mpl_demo -> mpl_core
mpl_tests       -> all (test-only)
```

- `mpl_core` 不链接 `mpl_knowledge`、`mpl_experiment` 或 `winhttp`；
- `mpl_knowledge` 不链接 `mpl_experiment`；
- OFF 构建不生成 `mpl_experiment` 与 `mpl_lab`；
- CTest 的 `mpl_architecture_independence` 对直接与传递链接做机器检查。

## 4. 编辑器

| 检查 | 结果 |
| --- | --- |
| `tsc -b`（`web/`） | 通过，0 错误 |
| `vite build` | 通过（在非受限环境下）；受限沙箱中日志为 esbuild `spawn EPERM`，属环境限制 |
| `pnpm dev` 桥接 | 需要 `build/Release/mplc(.exe)` 或 `MPLC` 环境变量 |

## 5. 版本一致性

| 位置 | 值 |
| --- | --- |
| `CMakeLists.txt` `project()` | 0.5.0 |
| `mplc` 版本字符串 | 0.5.0-beta |
| `stdlib/manifest.json` | stdlib 0.4.0 / language 0.4.0 / compiler 0.5.0-beta |
| `web/package.json` | mpl-studio 0.1.0 |
| `web/src-tauri/Cargo.toml`、`tauri.conf.json` | 0.1.0 |

`CMakeLists.txt` 的 `0.5.0` 与 CLI 的 `0.5.0-beta` 是有意的：CMake 的项目版本字段
不接受预发布后缀，语言侧版本以 `stdlib/manifest.json` 与 CLI 为准。

## 6. 公开前的已知限制

- 无 `append/fold/filter` 通用列表组合；
- `tie` 尚无 voice/continuation performance 层；
- 标准库契约的前置条件未全部机器化；
- 未进行 V0.5 held-out 或真实模型确认性实验；
- 参考音频后端为离线实现，不是低延迟引擎。

这些限制同时记录在 `README.md`、`docs/technical-debt.md` 与论文主文。

## 7. 复现命令

```powershell
cmake -S . -B build -DMPL_BUILD_EXPERIMENTAL_AI=ON
cmake --build build --config Release --target mplc mpl_tests
build\Release\mpl_tests.exe

cmake -S . -B build-core-only -DMPL_BUILD_EXPERIMENTAL_AI=OFF
cmake --build build-core-only --config Release --target mplc mpl_tests
build-core-only\Release\mpl_tests.exe

build\Release\mplc.exe build examples\math-rock.mpl -o out\mrp-001
build\Release\mplc.exe analyze out\mrp-001\math-rock.wav --json
```

## 8. 从提交导出后重建的验证（portability）

发布前的验证不只在本机工作树内进行。把 `HEAD` 用 `git archive` 导出到一个全新目录、
从零配置并构建后，首次得到 **392/399**，暴露出三个只在"陌生检出目录"下才出现的缺陷：

| # | 现象 | 根因 | 修复 |
| --- | --- | --- | --- |
| 1 | 7 个 golden 测试失败（`ReferenceExampleGoldenArtifacts`、`CoreDemoGolden*`、`TemporalDemoGoldenArtifacts`、`AudioExampleRendersAndGoldenStats`、`ProductionDemoRendersGoldenStats`、`CoreAstGolden`） | `.gitattributes` 只有 `* text=auto`，`git archive`/检出在 Windows 上把 `tests/golden/**` 改写成 CRLF；测试按字节比较 | `tests/golden/** -text` 保持逐字节不变 |
| 2 | `CoreAstGolden` 仍失败，AST 中 `offset`/`length` 整体偏移 | 文本仍可能被转成 CRLF，源码偏移随之改变 | `.gitattributes` 改为 `* text=auto eol=lf`，索引、工作树与 archive 一律 LF |
| 3 | `CoreAstGolden` 仍失败，`file` 字段为检出目录的绝对路径 | golden 里嵌入了 `MPL_EXAMPLES_DIR` 的绝对路径 | 测试在比较前把绝对路径归一化为 `examples/core.mpl`（同时匹配 JSON 转义与正斜杠形式），重新生成 golden |

修复后，同一导出目录从零配置、构建、测试全部通过：

```text
exported files: 1046
399/399 tests passed
100% tests passed, 0 tests failed out of 2      (CTest)
MRP-001: 144 objects / 4 tracks / 14 clips / 247 notes / 921,818 frames
         -3.64 dBFS / -3.26 dBTP / -15.69 LUFS
```

这条路径现在是发布前的标准检查：`git archive HEAD` → 新目录 → configure → build →
test。它保证"在本机能过"与"在别人的机器上能过"是同一件事。
