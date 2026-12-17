#!/bin/zsh
# 第 2 轮 Freefall：顺序跑 1–10 题。
export PATH=$HOME/.local/bin:/opt/homebrew/bin:$PATH
B=$(cd "$(dirname "$0")/.." && pwd); cd "$B"
OUT=${OUT:-$B/rounds/round-02/freefall}; mkdir -p "$OUT"
echo "freefall round-02 (CLI) start $(date '+%F %T')" >> "$OUT/summary.log"
for n in 1 2 3 4 5 6 7 8 9 10; do zsh "$B/scripts/freefall_round-02_q.sh" $n; sleep 3; done
echo "freefall round-02 (CLI) end $(date '+%F %T')" >> "$OUT/summary.log"
