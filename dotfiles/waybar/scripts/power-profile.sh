#!/usr/bin/env bash

if [[ "$1" == "menu" ]]; then
    choice=$(printf 'Balanced\nPerformance\nPower Saver\n' | fuzzel --dmenu --prompt='Energieprofil: ')

    case "$choice" in
        Balanced)
            sudo -n /run/current-system/sw/bin/tlp-profile balanced
            ;;
        Performance)
            sudo -n /run/current-system/sw/bin/tlp-profile performance
            ;;
        "Power Saver")
            sudo -n /run/current-system/sw/bin/tlp-profile power-saver
            ;;
    esac

    exit 0
fi

profile=$(tlp-stat -s 2>/dev/null | awk -F' = ' '/^TLP profile/ {print $2; exit}' | cut -d/ -f1)

case "$profile" in
    performance) text="󰓅 Performance" ;;
    balanced)    text="󰾅 Balanced" ;;
    power-saver) text="󰌪 Power Saver" ;;
    *)           text="󰾆 TLP" ;;
esac

printf '{"text":"%s","tooltip":"Energieprofil: %s"}\n' "$text" "$profile"
