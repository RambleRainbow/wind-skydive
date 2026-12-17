#!/bin/zsh
# 第 2 轮 Freefall（命令行方式，同第 1 轮）：跑第 N 题。用法：zsh scripts/freefall_round-02_q.sh N
# 与第 1 轮脚本的区别：题目用 prompts-freefall.txt（题末带「不要使用万得自带的 AI 助手 Alice。」）；
# 每题开始前退出并重新打开万得，保证每题从全新的万得开始；每题上限 600 秒（外层 timeout 620）。
# 运行前请退出 Freefall 菜单栏程序。可用环境变量：PROMPTS、OUT、FREEFALL_PY、CONFIG
export PATH=$HOME/.local/bin:/opt/homebrew/bin:$PATH
B=$(cd "$(dirname "$0")/.." && pwd); N=$1; cd "$B"
PROMPTS=${PROMPTS:-$B/rounds/round-02/prompts-freefall.txt}
OUT=${OUT:-$B/rounds/round-02/freefall}; mkdir -p "$OUT"
CONFIG=${CONFIG:-$B/scripts/config/freefall-round-02.toml}
FREEFALL_PY=${FREEFALL_PY:-/Applications/Freefall.app/Contents/Resources/brain/python/bin/python3}
Q=$(sed -n "$N"p "$PROMPTS")
sqlite3 ~/.freefall/tasks.sqlite "delete from notes; delete from history; delete from tasks;"
osascript -e 'tell application "Calculator" to quit' 2>/dev/null
osascript -e 'tell application "Raycast" to close windows' >/dev/null 2>&1
osascript -e 'tell application id "com.wind.mac.Windotd" to quit'
for i in $(seq 1 30); do sleep 1; pgrep -x Wind >/dev/null || break; done
sleep 2; open -b com.wind.mac.Windotd; sleep 25
osascript -e 'tell application id "com.wind.mac.Windotd" to activate'; sleep 2
screencapture -x "$OUT/q$N-before.png"
screencapture -v -C -x "$OUT/q$N.mov" >/dev/null 2>&1 & REC=$!
sleep 2
T0=$(date +%s); echo "start $(date '+%F %T')" > "$OUT/q$N.log"
yes y | FREEFALL_CODEX_EFFORT=xhigh timeout 620 "$FREEFALL_PY" -c "import sys; from freefall.cli import main; sys.exit(main())" run --config "$CONFIG" --provider chatgpt:gpt-6.1-terra --decider local --live --yes-live --text "$Q" >> "$OUT/q$N.log" 2>&1
RC=$?; T1=$(date +%s)
sleep 3; screencapture -x "$OUT/q$N-end.png"
sleep 1; kill -INT $REC; sleep 4
echo "RESULT q$N rc=$RC secs=$((T1-T0)) $(grep -E 'result:' "$OUT/q$N.log" | tail -1)" | tee -a "$OUT/summary.log"
