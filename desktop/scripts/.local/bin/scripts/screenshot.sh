#!/bin/sh
# Select a region, save it and copy it to the clipboard.
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"

file="$dir/screenshot_$(date +%Y%m%d_%H%M%S).png"
maim -s -u "$file" || { rm -f "$file"; exit 0; }   # cancelled: do nothing

xclip -selection clipboard -t image/png < "$file"
notify-send -i "$file" "Screenshot saved" "$file"
