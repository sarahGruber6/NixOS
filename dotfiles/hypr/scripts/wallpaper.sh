#!/usr/bin/env bash
# Pick a wallpaper (or pass one as an argument), set it, and recolor the whole desktop.
dir="$HOME/Pictures/Wallpapers"

if [ -n "$1" ]; then
    img="$1"
else
    choice=$(for f in "$dir"/*; do
        case "${f,,}" in *.jpg|*.jpeg|*.png|*.webp)
            printf '%s\0icon\x1f%s\n' "$(basename "$f")" "$f" ;;
        esac
    done | rofi -dmenu -show-icons -p "Wallpaper" -theme-str 'element-icon { size: 5em; }') || exit 0
    img="$dir/$choice"
fi

[ -f "$img" ] || { notify-send "Wallpaper" "Not found: $img"; exit 1; }

mkdir -p "$HOME/.cache"
ln -sf "$img" "$HOME/.cache/current-wallpaper"
awww img "$img" --transition-type grow --transition-duration 1.2 &
matugen image "$img" -m dark --source-color-index 0 -q
