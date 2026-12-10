#!/usr/bin/env bash

choice=$(printf "󰗽  Fermer la session\n󰤄  Mettre en veille\n󰜉  Redémarrer\n󰐥  Éteindre" | \
    rofi -dmenu -i \
        -theme-str 'window { width: 340px; } inputbar { enabled: false; } listview { lines: 4; scrollbar: false; } element-icon { enabled: false; }')

case "$choice" in
    *"Se Déconnecter") loginctl terminate-session "$XDG_SESSION_ID" ;;
    *"Mettre en Veille")  systemctl suspend ;;
    *"Redémarrer")        systemctl reboot ;;
    *"Éteindre")          systemctl poweroff ;;
esac
