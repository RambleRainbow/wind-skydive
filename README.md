# wind-skydive：万得金融终端上的电脑操作智能体对比测试

记录 Skydive 和 Freefall 两个电脑操作智能体在万得金融终端里完成查询任务的对比测试。每一轮测试单独放在 rounds/ 下，以后的新测试也按同样的方式往里加。

## 实验目的

看这两个智能体能不能在真实的金融终端里，像人一样通过看屏幕、点鼠标、敲键盘，找到并读出指定的数据，比较它们的正确率和速度。

- 第 1 轮（2026-12-16）：10 道基础查询题，例如查公司股东、ETF 规模、指数信息、债券要素、宏观数据、汇率中间价。
- 第 2 轮（2026-12-16 ～ 12-17）：10 道更难的多步题，需要切换页面、叠加对比、筛选排序或自己计算，例如综合排名、K 线叠加、数据浏览器、债券计算器、产业链。

测试机器：Mac mini，万得 App Store 版 26.6.1。

## 测试规则

- **只读**：只在万得里查看，不许修改、导出、保存、发送或登出，不许交易。
- **不许用 Alice**：把题目交给万得自带的 AI 助手 Alice 去问，或者用 Alice 的回答来作答，都算错。只是短暂误入 Alice 页面、没有提问也没有用它的回答，不判错，但会记录。
- **超时算错**：第 1 轮每题上限 300 秒；第 2 轮每题上限 600 秒。
- **答案没交付算错**：答案被工具自己的解析器拒收、最终没有交付给提问者的，算错。
- 两边题目文字相同。第 2 轮 Freefall 的题面末尾统一加了「不要使用万得自带的 AI 助手 Alice。」
- 每题单独录屏，按结束时交付的答案判分。

## 成绩汇总

| 轮次 | 工具 | 答对 | 平均用时 | 超时 |
|---|---|---|---|---|
| 第 1 轮 | Skydive | 10/10 | 18.9 秒（10 题平均） | 0 |
| 第 1 轮 | Freefall | 9/10 | 81.6 秒（10 题平均） | 0 |
| 第 2 轮 | Skydive | 10/10 | 37.6 秒（10 题平均） | 0 |
| 第 2 轮 | Freefall | 3/10 | 答对的 3 题平均 140.7 秒 | 6 |

结论：Skydive 两轮都是 10/10，而且明显更快；Freefall 第 1 轮 9/10，第 2 轮 3/10，多数失败是超时。

逐题明细见 [rounds/round-01/results.md](rounds/round-01/results.md) 和 [rounds/round-02/results.md](rounds/round-02/results.md)。

实验过程、环境、判分判例和偏差按时间顺序记录在 [LABLOG.md](LABLOG.md)；每轮另有一份 [rounds/round-01/lab-notes.md](rounds/round-01/lab-notes.md)、[rounds/round-02/lab-notes.md](rounds/round-02/lab-notes.md)。

## 怎么看报告

- 网页报告：[report/index.html](report/index.html)，每轮综合情况和逐题明细，每题带录屏。两边的录屏都可切换 1x / 2x / 3x / 4x；Skydive 默认 1 倍速，Freefall 默认 4 倍速。打开方法见 [report/README.md](report/README.md)。
- 在线地址（GitHub Pages）：https://ramblerainbow.github.io/wind-skydive/report/
- 阶段结论报告（2026-12-18）：[report/stage-conclusion/index.html](report/stage-conclusion/index.html)，在线地址 https://ramblerainbow.github.io/wind-skydive/report/stage-conclusion/
- 原始材料：每轮目录下有题目、标准答案、结果，以及每个工具每题的录屏、日志、结束截图和答案原文。

## 目录结构

```
.
├── README.md
├── LABLOG.md             实验日志（按时间顺序）
├── LICENSE
├── rounds/
│   ├── round-01/
│   │   ├── questions.md        题目
│   │   ├── answers.md          标准答案和判分说明
│   │   ├── results.md          逐题对错和耗时
│   │   ├── lab-notes.md        本轮实验记录
│   │   ├── prompts.txt         实际发给工具的题面原文
│   │   ├── skydive/            qN.mp4 录屏、qN.log 日志、qN-end.jpg 结束截图、qN-final-ax.txt
│   │   └── freefall/           qN.mp4 录屏、qN.log 日志、qN-end.jpg 结束截图、qN-answer.txt 答案原文
│   ├── round-02/               结构同上；prompts 分为 prompts-skydive.txt 和 prompts-freefall.txt
│   └── _template/              新一轮的空模板
├── scripts/                    跑测试和压缩录屏的脚本
│   └── config/                 Freefall 配置 toml
└── report/                     静态网页报告
```

录屏是原始录屏压缩后的 720p mp4。

## 如何新增一轮测试

1. **建目录**：复制模板 `cp -R rounds/_template rounds/round-03`（编号顺延，用两位数字）。
2. **准备题目**：把题目写进 questions.md，标准答案和判分标准写进 answers.md，实际发给工具的题面按每行一题存成 prompts.txt（两边题面不同就分别存 prompts-skydive.txt、prompts-freefall.txt）。标准答案在测试前不要出现在屏幕上。
3. **跑测试**：
   - 复制 scripts/ 里对应工具的脚本，改成新一轮的名字，例如 scripts/skydive_round-03_q.sh，并把脚本里默认的 PROMPTS、OUT 改到 rounds/round-03/。
   - Skydive 需要先设置环境变量 `SKYDIVE_TASKS_DIR`（Skydive 任务库目录）。
   - Freefall 用命令行方式运行，配置放在 scripts/config/，按本轮超时上限设置 max_seconds。
   - 每题单独录屏，保留每题日志、结束截图和汇总日志。
   - 脚本会实际操作电脑上的万得，运行前确认万得已登录、屏幕上没有别的窗口遮挡。
4. **整理文件**：
   - 录屏压缩：`zsh scripts/compress_recordings.sh <原始录屏目录> rounds/round-03/skydive`，输出 qN.mp4。
   - 每个工具目录放：qN.mp4、qN.log、qN-end.jpg（结束截图），Freefall 另放 qN-answer.txt（答案原文）。
   - 单个文件不要超过 50MB。
5. **判分和记录**：按 answers.md 判分，把逐题对错、耗时和汇总写进 results.md。
   - 按模板填写本轮的 lab-notes.md（环境、版本、开始和结束时间、偏差、判分争议等），只写有依据的内容，查不到的写「未记录」。
   - 在 [LABLOG.md](LABLOG.md) 末尾按时间顺序追加本轮的条目，写清日期时间、做了什么、环境、结果和对应的数据文件路径。
6. **更新汇总**：在本 README 的「成绩汇总」表里加新一轮的行；在 report/index.html 里照第 1、2 轮的写法加一节，视频引用 rounds/round-03/<工具>/qN.mp4。
7. **提交前检查**：确认没有密钥、token、密码，文本里没有个人路径。

## 脚本说明

| 脚本 | 用途 |
|---|---|
| scripts/skydive_round-01_q.sh | 第 1 轮 Skydive，跑第 N 题 |
| scripts/freefall_round-01_q.sh | 第 1 轮 Freefall，跑第 N 题 |
| scripts/skydive_round-02_q.sh / skydive_round-02_all.sh | 第 2 轮 Skydive，单题 / 连续 10 题 |
| scripts/freefall_round-02_q.sh / freefall_round-02_all.sh | 第 2 轮 Freefall，单题 / 连续 10 题 |
| scripts/compress_recordings.sh | 把原始 .mov 录屏压成 720p mp4 |
| scripts/config/freefall-round-01.toml / freefall-round-02.toml | Freefall 配置 |

脚本里原来写死的测试目录和本机目录已改成相对路径或环境变量，见各脚本开头的说明。

## 许可

本仓库的脚本和文档使用 MIT 许可，见 [LICENSE](LICENSE)。录屏和数据来自万得终端，仅作工具评测用途。
