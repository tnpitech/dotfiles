#!/usr/bin/env bash

THEME="$HOME/.config/rofi/menutheme.rasi"

shutdown="⏻ Shutdown"
reboot="󰜉 Reboot"
logout="󰗽 Logout"
waybar="󰖲 Restart Waybar"

choice=$(printf '%s\n%s\n%s\n%s\n' "$shutdown" "$reboot" "$logout" "$waybar" | rofi -dmenu -i \
    -p "" \
    -theme "$THEME")

case "$choice" in
    "$shutdown") shutdown now ;;
    "$reboot")   reboot ;;
    "$logout")   umbriel msg session-quit ;;
    "$waybar")   pkill -x waybar; setsid waybar >/dev/null 2>&1 & ;;
    *)           exit 0 ;;
esac
