#!/bin/bash

PLAYER="chromium"

case "$1" in
  toggle)
    playerctl --player="$PLAYER" play-pause
    exit 0
    ;;
  vol-up)
    playerctl --player="$PLAYER" volume 0.02+
    exit 0
    ;;
  vol-down)
    playerctl --player="$PLAYER" volume 0.02-
    exit 0
    ;;
esac

status=$(playerctl --player="$PLAYER" status 2>/dev/null) || exit 0
title=$(playerctl --player="$PLAYER" metadata xesam:title)
artist=$(playerctl --player="$PLAYER" metadata xesam:artist)

if [[ -z "$title" || -z "$artist" ]]; then
  echo "󰓇 Muffon"
  exit 0
fi

if [[ "$status" == "Playing" ]]; then
  echo "󰝚  $title - $artist"
else
  echo "  $title - $artist"
fi
