#!/bin/sh
# Adjust backlight via systemd-logind (no root / brightnessctl needed).
# usage: brightness.sh up|down|max|min
BL=/sys/class/backlight/intel_backlight
DEV=$(basename "$BL")
MAX=$(cat "$BL/max_brightness")
CUR=$(cat "$BL/brightness")
STEP=$((MAX / 20))   # 5%
MIN=$((MAX / 100))   # 1%, never fully black

case "$1" in
  up)   NEW=$((CUR + STEP)) ;;
  down) NEW=$((CUR - STEP)) ;;
  max)  NEW=$MAX ;;
  min)  NEW=$MIN ;;
  *)    echo "usage: $0 up|down|max|min" >&2; exit 1 ;;
esac
[ "$NEW" -gt "$MAX" ] && NEW=$MAX
[ "$NEW" -lt "$MIN" ] && NEW=$MIN

busctl call org.freedesktop.login1 /org/freedesktop/login1/session/auto \
  org.freedesktop.login1.Session SetBrightness ssu backlight "$DEV" "$NEW"
