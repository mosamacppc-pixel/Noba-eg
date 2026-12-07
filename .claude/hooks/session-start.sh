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

# faster-whisper: transcribes videos that have no subtitles (most Instagram reels).
# The Whisper model itself downloads the first time the skill uses it, not here.
if ! python3 -c "import faster_whisper" >/dev/null 2>&1; then
  python3 -m pip install -U faster-whisper
fi
