#!/bin/bash

# Function to get the current layout
get_layout() {
  setxkbmap -query | awk '/layout/ {print $2}'
}

# If an argument "toggle" is passed, switch layouts
if [ "$1" == "toggle" ]; then
  CURRENT=$(get_layout)
  if [ "$CURRENT" = "us" ]; then
    setxkbmap es
  else
    setxkbmap us
  fi
  # Optional: Trigger a polybar message if using hooks (see step 2)
  # polybar-msg action "#kblayout.module-run" > /dev/null 2>&1
fi

# Final Output for Polybar
LAYOUT=$(get_layout)
if [ "$LAYOUT" = "us" ]; then
  echo "EN"
else
  echo "ES"
fi
