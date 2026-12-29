#!/bin/sh
# Current space: blue block with crust number. Others: grey number only.
. "$CONFIG_DIR/colors.sh"

if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" background.drawing=on icon.color=$CRUST
else
  sketchybar --set "$NAME" background.drawing=off icon.color=$OVERLAY
fi
