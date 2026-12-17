#!/bin/zsh
# 把一个目录里的原始录屏 qN.mov 压成 720p H.264 mp4（与仓库中已有录屏同样参数）。
# 用法：zsh scripts/compress_recordings.sh <原始录屏目录> <输出目录>
# 例：  zsh scripts/compress_recordings.sh ~/rounds-raw/round-03/skydive rounds/round-03/skydive
set -e
SRC=$1; DST=$2; mkdir -p "$DST"
for f in "$SRC"/q*.mov; do
  n=$(basename "$f" .mov)
  ffmpeg -hide_banner -loglevel error -y -i "$f" -vf "scale=1280:-2,fps=15" -c:v libx264 -preset veryfast -crf 27 -pix_fmt yuv420p -an -movflags +faststart "$DST/$n.mp4"
  echo "ok $DST/$n.mp4"
done
