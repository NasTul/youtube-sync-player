#!/bin/bash
# 双击启动：YouTube 不允许在 file:// 页面里嵌入播放，所以需要一个本地服务器
cd "$(dirname "$0")" || exit 1
PORT=8765
(sleep 1; open "http://localhost:$PORT/") &
echo "同步播放器：http://localhost:$PORT/ （关闭此窗口即停止）"
exec python3 -m http.server "$PORT" --bind 127.0.0.1
