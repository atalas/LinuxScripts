#!/usr/bin/bash

if [ -n "$1" ]; then
	batteryPath="/sys/class/power_supply/$1";
else
	batteryPath="/sys/class/power_supply/BAT0";
fi

if [ -d "$batteryPath" ]; then
	capacity=$(cat "$batteryPath/capacity")
	status=$(cat "$batteryPath/status")

	echo "Battery Capacity is: $capacity"
	echo "Battery  Status  is: $status"
else
	echo "Battery path not found."
fi

