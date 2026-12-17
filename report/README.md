# 网页报告

index.html 是两轮测试的汇总网页，手机和电脑都能看。内容包括总结论、测试规则、每轮两边的综合情况和逐题明细，每题都有录屏。

- 两边的录屏都有 1x / 2x / 3x / 4x 倍速切换；Skydive 默认 1 倍速，Freefall 默认 4 倍速。切换后再次播放会保持所选的倍速。
- 视频直接引用 ../rounds/ 下的 mp4，report/ 里不再另存一份。

## 怎么打开

- 在线看：GitHub Pages 地址见仓库根目录 README。
- 本地看：把整个仓库下载下来，保持目录结构不变，用浏览器打开 report/index.html。如果浏览器不允许本地页面读取相邻目录的视频，可以在仓库根目录运行 `python3 -m http.server 8000`，再访问 http://localhost:8000/report/ 。

## 新增一轮后

在 index.html 里照着第 1、2 轮的写法加一节，并按上面的路径规则引用新一轮 rounds/round-NN/ 下的视频。
