# 第 1 轮实验记录（lab-notes）

时间统一为北京时间（UTC+8）。只写有依据的内容，查不到的写「未记录」。完整时间线见根目录 [LABLOG.md](../../LABLOG.md)。本记录于 2026-12-17 事后根据记录补写。

## 基本信息
- 轮次：第 1 轮
- 日期：2026-12-16
- 记录人：开源侦察员
- 记录日期：2026-12-17 事后补写

## 目的和假设
- 目的：比较 Skydive 和 Freefall 在万得金融终端里完成查询任务的正确率和速度。
- 假设：未记录。

## 环境
| 项目 | 内容 | 依据 |
|---|---|---|
| 机器 | Mac mini（Mac16,10，Apple M4） | 2026-12-17 查询 |
| 屏幕分辨率 | 1920×1080 | 2026-12-17 查询 |
| macOS 版本 | 27.2.1（查询当天；测试当时版本未单独记录） | `sw_vers` |
| 万得版本 / bundle | 26.6.1 / `com.wind.mac.Windotd`，已登录 | Info.plist；原始记录 results.md |
| Skydive 版本 / bundle | 26.1214.1002552 / `com.openai.sky.dive`（查询当天） | Info.plist |
| Freefall 版本 | v0.2.0 | Info.plist；运行日志 |
| 模型与参数 | Skydive 自带（GPT-6.1 Terra）；Freefall chatgpt:gpt-6.1-terra，codex_effort=xhigh，decider=local | 原始记录 results.md；scripts/config/freefall-round-01.toml；运行日志 |

## 题目和标准答案
- 题目怎么定的：10 道基础查询题，见 questions.md。出题过程细节：未记录。
- 标准答案怎么取得的：取自 2026-12-16 万得终端的数据，见 answers.md。
- 两边题面是否相同：完全相同，见 prompts.txt。

## 规则
- 每题时限 / 回合上限：300 秒；Freefall max_turns 40。Skydive 回合上限：未记录。
- 只读：只查看，不修改、导出、发送或登出。
- Alice：题面中没有提到 Alice。
- 每题开始时的万得状态：每轮开始前重启万得，题与题之间只点回首页。
- 运行方式：两边命令行方式；Freefall 不开菜单栏程序，自动确认。

## 开始和结束时间
| 工具 | 开始 | 结束 | 依据 |
|---|---|---|---|
| Skydive | 17:22 | 17:32 | 原始记录 results.md；q1 日志开始 17:25:03 |
| Freefall（首次，作废） | 17:37 | 约 17:44 | 原始记录 results.md；作废目录文件时间 |
| Freefall（重跑，正式） | 17:44 | 18:03 | 原始记录 results.md |

## 结果
| 工具 | 答对 | 平均用时 | 超时 |
|---|---|---|---|
| Skydive | 10/10 | 18.9 秒 | 0 |
| Freefall | 9/10 | 81.6 秒 | 0 |

逐题明细见本目录 [results.md](results.md)。

## 偏差和异常
- 作废或重跑的运行：Freefall 首次运行（17:37 开始）作废。Freefall 会把上次任务存进任务库并当作「进行中」，导致 q2 又回答了第 1 题。改为每题开始前清空任务库，重启万得后从 q1 重跑。作废材料未收录进仓库。
- 与计划或上一轮的差异：无上一轮。
- 其他异常：无记录。

## 判分争议
- Freefall q7：查到了正确内容，但答案被解析器拒收，没有交付，记错。此后作为「答案被解析器拒收算错」的先例。
- 是否经洪灵裁定：未记录。

## 数据文件
- 本目录：questions.md、answers.md、results.md、prompts.txt、skydive/、freefall/。
- 未收录的原始记录：作废的首次运行、开始前截图、Freefall 逐步记录等，保存在测试机本地。

## 局限和后续
- 见 LABLOG 第 5、6 节。
