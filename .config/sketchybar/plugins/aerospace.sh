#!/usr/bin/env bash

# make sure it's executable with:
# chmod +x ~/.config/sketchybar/plugins/aerospace.sh

if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
  sketchybar --set $NAME label.color=0xff98971a icon.color=0xffebdbb2
else
  sketchybar --set $NAME label.color=0xff928374 icon.color=0xff928374
fi
