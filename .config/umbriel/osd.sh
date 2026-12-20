#!/usr/bin/env bash

case "$1" in
    vol-up)      wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+ ;;
    vol-down)    wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
    vol-mute)    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
    bright-up)   brightnessctl set +5% ;;
    bright-down) brightnessctl set 5%- ;;
esac

if [[ "$1" == vol-* ]]; then
    out=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
    vol=$(echo "$out" | awk '{printf "%.0f", $2 * 100}')
    if [[ "$out" == *"[MUTED]"* ]] || [ "$vol" -eq 0 ]; then
        icon="󰝟"
        val=0
    elif [ "$vol" -le 33 ]; then
        icon="󰕿"
        val="$vol"
    elif [ "$vol" -le 66 ]; then
        icon="󰖀"
        val="$vol"
    else
        icon="󰕾"
        val="$vol"
    fi
    notify-send -a "osd" -t 1000 -h string:x-canonical-private-synchronous:osd -h int:value:"$val" "$icon"

elif [[ "$1" == bright-* ]]; then
    bright=$(brightnessctl -m | cut -d, -f4 | tr -d '%')
    if [ "$bright" -le 33 ]; then
        icon="󰃞"
    elif [ "$bright" -le 66 ]; then
        icon="󰃟"
    else
        icon="󰃠"
    fi
    notify-send -a "osd" -t 1000 -h string:x-canonical-private-synchronous:osd -h int:value:"$bright" "$icon"
fi
