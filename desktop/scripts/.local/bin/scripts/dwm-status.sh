#!/bin/sh
# dwm status bar (replaces waybar's right side): network, bluetooth, volume, battery, date, time.
# Redraws every second; `pkill -USR1 -x dwm-status.sh` forces an instant refresh (used by volume keys).

# dwm draws modules split on \x1f with padding and a separator line (statuspad/sepwidth in config.h)
SEP=$(printf '\037')

net() {
	for d in /sys/class/net/*; do
		[ -d "$d/wireless" ] || continue
		if [ "$(cat "$d/operstate")" = up ]; then
			# link quality is out of 70
			q=$(awk -v i="${d##*/}:" '$1 == i { print int($3) }' /proc/net/wireless)
			echo "net $(( ${q:-0} * 100 / 70 ))%"
			return
		fi
	done
	for d in /sys/class/net/e*; do
		[ "$(cat "$d/operstate" 2>/dev/null)" = up ] && { echo "eth"; return; }
	done
	echo "net off"
}

bt() {
	command -v bluetoothctl >/dev/null || return
	show=$(bluetoothctl show 2>/dev/null) || return
	[ -z "$show" ] && return                      # no controller
	printf '%s\n' "$show" | grep -q "Powered: yes" || { echo "bl off"; return; }
	[ -n "$(bluetoothctl devices Connected 2>/dev/null)" ] && echo "bl +" || echo "bl"
}

vol() {
	v=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null) || return
	case $v in
		*MUTED*) echo "v mute" ;;
		*) echo "v $(echo "$v" | awk '{ printf "%d", $2 * 100 + 0.5 }')%" ;;
	esac
}

bat() {
	for b in /sys/class/power_supply/BAT*; do
		[ -e "$b/capacity" ] || return
		c=$(cat "$b/capacity")
		[ "$(cat "$b/status")" = Charging ] && echo "bat $c%+" || echo "bat $c%"
		return
	done
}

join() { # join non-empty args with $SEP
	out=
	for x in "$@"; do
		[ -n "$x" ] && out="${out:+$out$SEP}$x"
	done
	printf '%s' "$out"
}

trap : USR1
i=0
last=
while :; do
	# slow modules every 5s
	if [ $((i % 5)) -eq 0 ]; then
		n=$(net); b=$(bt); ba=$(bat)
	fi
	status=$(join "$n" "$b" "$(vol)" "$ba" "$(date '+%a %d %b')" "$(date '+%H:%M:%S')")
	[ "$status" != "$last" ] && xsetroot -name "$status" && last=$status
	i=$((i + 1))
	sleep 1 &
	wait $!
done
