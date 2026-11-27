#!/usr/bin/env bash

if wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED; then
    echo '{"text":"󰍭 Mic aus","class":"muted","tooltip":"Mikrofon ist stumm"}'
else
    echo '{"text":"󰍬 Mic an","class":"active","tooltip":"Mikrofon ist aktiv"}'
fi
