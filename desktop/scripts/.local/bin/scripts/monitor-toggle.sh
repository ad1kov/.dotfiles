#!/bin/sh
# Turn the external monitor off/on (Ctrl+Escape in dwm).
OUT=${1:-DP-1}
PRIMARY=${2:-eDP-1}

if xrandr --listactivemonitors | grep -q " $OUT\$"; then
	xrandr --output "$OUT" --off
else
	xrandr --output "$OUT" --auto --right-of "$PRIMARY"
fi
