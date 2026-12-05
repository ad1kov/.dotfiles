#!/usr/bin/env bash
# Pick a wallpaper with rofi; the choice is linked to ~/.cache/wallpaper so ~/.xinitrc restores it.

wp_dir="$HOME/Pictures/wallpapers"

selected=$(find "$wp_dir" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" \) -printf "%f\n" | sort | rofi -dmenu -p "wallpaper:")

[ -z "$selected" ] && exit 0

mkdir -p "$HOME/.cache"
ln -sf "$wp_dir/$selected" "$HOME/.cache/wallpaper"
xwallpaper --zoom "$wp_dir/$selected"
