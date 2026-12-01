#!/bin/sh

set -e

bright=$(xbacklight -get)

# flock ~/.config/sway/locks/swayidle echo Successfully acquired lock

# swayidle -w \
# 	timeout 5 "xbacklight -set 5" resume "xbacklight -set $bright" &
# 	# timeout 10 'swaymsg "output * power off"' resume 'swaymsg "output * power on"' &

# idlepid=$!

xbacklight -set 5
playerctl stop || true

flock ~/.config/sway/locks/swaylock swaylock

# kill $idlepid
swaymsg "output * power on"
xbacklight -set $bright
