#!/usr/bin/env bash
set -euo pipefail

WALLPAPER_DIR="$HOME/Images/Wallpapers"

# Vérifie que awww-daemon tourne
if ! pgrep -x awww-daemon >/dev/null; then
    awww-daemon &
    sleep 0.5
fi

# Génère la liste avec aperçus d'icônes pour Rofi
selected=$(
    find -L "$WALLPAPER_DIR" -maxdepth 2 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | sort | \
    while read -r img; do
        printf "%s\0icon\x1f%s\n" "$(basename "$img")" "$img"
    done | \
    rofi -dmenu -i -p "󰸉 Fond d'écran" \
        -theme-str 'window { width: 700px; } listview { columns: 3; lines: 3; } element { orientation: vertical; padding: 10px; } element-icon { size: 140px; } element-text { horizontal-align: 0.5; }'
)

[ -z "$selected" ] && exit 0

full_path=$(find -L "$WALLPAPER_DIR" -maxdepth 2 -type f -name "$selected" | head -n 1)

# 1. Applique le fond d'écran avec transition fluide
awww img "$full_path" --transition-type grow --transition-pos 0.5,0.5 --transition-fps 60 --transition-duration 1

# 2. Régénère la palette et recharge les applications
matugen image "$full_path" --source-color-index 0

# 3. Notification de confirmation
notify-send -t 2000 "Thème mis à jour" "$selected"
