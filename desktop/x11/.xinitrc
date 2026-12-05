#!/bin/sh
# X session: picked as the "xinitrc" session in ly, or `startx` from a tty.

# system snippets (dbus/systemd env); ly already ran these, sourcing twice is harmless
if [ -d /etc/X11/xinit/xinitrc.d ]; then
	for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
		[ -x "$f" ] && . "$f"
	done
	unset f
fi

export PATH="$HOME/.local/bin:$PATH"
export XDG_CURRENT_DESKTOP=dwm
export XDG_SESSION_TYPE=x11
export XDG_SESSION_DESKTOP=dwm
# Qt apps follow the (dark) GTK theme
export QT_QPA_PLATFORMTHEME=gtk3

[ -f "$HOME/.Xresources" ] && xrdb -merge "$HOME/.Xresources"
dbus-update-activation-environment --systemd DISPLAY XAUTHORITY PATH QT_QPA_PLATFORMTHEME \
	XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP
systemctl --user start pipewire pipewire-pulse xdg-desktop-portal xdg-desktop-portal-gtk

# dark theme for GTK4/libadwaita + portal (color-scheme), no titlebar buttons on CSD apps
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark
gsettings set org.gnome.desktop.wm.preferences button-layout ':'

# input: key repeat (delay rate), touchpad/mouse settings
xset r rate 200 35
xset s off -dpms
"$HOME/.local/bin/scripts/x11-input.sh"
xsetroot -cursor_name left_ptr

# wallpaper: last one picked with wallpaper-picker.sh
[ -e "$HOME/.cache/wallpaper" ] && xwallpaper --zoom "$HOME/.cache/wallpaper"

picom -b
# hidden kitty instance, `kitty -1` windows then open instantly
kitty -1 --start-as=hidden &
dunst &
clipmenud &
"$HOME/.local/bin/scripts/dwm-status.sh" &
(sleep 3; qbittorrent --no-splash) &

exec dwm
