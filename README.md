# YouTube 同步播放器

[English](#youtube-sync-player)

在一个网页里同时播放 1 到 6 个 YouTube 视频，统一控制，并显示滚动歌词。

## 运行

需要：能访问 YouTube 的网络、Python 3、较新的浏览器（在 Chromium 内核的浏览器中测试过，Safari 未测试）。

**macOS**：双击 `start.command`，浏览器会自动打开页面。关闭弹出的终端窗口即停止。

- 如果 macOS 阻止打开，请改用下面的命令。
- 如果提示没有 `python3`，运行 `xcode-select --install` 安装。

**任何系统**：在本文件夹中打开终端，运行：

```bash
python3 -m http.server 8765 --bind 127.0.0.1
```

Windows 上把 `python3` 换成 `py`。然后在浏览器打开 <http://localhost:8765/>，按 `Ctrl+C` 停止。

> 不要直接双击 `index.html`：YouTube 不允许在这样打开的页面里播放视频。

## 使用

1. 在右上角选择视频数量。
2. 把 YouTube 链接粘贴到视频下方，会自动载入。手动输入时点“载入”。
3. 用底部按钮控制所有视频：回到开头、后退 5 秒、全部播放、全部暂停、前进 5 秒。
4. 每个视频下方的“静音”只影响该视频。
5. 右上角的“English / 中文”切换界面语言。

想让某个视频错开几秒，拖动它自己的进度条即可，之后的播放、后退和前进会保留时间差。“回到开头”会让所有视频重新对齐。

### 保存与载入

点右上角的“保存与载入”，给当前这组视频起名保存。会记住视频、播放位置、静音状态和歌词，以后点“载入”即可恢复（恢复后是暂停状态，点“全部播放”开始）。用同一个名字再保存会覆盖原来的内容。

载入会替换当前页面上的视频。清除浏览器数据会同时清除保存的内容，不同浏览器之间不互通。

### 歌词

- 按视频标题自动搜索，用歌词栏顶部的数字选择显示哪个视频的歌词。
- 结果不对时，改成“歌手 歌名”再搜索，或从下拉框换一个版本。
- “歌词提前 / 延后”每次调整 0.5 秒。
- “粘贴歌词”可使用自己的歌词，带时间标记的 LRC 格式会自动滚动。

## 常见问题

| 现象 | 处理 |
| --- | --- |
| 提示视频不可用或作者不允许 | 该视频不能在 YouTube 以外播放，请换一个 |
| 广告之后没有对齐 | 等广告结束，点“回到开头” |
| 提示 `Address already in use` | 端口 8765 已被占用。可能已经在运行，先直接打开上面的网址；否则把命令和网址里的 8765 换成别的数字（用 `start.command` 时改其中的 `PORT`） |
| 找不到歌词 | 歌词库没有收录，可以自己粘贴 |

## 数据

链接、设置、保存的视频组和最近 50 首歌词只保存在你的浏览器里。搜索歌词时，视频标题（有时还有频道名）会发送给 [LRCLIB](https://lrclib.net)。视频由 YouTube 的官方嵌入播放器播放。

---

# YouTube Sync Player

Play 1 to 6 YouTube videos on one page, control them together, and follow along with scrolling lyrics.

## Run

You need access to YouTube, Python 3 and a recent browser (tested in a Chromium-based browser, not in Safari).

**macOS**: double-click `start.command`. The page opens in your browser. Close the Terminal window to stop.

- If macOS blocks the file, use the command below instead.
- If `python3` is missing, install it with `xcode-select --install`.

**Any system**: open a terminal in this folder and run:

```bash
python3 -m http.server 8765 --bind 127.0.0.1
```

On Windows, use `py` instead of `python3`. Then open <http://localhost:8765/>. Press `Ctrl+C` to stop.

> Do not double-click `index.html`. YouTube does not allow playback on pages opened that way.

## Use

1. Choose the number of videos at the top right.
2. Paste a YouTube link under a video and it loads automatically. If you type the link, press **Load**.
3. Control every video with the bottom buttons: Restart, Back 5 s, Play all, Pause all, Forward 5 s.
4. **Mute** under a video affects only that video.
5. Switch the interface language with **English / 中文** at the top right.

To offset one video by a few seconds, drag its own progress bar. Play, back and forward keep the offset. Restart lines all the videos up again.

### Save and load

Press **Save and load** at the top right to name and save the current videos. It keeps the videos, their positions, mute settings and lyrics. Press **Load** later to restore them (paused, so press Play all to start). Saving under the same name replaces the earlier version.

Loading replaces the videos on the page. Clearing browser data also clears saved sets, and they are not shared between browsers.

### Lyrics

- Lyrics are searched by video title. Use the numbers at the top of the lyrics panel to choose a video.
- If the result is wrong, search again by artist and song, or pick another version from the list.
- **Earlier / Later** shift the lyrics by 0.5 seconds.
- **Paste lyrics** lets you use your own. LRC lyrics with time tags scroll automatically.

## Troubleshooting

| Problem | What to do |
| --- | --- |
| Video unavailable or not allowed by its owner | It cannot play outside YouTube. Use another video |
| Out of sync after an ad | Wait for the ad to end, then press Restart |
| `Address already in use` | Port 8765 is taken. The player may already be running, so try the address above first. Otherwise replace 8765 in the command and the address (for `start.command`, change `PORT` inside it) |
| No lyrics found | The lyrics library does not have the song. Paste your own |

## Data

Links, settings, saved sets and the last 50 lyrics stay in your browser. When searching for lyrics, the video title (and sometimes the channel name) is sent to [LRCLIB](https://lrclib.net). Videos play in YouTube's official embedded player.
