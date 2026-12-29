#!/bin/sh
# Shows "song - artist": green when playing, grey when paused, hidden otherwise.
. "$CONFIG_DIR/colors.sh"

hide() { sketchybar --set "$NAME" drawing=off; exit 0; }

# Spotify sends "Stopped" as it quits; don't talk to it then
case "$SENDER:$INFO" in spotify_change:*Stopped*) hide ;; esac
pgrep -x Spotify >/dev/null || hide

# First line: state. Second line: song - artist.
OUT="$(osascript 2>/dev/null <<'END'
if application "Spotify" is running then
  tell application "Spotify"
    if player state is stopped then return "stopped"
    return (player state as text) & linefeed & (name of current track) & " - " & (artist of current track)
  end tell
end if
END
)"
STATE="$(printf '%s\n' "$OUT" | sed -n 1p)"
SONG="$(printf '%s\n' "$OUT" | sed -n 2p)"

case "$STATE" in
  playing) COLOR=$GREEN ;;
  paused) COLOR=$OVERLAY ;;
  *) hide ;;
esac

sketchybar --set "$NAME" drawing=on label="${SONG% - }" background.color=$COLOR
