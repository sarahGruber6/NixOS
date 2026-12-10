#!/usr/bin/env bash
# Power menu in rofi.
lock=$'  Lock'
logout=$'  Log out'
suspend=$'  Sleep'
reboot=$'  Restart'
shutdown=$'  Shut down'

choice=$(printf '%s\n' "$lock" "$suspend" "$logout" "$reboot" "$shutdown" |
    rofi -dmenu -p "Power" -theme-str 'window { width: 320px; } listview { lines: 5; }')

case "$choice" in
    "$lock")     pidof hyprlock || hyprlock ;;
    "$suspend")  systemctl suspend ;;
    "$logout")   hyprctl dispatch 'hl.dsp.exit()' ;;
    "$reboot")   systemctl reboot ;;
    "$shutdown") systemctl poweroff ;;
esac
