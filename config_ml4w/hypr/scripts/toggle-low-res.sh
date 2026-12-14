#!/bin/bash

# Path to the Lua file containing the 'local name = ...' line
CONFIG_FILE="$HOME/.config/hypr/conf/monitor.lua" # Update this to your actual path!

if grep -q 'local name = "1920x1080.lua"' "$CONFIG_FILE"; then
    sed -i 's/local name = "1920x1080.lua"/local name = "3840x2400@60x175.lua"/g' "$CONFIG_FILE"
else
    sed -i 's/local name = "3840x2400@60x175.lua"/local name = "1920x1080.lua"/g' "$CONFIG_FILE"
fi

# Reload Hyprland / trigger your config loader
hyprctl reload
