#!/bin/zsh
# 第 1 轮 Freefall（命令行方式）：跑第 N 题。用法：zsh scripts/freefall_round-01_q.sh N
# 依赖：macOS、Freefall.app（自带 python）、sqlite3、timeout（brew install coreutils 或 brew install grep 之外的 gnu 工具）、orca 命令行。
# 可用环境变量：PROMPTS、OUT、FREEFALL_PY（Freefall 自带 python 路径）、CONFIG
export PATH=$HOME/.local/bin:/opt/homebrew/bin:$PATH
B=$(cd "$(dirname "$0")/.." && pwd); N=$1; cd "$B"
PROMPTS=${PROMPTS:-$B/rounds/round-01/prompts.txt}
OUT=${OUT:-$B/rounds/round-01/freefall}; mkdir -p "$OUT"
CONFIG=${CONFIG:-$B/scripts/config/freefall-round-01.toml}
FREEFALL_PY=${FREEFALL_PY:-/Applications/Freefall.app/Contents/Resources/brain/python/bin/python3}
Q=$(sed -n "$N"p "$PROMPTS")
sqlite3 ~/.freefall/tasks.sqlite "delete from notes; delete from history; delete from tasks;"  # 每题独立，清掉上一题遗留任务
osascript -e 'tell application "Calculator" to quit' 2>/dev/null
osascript -e 'tell application "Raycast" to close windows' >/dev/null 2>&1
osascript -e 'tell application id "com.wind.mac.Windotd" to activate'; sleep 1
orca computer click --app com.wind.mac.Windotd --x 28 --y 81 --no-screenshot >/dev/null 2>&1; sleep 2
screencapture -x "$OUT/q$N-before.png"
screencapture -v -C -x "$OUT/q$N.mov" >/dev/null 2>&1 & REC=$!
sleep 2
T0=$(date +%s)
yes y | FREEFALL_CODEX_EFFORT=xhigh timeout 320 "$FREEFALL_PY" -c "import sys; from freefall.cli import main; sys.exit(main())" run --config "$CONFIG" --provider chatgpt:gpt-6.1-terra --decider local --live --yes-live --text "$Q" > "$OUT/q$N.log" 2>&1
RC=$?; T1=$(date +%s)
sleep 3; screencapture -x "$OUT/q$N-end.png"
sleep 1; kill -INT $REC; sleep 4
echo "RESULT q$N rc=$RC secs=$((T1-T0)) $(grep -E 'result:' "$OUT/q$N.log" | tail -1)" | tee -a "$OUT/summary.log"
