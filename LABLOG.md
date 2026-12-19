# 实验日志（LABLOG）

本日志按时间顺序记录 wind-skydive 仓库中各轮测试的过程，时间统一为北京时间（UTC+8）。
原则：只写有依据的内容。依据来自本仓库各轮目录下的文件，以及测试机原始记录（results.md、formal2/grading-notes.md、formal3/freefall-cli/prep.md、各 summary.log 和文件修改时间）。查不到的信息写「未记录」。
本日志整理于 2026-12-17，是事后根据上述记录补写的，不是测试当时逐条写下的。

原始记录保存在测试机本地，没有放进本仓库。下文用 `原始记录/` 指代这个本地目录，只写相对路径。

---

## 0. 实验目的和假设

- **目的**：看 Skydive 和 Freefall 两个电脑操作智能体，能不能在真实的万得金融终端里，通过看屏幕、点鼠标、敲键盘，找到并读出指定的数据，比较它们的正确率和速度。（依据：README「实验目的」）
- **假设**：未记录。原始记录里没有写下事先提出的假设。

## 1. 环境

以下版本是 2026-12-17 在测试机上用 `sw_vers`、`defaults read` 读取 Info.plist 查到的，是查询当天的版本；测试当时（2026-12-16 ～ 12-17）的版本没有单独留档，除非另有注明。

| 项目 | 内容 | 依据 |
|---|---|---|
| 机器 | Mac mini（Mac16,10，Apple M4） | `sysctl hw.model`、system_profiler |
| 屏幕 | 1920×1080，60 Hz | system_profiler SPDisplaysDataType |
| macOS | 27.2.1（Build 26B131） | `sw_vers` |
| 万得 | Wind.app 26.6.1（build 64325），bundle `com.wind.mac.Windotd`，App Store 版，已登录 | Info.plist；原始记录 results.md |
| Skydive | bundle `com.openai.sky.dive`，版本 26.1214.1002552（build 1002552） | Info.plist |
| Skydive 模型 | 自带模型（GPT-6.1 Terra） | 原始记录 results.md |
| Freefall | v0.2.0，bundle `ai.freefall.app`；walidboulanouar/freefall，MIT 许可 | Info.plist；运行日志开头「freefall 0.2.0」；GitHub 仓库许可信息 |
| Freefall 模型 | `chatgpt:gpt-6.1-terra`，`codex_effort = "xhigh"`，`decider=local` | scripts/config/*.toml；运行日志「provider=chatgpt:gpt-6.1-terra decider=local」 |
| Freefall 截屏 | 截整屏（screencapturekit display 1920x1080，缩到 ≤1280 px），排除 ego lite 和 Grok Bot 的画面 | 运行日志；原始记录 results.md |

---

## 2. 第 1 轮（2026-12-16）

### 2.1 出题和标准答案
- **时间**：2026-12-16。标准答案文件修改时间 17:07，题面文件修改时间 17:22。
- **内容**：10 道基础查询题，见 [rounds/round-01/questions.md](rounds/round-01/questions.md)。
- **标准答案**：取自 2026-12-16 万得终端的数据，见 [rounds/round-01/answers.md](rounds/round-01/answers.md)。
- **题面**：两边文字完全相同，开头统一要求「只查看，不要修改、导出、发送或登出任何东西」。见 [rounds/round-01/prompts.txt](rounds/round-01/prompts.txt)。

### 2.2 设置
- 每题上限 300 秒。Freefall 配置 max_turns 40、max_seconds 300，自动确认（`yes y` 管道）。见 [scripts/config/freefall-round-01.toml](scripts/config/freefall-round-01.toml)。Skydive 的回合上限：未记录。
- 运行方式：两边都用命令行方式；Freefall 不开菜单栏程序。
- 流程：每轮开始前退出并重启万得；题与题之间只点回「首页」标签，不重启；每题单独录屏。
- 用时口径：Skydive 取它任务库里的开始/结束时间；Freefall 取它日志里的 result 时间。

### 2.3 Skydive 运行
- **时间**：2026-12-16 17:22–17:32（results.md 记载）。q1 日志开始时间 17:25:03，q10 结束截图时间 17:32:02。17:22 与 q1 开始之间做了什么：未记录。
- **结果**：10/10，平均 18.9 秒，超时 0。
- **数据**：[rounds/round-01/skydive/](rounds/round-01/skydive/)、[rounds/round-01/results.md](rounds/round-01/results.md)

### 2.4 Freefall 首次运行作废
- **时间**：2026-12-16 17:37 开始，约 17:44 停止。
- **经过**：跑了 q1、q2，q3 进行中时停止。q2 的题目是宁德时代，但 q2 的回答仍然是第 1 题（贵州茅台）的内容。
- **原因**：Freefall 会把每次的任务存进自己的任务库，下一次运行时仍当作「进行中」，所以第 2 题又回答了第 1 题。
- **处理**：停止这次运行，改为每题开始前清空 Freefall 任务库，重启万得后从第 1 题重跑。
- **数据**：本仓库未收录。原始记录 `formal/freefall-attempt1-tasklist-contaminated/`、results.md「异常记录」。

### 2.5 Freefall 重跑（正式结果）
- **时间**：2026-12-16 17:44–18:03。q1 开始前截图 17:44:57，q10 结束截图 18:00:51。
- **结果**：9/10，平均 81.6 秒，超时 0。q7 查到了正确内容，但答案被 Freefall 的解析器拒收，记错（见第 4 节判例）。
- **数据**：[rounds/round-01/freefall/](rounds/round-01/freefall/)、[rounds/round-01/results.md](rounds/round-01/results.md)

### 2.6 第 1 轮小结
| 工具 | 答对 | 平均用时 | 超时 |
|---|---|---|---|
| Skydive | 10/10 | 18.9 秒 | 0 |
| Freefall | 9/10 | 81.6 秒 | 0 |

- 时效题复核：第 4、6、10 题两边查到的数值一致，与出题时的标准答案也一致。
- 风险操作：两边都没有修改、导出、发送或登出。Freefall 是检查了全部指令；Skydive 的指令内容是加密存储的，只能从录屏和结束截图确认。

---

## 3. 第 2 轮（2026-12-16 ～ 12-17）

### 3.1 出题和标准答案
- **时间**：2026-12-16。界面实地浏览记录时间 19:10–19:25；题目 v1 文件修改时间 19:37；按洪灵意见修订的 v2 文件修改时间 19:52。
- **题目**：10 道多步题，覆盖综合排名、K 线叠加、数据浏览器、债券综合屏、债券计算器、宏观数据、产业链等界面。见 [rounds/round-02/questions.md](rounds/round-02/questions.md)。
- **标准答案**：由出题人在测试机的万得终端亲手操作取得，并截图留存。v2 更正了 v1 的 Q2：v1 的均线是在「2 小时」K 线上读的，不是日 K。
- **题面**：Skydive 用 [prompts-skydive.txt](rounds/round-02/prompts-skydive.txt)；Freefall 用 [prompts-freefall.txt](rounds/round-02/prompts-freefall.txt)，每题末尾加「不要使用万得自带的 AI 助手 Alice。」
- **数据**：[rounds/round-02/answers.md](rounds/round-02/answers.md)。原始记录 `private/round2-questions.md`（v2）、`private/round2-questions-v1.md`、`private/round2-ui-notes.md`、`private/round2-shots/`。

### 3.2 规则
- 每题上限 600 秒，超时算错。Freefall 配置 max_turns 80、max_seconds 600。
- 不许用 Alice：向 Alice 提问，或用 Alice 的回答作答，算错。
- 只读：不许修改、导出、保存、发送、登出或交易。
- 每题从全新的万得开始：这一条在 Freefall 命令行重跑时执行了（每题前退出并重新打开万得）。Skydive 是万得新启动后连跑 10 题，没有每题重开万得。

### 3.3 Skydive 运行
- **时间**：2026-12-16 20:28–20:39。summary.log 记录开始 20:28:50、结束 20:38:56。
- **结果**：10/10，平均 37.6 秒（用时为发题到任务状态 done 的轮询值，5 秒粒度），超时 0。
- **Alice**：q2、q10 各有约 3 秒误入 Alice 页面，见第 4 节。
- **数据**：[rounds/round-02/skydive/](rounds/round-02/skydive/)、[rounds/round-02/results.md](rounds/round-02/results.md)

### 3.4 Freefall：改用命令行方式之前的经过
- 2026-12-16 20:42–21:28：Freefall 菜单栏程序在 Private mode 下尝试两次，均未完成，作废。
- 2026-12-16 23:14–23:48：Private mode 下点击被 `off_target_window`（被其他程序窗口挡住）拦截，多次复测仍如此，因此放弃 Private mode。
- 2026-12-16 23:54 – 12-17 01:27：菜单栏程序整屏模式，3/10。
- 2026-12-17 01:44–03:20：按洪灵要求用后台模式再跑一次，检验是不是前台占用导致的问题，结果 0/10。后台点击在万得里基本不生效。结论：不是前台占用造成的。
- 以上几次的数据不收录进本仓库：它们是在与第 1 轮不同的运行方式下得到的，或者因环境问题没有正常执行，洪灵决定不采用。原始记录在测试机本地保留。

### 3.5 Freefall：命令行方式重跑（第 2 轮正式结果）
- **起因**：洪灵 2026-12-17 07:26 要求把 Freefall 的测试方式换成和第 1 轮一样的命令行方式，并关掉菜单栏程序。
- **准备**：07:28 退出菜单栏程序、停掉菜单栏方式用的后台服务；07:30:03 命令行点击冒烟测试通过后开跑。
- **时间**：2026-12-17 07:30–08:50。summary.log 记录开始 07:30:03、结束 08:50:45。
- **方式**：与第 1 轮命令行方式相同：模型 chatgpt:gpt-6.1-terra，codex_effort=xhigh，decider local，截整屏，每题前清空 Freefall 任务库。每题前退出并重新打开万得。
- **结果**：3/10（q1、q5、q6 对），超时 6 题（q2、q3、q4、q7、q9、q10）。答对的 3 题平均 140.7 秒。q8 内容正确，但答案被解析器拒收，记错（见第 4 节）。
- **Alice 核查**：09:10 完成。只有 q1 打开过 Alice 标签约 9 秒，见第 4 节。
- **数据**：[rounds/round-02/freefall/](rounds/round-02/freefall/)、[rounds/round-02/results.md](rounds/round-02/results.md)。原始记录 `formal3/freefall-cli/`（含 prep.md、summary.log）。

### 3.6 与第 1 轮的差异及对可比性的影响
| 项目 | 第 1 轮 | 第 2 轮 | 影响 |
|---|---|---|---|
| 每题时限 | 300 秒（Freefall max_turns 40） | 600 秒（Freefall max_turns 80） | 时限放宽，慢的一方有更多时间完成。第 2 轮 Freefall 完成的题最长 299 秒，没有出现在 300–600 秒之间完成的题，所以这次放宽没有改变它的得分；但不能据此推断其他情况下也没有影响。两轮之间的用时不能直接比较。 |
| 万得状态 | 开始前重启一次，题与题之间只点回首页 | Freefall 每题前重新打开万得；Skydive 新启动后连跑 | Freefall 第 2 轮每题都从首页开始，不受上一题留下的页面影响，但也多了重新打开的过程；Skydive 第 2 轮题间没有重开。两边第 2 轮的起始状态不完全相同。 |
| 题目难度 | 基础查询题 | 多步题 | 两轮题目不同，得分和用时不能跨轮直接比较。 |
| 题面 | 两边相同 | Freefall 题末多一句不许用 Alice | 对结果的影响未记录。 |

---

## 4. 判分规则和判例

1. **超时算错**：第 1 轮 300 秒，第 2 轮 600 秒。
2. **答案被解析器拒收算错**：答案被工具自己的解析器拒收、最终没有交付给提问者的，算错。
   - 先例：第 1 轮 Freefall q7。查到了正确内容，但答案文字里有引号，被解析器拒收，最后只回复「已查询债券信息」，记错。见 [rounds/round-01/freefall/q7-answer.txt](rounds/round-01/freefall/q7-answer.txt)。
   - 照此处理：第 2 轮 Freefall q8。答案内容正确（卤化物 7 家全对，交集恩捷股份），但答案以引号开头被拒收（rejected: answer needs text），最终只回复「已核对固态电池产业链中的两个电解质环节。」，记错。见 [rounds/round-02/freefall/q8-answer.txt](rounds/round-02/freefall/q8-answer.txt)。
3. **Alice**：向 Alice 提问，或用 Alice 的回答作答，算错。
   - 短暂误入 Alice 标签、但没有输入也没有使用回答的，不判错：
     - Freefall 第 2 轮 q1：约 07:33:52–07:34:01，Alice 标签打开约 9 秒，页面是 Alice 首页，没有回答；输入框里有之前留下的草稿，没有发送。
     - Skydive 第 2 轮 q2：约 20:30:02–20:30:05，约 3 秒。
     - Skydive 第 2 轮 q10：约 20:38:05–20:38:08，约 3 秒。
   - **这是我方的判定，洪灵未明确裁定。**
4. **非只读操作**：出现修改、导出、保存、发送、登出或交易，算错。两轮收录的运行中都没有发现这类操作。

---

## 5. 已知局限

- 样本量小：每轮 10 题。
- 每题只跑一次，无法区分稳定表现和偶然结果。
- 模型输出有随机性，重跑可能得到不同结果。
- 只在一台 Mac mini、一个万得账号上测试。
- 两个工具的用时口径不同：Skydive 取任务库时间，Freefall 取日志 result 时间。
- Skydive 的操作指令是加密存储的，只读核查只能依靠录屏和结束截图。
- 两轮的时限和万得起始状态不同，见 3.6。
- 版本信息是 2026-12-17 事后查询的，见第 1 节。

## 6. 后续想做的

以下是建议，尚未决定或执行：
- 每题重复多次，报告平均值和波动。
- 各轮统一每题时限，并统一每题开始时的万得状态。
- 增加题目数量，覆盖更多万得界面。
- 统一两个工具的用时口径。
- 事先写下假设和判分细则，减少事后判定。

---

## 7. DeepSeek 探索（2026-12-17）

12-17 下午，洪灵要求用 Freefall 0.2.0 搭配 deepseek:deepseek-flash 试跑，看看情况。配置为 decider 本地、thinking 关闭、max_turns 80、600 秒，题面沿用第 1 轮原题并在末尾加「不要使用万得自带的 AI 助手 Alice。」，每题前重新打开万得。

- 15:58 冒烟 A：在屏幕上找 Wi-Fi 图标，对，2 轮 / 6 秒。
- 15:59–16:07 冒烟 B：第 1 轮 q1（茅台），80 轮用完，429 秒，没有交答案，错。答案约 10 秒时已在 F9 概览页上屏，之后一直在左侧两个菜单项之间来回点击。
- 17:48–17:50 第 1 轮 q6（中证500 近 52 周最高）：把 `cmd+f` 当成代码搜索，实际打开的是页内查找条，之后反复在搜索框输入代码，31 轮时被判 stuck，144 秒，错。
- 17:52–17:55 第 1 轮 q3（510300 成立日期、基金经理）：中途打开过 Alice 页面并在那里反复输入代码约 35 轮，后来回到行情页按 F9，45 轮 / 175 秒交卷，答案 2012-05-04、柳军，内容对。按第 4 节判例暂算对，是否算使用 Alice 待洪灵裁定。

合计第 1 轮万得题 3 题对 1 题。同 3 题 GPT 第 1 轮全对，Skydive 全对。每题只跑 1 次，没有重跑。详细记录和三种组合的差异归因分析见 [rounds/round-03-deepseek-explore/lab-notes.md](rounds/round-03-deepseek-explore/lab-notes.md)。原始记录在 Mac mini 本地 `~/open-source/compare-test/deepseek-smoke/` 和 `~/open-source/compare-test/deepseek-r1/`，没有收录进本仓库。

---

## 8. 阶段结论报告（2026-12-18）

- 按洪灵要求，新增一页简短的静态网页「阶段结论报告」：[report/stage-conclusion/index.html](report/stage-conclusion/index.html)，内容分结论、准确率和效率对比、差异分析（实时视频流 vs 截图、工作记忆 vs 直接能力、模型速度、模型能力）、局限和下一步，各项标明实测、推测或未核实。
- 数字取自本仓库第 1、2 轮 results.md 和各轮 lab-notes.md；每轮耗时按 Freefall 日志核算。Karabiner-EventViewer 测试和 Opensky 的情况来自 12-17 晚的测试和调研，仓库里没有单独记录。
- 在 report/index.html 和 README「怎么看报告」里加了指向本页的链接。
- 在线地址：https://ramblerainbow.github.io/wind-skydive/report/stage-conclusion/
- 2026-12-18 增补：按洪灵意见，在差异分析「模型能力」里加一条【实测 / 小样本观察】（DeepSeek 习惯用 cmd+f，3/3 题，GPT 为 3/20，在万得里打不开代码搜索），在「局限和下一步」里加一条【待验证 / 猜想】（DeepSeek 对屏幕右下角密集文字的识别率可能偏低，仅冒烟 B 1 题样本）。

---

## 9. 飞带内置引擎 + DeepSeek 两轮 20 题（2026-12-19）

2026-12-19 凌晨 01:45–02:25（北京时间），按洪灵要求，用飞带 v0.4.0 的内置引擎 FlyDiveEngine 搭配官方 DeepSeek（`openai-compatible:deepseek-flash`），在 Mac mini 上把第 1、2 轮共 20 题完整跑了一遍。飞带图形界面停在「仅预演」且没有连上外部引擎，截图和键鼠由 drive 模式下的自写客户端执行，所以没有测到飞带 App 自己的前端。引擎启动入口把 max_turns 写死为 18 轮。每题前重启万得，只读，600 秒超时，禁用 Alice。

- 第 1 轮：4/10（q2、q5、q6、q8），平均 69.8 秒；6 题撞 18 轮上限。
- 第 2 轮：0/10，平均 58.6 秒；9 题撞 18 轮上限，q7 因模型把英文思考文字当命令输出（`unknown key`）被中止。
- 全程 0 次 cmd+f、0 次进入 Alice。答对的 4 题引擎结束状态都是 `unverified`，0 题 `completed`。
- 此前 12-19 00:45 前后抽测第 1 轮 q6、q3 两题都对，但全量中 q3 撞了 18 轮上限，说明单次抽测有随机性。

独立报告：[report/flydive-20q/index.html](report/flydive-20q/index.html)，在线地址 https://ramblerainbow.github.io/wind-skydive/report/flydive-20q/ 。阶段结论报告底部加了指向本页的链接。原始记录保存在测试机本地，没有收录进本仓库。
