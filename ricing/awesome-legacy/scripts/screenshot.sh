#!/bin/sh
# Shotgun - https://github.com/neXromancers/shotgun
# Slop - https://github.com/naelstrof/slop

tmp="/tmp/$(date +%F_%T).png"
filename="$HOME/Imagens/Screenshots/$(date +%F_%T).png"

bw="5"
bc="0.35,0.68,0.37,1"

sleep 1
if [ "$1" = "-s" ]; then
    shotgun -g "$(slop -b "$bw" -c "$bc")" "$tmp"
else
    shotgun "$tmp"
fi

if mv "$tmp" "$filename"
then
    notify-send -i "$filename"  "Screenshot" "Capture saved to '$filename'"
    xclip -selection clipboard -t image/png "$filename"
elif [ ! -f "$tmp" ]; then
    notify-send "Screenshot" "Operation canceled"
else
    notify-send -i "$tmp"  "Screenshot" "Capture saved to '$tmp'"
    xclip -selection clipboard -t image/png "$tmp"
fi
