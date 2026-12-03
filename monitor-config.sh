#!/bin/bash

# 2026-10-10
# Utility to manage multiple displays


if [ "$1" = "" ]
then
	echo ""
	echo "Choose an option:"
	echo "1) Query the attached video cards/monitors"
	echo "2) Mirror display on HDMI-1 monitor"
	echo "3) Extend display to HDMI-1 monitor"
	echo "4) Use only Primary (eDP-1) monitor"
	echo "5) Use only Second (HDMI-1) monitor"
	echo ""

	exit 0

elif [[ "$1" = "1" || "$1" = "query" ]]
then
	# Query the attached video cards/monitors
	xrandr -q | more

elif [[ "$1" = "2" || "$1" = "mirror" ]]
then
	# Mirror display on second monitor
	xrandr --output HDMI-1 --off
	xrandr --output HDMI-1 --auto

elif [[ "$1" = "3" || "$1" = "extend" ]]
then
	# Extend display to second monitor
	xrandr --output HDMI-1 --right-of eDP-1 --auto

elif [[ "$1" = "4" || "$1" = "no-extend" ]]
then
	# Only use primary monitor
	xrandr --output eDP-1 --auto
	xrandr --output HDMI-1 --off

elif [[ "$1" = "5" || "$1" = "external" ]]
then
	# Only use second monitor
	xrandr --output HDMI-1 --auto
	xrandr --output eDP-1  --off

fi

