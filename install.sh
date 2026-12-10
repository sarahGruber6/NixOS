#!/usr/bin/env bash
# Links the dotfiles into ~/.config and sets the default wallpaper.
# Safe to re-run. Old configs are moved to *.bak-<time>, not deleted.
set -e
repo="$(cd "$(dirname "$0")" && pwd)"

for app in hypr waybar rofi swaync kitty matugen; do
    target="$HOME/.config/$app"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "$target.bak-$(date +%s)"
        echo "Backed up your old $app config"
    fi
    ln -sfn "$repo/dotfiles/$app" "$target"
done
chmod +x "$repo"/dotfiles/hypr/scripts/*.sh

mkdir -p "$HOME/Pictures/Wallpapers" "$HOME/.cache"
cp -n "$repo"/wallpapers/* "$HOME/Pictures/Wallpapers/"
[ -e "$HOME/.cache/current-wallpaper" ] ||
    ln -sf "$HOME/Pictures/Wallpapers/grain-amber.jpg" "$HOME/.cache/current-wallpaper"

# Dark theme, icons and cursor for regular apps (Files, Text Editor, etc.)
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Classic'

echo "Done! Log out and back in."
