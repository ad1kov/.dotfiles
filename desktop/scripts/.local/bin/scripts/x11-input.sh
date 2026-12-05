#!/bin/sh
# Touchpad / mouse settings for X11 (what mango's trackpad_* / mouse_* options did).
# Runs once from ~/.xinitrc; re-run after plugging in a new mouse.

for id in $(xinput list --id-only); do
	props=$(xinput list-props "$id" 2>/dev/null) || continue
	has() { printf '%s\n' "$props" | grep -q "$1 ("; }

	# touchpads: tap to click, tap and drag, drag lock, disable while typing
	if has "libinput Tapping Enabled"; then
		xinput set-prop "$id" "libinput Tapping Enabled" 1
		has "libinput Tapping Drag Enabled" && xinput set-prop "$id" "libinput Tapping Drag Enabled" 1
		has "libinput Tapping Drag Lock Enabled" && xinput set-prop "$id" "libinput Tapping Drag Lock Enabled" 1
		has "libinput Disable While Typing Enabled" && xinput set-prop "$id" "libinput Disable While Typing Enabled" 1
	fi

	# every pointer: flat acceleration, speed 0, no natural scrolling
	if has "libinput Accel Profile Enabled"; then
		# the property has 2 (adaptive, flat) or 3 (adaptive, flat, custom) values
		n=$(printf '%s\n' "$props" | grep "libinput Accel Profile Enabled (" | head -1 | cut -d: -f2 | tr ',' '\n' | grep -c .)
		if [ "$n" -ge 3 ]; then
			xinput set-prop "$id" "libinput Accel Profile Enabled" 0 1 0
		else
			xinput set-prop "$id" "libinput Accel Profile Enabled" 0 1
		fi
		has "libinput Accel Speed" && xinput set-prop "$id" "libinput Accel Speed" 0
		has "libinput Natural Scrolling Enabled" && xinput set-prop "$id" "libinput Natural Scrolling Enabled" 0
	fi
done
