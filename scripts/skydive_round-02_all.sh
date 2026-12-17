#!/bin/zsh
# 第 2 轮 Skydive：顺序跑 1–10 题。需要先设置 SKYDIVE_TASKS_DIR。
export PATH=$HOME/.local/bin:/opt/homebrew/bin:$PATH
B=$(cd "$(dirname "$0")/.." && pwd); cd "$B"
OUT=${OUT:-$B/rounds/round-02/skydive}; mkdir -p "$OUT"
echo "skydive run start $(date '+%F %T')" >> "$OUT/summary.log"
for n in 1 2 3 4 5 6 7 8 9 10; do zsh "$B/scripts/skydive_round-02_q.sh" $n; sleep 3; done
echo "skydive run end $(date '+%F %T')" >> "$OUT/summary.log"
