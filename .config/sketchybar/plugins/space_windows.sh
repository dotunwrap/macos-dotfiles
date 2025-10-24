#!/bin/bash

HELPER_DIR="$HOME/.config/sketchybar/helpers"

if [ "$SENDER" = "aerospace_monitor_change" ]; then
  sketchybar --set space."$FOCUSED_WORKSPACE" display="$TARGET_MONITOR"
  exit 0
fi

if [ "$SENDER" = "aerospace_workspace_change" ]; then
  prevapps=$(aerospace list-windows --workspace "$PREV_WORKSPACE" | awk -F'|' '{gsub(/^ *| *$/, "", $2); print $2}')
  icon_strip=""

  if [ "${prevapps}" != "" ]; then
    while read -r app; do
      icon_strip+="$($HELPER_DIR/icon_map.sh "$app")"
    done <<<"${prevapps}"
  else
    icon_strip=":desktop:"
  fi

  sketchybar --set space.$PREV_WORKSPACE label="$icon_strip"
else
  FOCUSED_WORKSPACE="$(aerospace list-workspaces --focused)"
fi

apps=$(aerospace list-windows --workspace "$FOCUSED_WORKSPACE" | awk -F'|' '{gsub(/^ *| *$/, "", $2); print $2}')
icon_strip=""
if [ "${apps}" != "" ]; then
  while read -r app; do
    icon_strip+="$($HELPER_DIR/icon_map.sh "$app")"
  done <<<"${apps}"
else
  icon_strip=":desktop:"
fi
sketchybar --set space.$FOCUSED_WORKSPACE label="$icon_strip"
