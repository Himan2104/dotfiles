#!/bin/bash

# Define the options with icons (requires a Nerd Font for the icons to show)
shutdown="⏻ Shutdown"
reboot="⭮ Reboot"
suspend="⏾ Suspend"
logout="󰍃 Logout"
lock=" Lock"

# Combine the options into a single string separated by newlines
options="$shutdown\n$reboot\n$suspend\n$logout\n$lock"

# Pass the options to Rofi. 
# We use -theme-str to override the width and lines of the CMY theme so it forms a compact box.
chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power")

# Execute the appropriate command based on the selection
case "$chosen" in
    "$shutdown")
        systemctl poweroff
        ;;
    "$reboot")
        systemctl reboot
        ;;
    "$suspend")
        systemctl suspend
        ;;
    "$logout")
        # NOTE: This command varies based on your Window Manager/Desktop Environment.
        # This generic systemd command kills your user session:
        command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'
        ;;
    "$lock")
        # NOTE: Replace 'i3lock' with your locker of choice (e.g., betterlockscreen, swaylock)
        hyprlock
        ;;
esac
