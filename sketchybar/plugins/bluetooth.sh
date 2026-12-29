#!/bin/sh
# Peach when Bluetooth is on (different icon if a device is connected), grey when off.
. "$CONFIG_DIR/colors.sh"

INFO_BT="$(/usr/sbin/system_profiler SPBluetoothDataType 2>/dev/null)"

if echo "$INFO_BT" | grep -q "State: On"; then
  COLOR=$PEACH
  if echo "$INFO_BT" | grep -Eq "^ +Connected:"; then ICON="󰂱"; else ICON="󰂯"; fi
else
  COLOR=$OVERLAY
  ICON="󰂲"
fi

sketchybar --set "$NAME" icon="$ICON" background.color=$COLOR
