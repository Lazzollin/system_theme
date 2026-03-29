#!/bin/bash

PLAYER="spotify"
STATUS=$(playerctl -p $PLAYER status 2>/dev/null)

# Icon Colors
ICON_PLAY="#1DB954"
ICON_PAUSE="#1DB954"
ICON_OFF="#555555"

if [ "$STATUS" = "Playing" ]; then
  METADATA=$(playerctl -p $PLAYER metadata --format "{{ artist }} - {{ title }} {{ duration(position) }}/{{ duration(mpris:length) }}")
  echo "%{F$ICON_PLAY}󰐊%{F-} $METADATA"
elif [ "$STATUS" = "Paused" ]; then
  METADATA=$(playerctl -p $PLAYER metadata --format "{{ artist }} - {{ title }} {{ duration(position) }}/{{ duration(mpris:length) }}")
  echo "%{F$ICON_PAUSE}󰏤%{F-} $METADATA"
else
  echo "%{F$ICON_OFF}󰓛%{F-} Pone musica gil"
fi
