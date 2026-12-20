#!/usr/bin/env bash

dir=~/.config/hypr/wallpapers
for f in "$dir"/*; do
    printf '%s\0icon\x1f%s\n' "${f##*/}" "$f"
done | rofi -dmenu -i -p "Image" -theme ~/.config/rofi/wallpaper.rasi