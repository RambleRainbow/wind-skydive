# 第 2 轮实验记录（lab-notes）

时间统一为北京时间（UTC+8）。只写有依据的内容，查不到的写「未记录」。完整时间线见根目录 [LABLOG.md](../../LABLOG.md)。本记录于 2026-12-17 事后根据记录补写。

## 基本信息
- 轮次：第 2 轮
- 日期：2026-12-16 ～ 12-17
- 记录人：开源侦察员
- 记录日期：2026-12-17 事后补写

## 目的和假设
- 目的：用更难的多步题继续比较 Skydive 和 Freefall 的正确率和速度。
- 假设：未记录。

## 环境
| 项目 | 内容 | 依据 |
|---|---|---|
| 机器 | Mac mini（Mac16,10，Apple M4） | 2026-12-17 查询 |
| 屏幕分辨率 | 1920×1080 | 2026-12-17 查询；原始记录 results.md |
| macOS 版本 | 27.2.1（查询当天；测试当时版本未单独记录） | `sw_vers` |
| 万得版本 / bundle | 26.6.1 / `com.wind.mac.Windotd`，已登录 | Info.plist；原始记录 results.md |
| Skydive 版本 / bundle | 26.1214.1002552 / `com.openai.sky.dive`（查询当天） | Info.plist |
| Freefall 版本 | v0.2.0 | Info.plist；运行日志 |
| 模型与参数 | Skydive 自带（GPT-6.1 Terra）；Freefall chatgpt:gpt-6.1-terra，codex_effort=xhigh，decider=local | 原始记录 results.md；scripts/config/freefall-round-02.toml；运行日志 |

## 题目和标准答案
- 题目怎么定的：2026-12-16 出题 10 道多步题（v1，文件时间 19:37），按洪灵意见修订为 v2（文件时间 19:52），见 questions.md。
- 标准答案怎么取得的：出题人在测试机万得终端亲手操作取得并截图。v2 更正了 v1 Q2 的均线（v1 读的是 2 小时 K 线，不是日 K）。见 answers.md。
- 两边题面是否相同：题目相同；Freefall 题末多一句「不要使用万得自带的 AI 助手 Alice。」

## 规则
- 每题时限 / 回合上限：600 秒，超时算错；Freefall max_turns 80。Skydive 回合上限：未记录。
- 只读：不修改、导出、保存、发送、登出或交易。
- Alice：向 Alice 提问或使用 Alice 的回答算错。
- 每题开始时的万得状态：Freefall 命令行重跑时每题前重新打开万得；Skydive 万得新启动后连跑 10 题。
- 运行方式：Skydive 与第 1 轮相同；Freefall 正式结果用第 1 轮的命令行方式。

## 开始和结束时间
| 工具 | 开始 | 结束 | 依据 |
|---|---|---|---|
| Skydive | 2026-12-16 20:28 | 2026-12-16 20:39 | summary.log：20:28:50–20:38:56 |
| Freefall（命令行重跑，正式） | 2026-12-17 07:30 | 2026-12-17 08:50 | summary.log：07:30:03–08:50:45 |

## 结果
| 工具 | 答对 | 平均用时 | 超时 |
|---|---|---|---|
| Skydive | 10/10 | 37.6 秒（10 题平均） | 0 |
| Freefall | 3/10 | 答对的 3 题平均 140.7 秒 | 6 |

逐题明细见本目录 [results.md](results.md)。

## 偏差和异常
- 作废或未采用的运行：Freefall 在命令行重跑之前，先用菜单栏程序整屏模式跑过（3/10），又用后台模式跑过（0/10），用来排除「前台占用」这个因素；这两次数据不收录进仓库。Private mode 因点击被 `off_target_window` 拦截而放弃。之后按洪灵 2026-12-17 07:26 的要求，改回第 1 轮的命令行方式重跑，作为本轮 Freefall 正式结果。
- 与上一轮的差异：时限从 300 秒改为 600 秒；Freefall 每题重新打开万得。对可比性的影响见 LABLOG 3.6。
- 其他异常：无记录。

## 判分争议
- Freefall q8：答案内容正确，但被解析器拒收、没有交付，按第 1 轮 q7 先例记错。
- 短暂误入 Alice 标签、没有输入也没有使用回答，不判错：Freefall q1 约 9 秒；Skydive q2、q10 各约 3 秒。这是我方的判定，洪灵未明确裁定。

## 数据文件
- 本目录：questions.md、answers.md、results.md、prompts-skydive.txt、prompts-freefall.txt、skydive/、freefall/。
- 未收录的原始记录：未采用的 Freefall 运行、判分笔记、准备记录等，保存在测试机本地。

## 局限和后续
- 见 LABLOG 第 5、6 节。
