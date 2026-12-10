#!/usr/bin/env bash

official=$(checkupdates 2>/dev/null | wc -l)
aur=$(paru -Qua 2>/dev/null | wc -l)
total=$((official + aur))

if [ "$total" -gt 0 ]; then
    echo "{\"text\": \"󰚰 $total\", \"tooltip\": \"Officiels : $official\\nAUR : $aur\"}"
fi
