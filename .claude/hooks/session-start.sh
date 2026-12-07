#!/bin/bash
# Installs the tools the watch-video skill (.claude/skills/watch-video) needs in Claude Code cloud sessions.
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# ffmpeg: extracts frames from the video
if ! command -v ffmpeg >/dev/null; then
  apt-get update
  apt-get install -y ffmpeg
fi

# yt-dlp: downloads the video and its subtitles
if ! command -v yt-dlp >/dev/null; then
  python3 -m pip install -U yt-dlp
fi
