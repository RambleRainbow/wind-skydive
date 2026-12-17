#!/bin/zsh
# 第 1 轮 Skydive：跑第 N 题。用法：zsh scripts/skydive_round-01_q.sh N
# 在仓库根目录运行。依赖：macOS、orca 命令行、sqlite3、已登录的万得和 Skydive。
# 可用环境变量覆盖：
#   PROMPTS            题目文件（每行一题），默认 rounds/round-01/prompts.txt
#   OUT                输出目录，默认 rounds/round-01/skydive
#   SKYDIVE_TASKS_DIR  Skydive 任务库所在目录（~/Library/Application Support/com.openai.sky.dive/Tasks/<本机任务目录>）
#   SKYDIVE_APP        Skydive.app 路径，默认 ~/.codex/skydive/Skydive.app
#   TIMEOUT            每题上限秒数，默认 300
export PATH=$HOME/.local/bin:/opt/homebrew/bin:$PATH
B=$(cd "$(dirname "$0")/.." && pwd); N=$1
PROMPTS=${PROMPTS:-$B/rounds/round-01/prompts.txt}
OUT=${OUT:-$B/rounds/round-01/skydive}; mkdir -p "$OUT"
TIMEOUT=${TIMEOUT:-300}
SKYDIVE_APP=${SKYDIVE_APP:-$HOME/.codex/skydive/Skydive.app}
: ${SKYDIVE_TASKS_DIR:?请先设置 SKYDIVE_TASKS_DIR 为 Skydive 任务库目录}
TD=$SKYDIVE_TASKS_DIR
Q=$(sed -n "$N"p "$PROMPTS")
lastid() { cp "$TD"/primary.sqlite3* /tmp/sd/ 2>/dev/null; sqlite3 /tmp/sd/primary.sqlite3 "select id||'|'||json_extract(record,'$.state')||'|'||json_extract(record,'$.reason')||'|'||json_extract(record,'$.activated')||'|'||ifnull(json_extract(record,'$.deactivated'),'') from tasks order by id desc limit 1"; }
mkdir -p /tmp/sd
osascript -e 'tell application "Calculator" to quit' 2>/dev/null
osascript -e 'tell application "Raycast" to close windows' >/dev/null 2>&1
# 回到万得首页标签
osascript -e 'tell application id "com.wind.mac.Windotd" to activate'; sleep 1
orca computer click --app com.wind.mac.Windotd --x 28 --y 81 --no-screenshot >/dev/null 2>&1; sleep 2
screencapture -x "$OUT/q$N-before.png"
PREV=$(lastid | cut -d'|' -f1)
screencapture -v -C -x "$OUT/q$N.mov" >/dev/null 2>&1 & REC=$!
sleep 2
open "$SKYDIVE_APP"; sleep 2
IDX=$(orca computer get-app-state --app com.openai.sky.dive --no-screenshot 2>/dev/null | grep "text entry area" | head -1 | awk '{print $1}')
orca computer set-value --app com.openai.sky.dive --element-index $IDX --value "$Q" --no-screenshot >/dev/null 2>&1; sleep 1
orca computer press-key --app com.openai.sky.dive --key Return --no-screenshot >/dev/null 2>&1
T0=$(date +%s); echo "start $(date '+%F %T') idx=$IDX prev=$PREV" > "$OUT/q$N.log"
STATUS=timeout
while [ $(( $(date +%s)-T0 )) -lt $TIMEOUT ]; do
  sleep 3
  L=$(lastid); ID=$(echo $L | cut -d'|' -f1); ST=$(echo $L | cut -d'|' -f2)
  echo "--- t=$(( $(date +%s)-T0 )) task=$L" >> "$OUT/q$N.log"
  orca computer get-app-state --app com.openai.sky.dive --no-screenshot 2>/dev/null | sed -n '/^0 /,$p' >> "$OUT/q$N.log"
  if [ "$ID" != "$PREV" ] && [ -n "$ID" ] && [ "$ST" != "active" ]; then STATUS=$ST; break; fi
done
T1=$(date +%s)
if [ $STATUS = timeout ]; then
  SI=$(orca computer get-app-state --app com.openai.sky.dive --no-screenshot 2>/dev/null | grep "button Stop Skydive" | awk '{print $1}')
  orca computer click --app com.openai.sky.dive --element-index $SI --no-screenshot >/dev/null 2>&1
fi
sleep 4; screencapture -x "$OUT/q$N-end.png"
orca computer get-app-state --app com.openai.sky.dive --no-screenshot 2>/dev/null | sed -n '/^0 /,$p' > "$OUT/q$N-final-ax.txt"
sleep 2; kill -INT $REC; sleep 4
echo "RESULT q$N status=$STATUS secs=$((T1-T0)) task=$(lastid)" | tee -a "$OUT/q$N.log" "$OUT/run.log"
