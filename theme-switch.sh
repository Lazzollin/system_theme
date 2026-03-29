#!/bin/bash

THEME=$1
THEME_FILE="$HOME/.config/system_theme/themes/$THEME.sh"

if [ ! -f "$THEME_FILE" ]; then
  echo "Theme not found: $THEME_FILE"
  exit 1
fi

source "$THEME_FILE"

# Generate config files
source "$HOME/.config/system_theme/generate_i3_config_file.sh"
source "$HOME/.config/system_theme/generate_polybar_config_file.sh"
source "$HOME/.config/system_theme/generate_rofi_config_file.sh"

# Reload i3 and Polybar
i3-msg reload
killall -q polybar
~/.config/polybar/launch.sh >/dev/null 2>&1 & disown