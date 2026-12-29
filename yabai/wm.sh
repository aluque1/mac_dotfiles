#!/bin/sh
# Helpers for sway behaviour that takes more than one yabai command.
# Called from ~/.config/skhd/skhdrc. Needs jq.
PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
SCRATCH="${TMPDIR:-/tmp}/yabai-scratchpad"

focused_id() { yabai -m query --windows id --window 2>/dev/null | jq -r '.id'; }

case "$1" in

# focus <north|south|east|west>: next window, else next in stack, else next display
focus)
    case "$2" in north|west) s=stack.prev ;; *) s=stack.next ;; esac
    yabai -m window --focus "$2" 2>/dev/null ||
    yabai -m window --focus "$s" 2>/dev/null ||
    yabai -m display --focus "$2" 2>/dev/null
    ;;

# move <direction>: move within the workspace, else onto the next display
move)
    yabai -m window --warp "$2" 2>/dev/null && exit
    id=$(focused_id); [ -n "$id" ] || exit 0
    yabai -m window --display "$2" 2>/dev/null && yabai -m window --focus "$id"
    ;;

# workspace <n>: go to n; if already there, go back (workspace_auto_back_and_forth)
workspace)
    out=$(yabai -m space --focus "$2" 2>&1) && exit
    case "$out" in
        *"already focused"*) yabai -m space --focus recent ;;
        *) echo "$out" >&2; exit 1 ;;
    esac
    ;;

# send <n|recent>: move window to workspace and follow it
send)
    yabai -m window --space "$2" && yabai -m space --focus "$2"
    ;;

# split: leave the stacked layout, or flip the current split's direction
split)
    if [ "$(yabai -m query --spaces type --space | jq -r '.type')" = "stack" ]; then
        yabai -m space --layout bsp
    else
        yabai -m window --toggle split
    fi
    ;;

# resize <width|height> <pixels>: negative shrinks
resize)
    d=$3; n=$((0 - d))
    if [ "$2" = "width" ]; then
        yabai -m window --resize "right:$d:0" 2>/dev/null ||
        yabai -m window --resize "left:$n:0" 2>/dev/null
    else
        yabai -m window --resize "bottom:0:$d" 2>/dev/null ||
        yabai -m window --resize "top:0:$n" 2>/dev/null
    fi
    ;;

# mode-toggle: jump between the floating and the tiled windows
mode-toggle)
    now=$(yabai -m query --windows is-floating --window 2>/dev/null | jq -r '."is-floating"')
    [ "$now" = "true" ] && want=false || want=true
    id=$(yabai -m query --windows id,is-floating,is-visible,subrole --space | jq -r --argjson w "$want" \
        'map(select(."is-floating" == $w and ."is-visible" and .subrole == "AXStandardWindow"))[0].id // empty')
    [ -n "$id" ] && yabai -m window --focus "$id"
    ;;

# next-display: send every window here to the next display
# (sway moves the workspace itself; on macOS that needs SIP disabled)
next-display)
    count=$(yabai -m query --displays index | jq 'length')
    [ "$count" -gt 1 ] || exit 0
    here=$(yabai -m query --displays index --display | jq '.index')
    target=$((here % count + 1))
    id=$(focused_id)
    for w in $(yabai -m query --windows id,is-minimized --space | jq -r '.[] | select(."is-minimized" | not) | .id'); do
        yabai -m window "$w" --display "$target"
    done
    if [ -n "$id" ]; then yabai -m window --focus "$id"; else yabai -m display --focus "$target"; fi
    ;;

# scratch-send / scratch-show: sway scratchpad, imitated with minimised windows
# (yabai's own scratchpad needs SIP disabled)
scratch-send)
    id=$(focused_id); [ -n "$id" ] || exit 0
    if [ "$(yabai -m query --windows is-floating --window "$id" | jq -r '."is-floating"')" = "false" ]; then
        yabai -m window "$id" --toggle float
        yabai -m window "$id" --grid 6:6:1:1:4:4
    fi
    touch "$SCRATCH"
    { grep -vx "$id" "$SCRATCH"; echo "$id"; } > "$SCRATCH.new"
    mv "$SCRATCH.new" "$SCRATCH"
    yabai -m window --minimize "$id"
    ;;
scratch-show)
    [ -s "$SCRATCH" ] || exit 0
    cur=$(focused_id)
    if [ -n "$cur" ] && grep -qx "$cur" "$SCRATCH"; then
        # a scratchpad window is focused: hide it and put it at the back of the queue
        { grep -vx "$cur" "$SCRATCH"; echo "$cur"; } > "$SCRATCH.new"
        mv "$SCRATCH.new" "$SCRATCH"
        yabai -m window --minimize "$cur"
        exit
    fi
    space=$(yabai -m query --spaces index --space | jq '.index')
    while read -r id; do
        if yabai -m query --windows id --window "$id" >/dev/null 2>&1; then
            yabai -m window --deminimize "$id" 2>/dev/null
            yabai -m window "$id" --space "$space" 2>/dev/null
            yabai -m window --focus "$id"
            exit
        fi
        # window was closed: forget it
        grep -vx "$id" "$SCRATCH" > "$SCRATCH.new"
        mv "$SCRATCH.new" "$SCRATCH"
    done < "$SCRATCH"
    ;;

*) echo "wm.sh: unknown command '$1'" >&2; exit 1 ;;
esac
