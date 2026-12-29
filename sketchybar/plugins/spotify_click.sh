#!/bin/sh
pgrep -x Spotify >/dev/null || exit 0
if [ "$BUTTON" = "right" ]; then
  osascript -e 'tell application "Spotify" to next track'
else
  osascript -e 'tell application "Spotify" to playpause'
fi
