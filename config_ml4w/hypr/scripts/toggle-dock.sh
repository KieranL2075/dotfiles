#!/bin/bash

# Path to the Lua file containing the 'local name = ...' line
CONFIG_FILE="$HOME/.config/hypr/conf/monitor.lua" # Update this to your actual path!

if grep -q 'local name = "docked.lua"' "$CONFIG_FILE"; then
    sed -i 's/local name = "docked.lua"/local name = "3840x2400@60x175.lua"/g' "$CONFIG_FILE"
else
    sed -i 's/local name = "3840x2400@60x175.lua"/local name = "docked.lua"/g' "$CONFIG_FILE"
fi

CONFIG_FILE="$HOME/.config/hypr/conf/workspace.lua" # Update this to your actual path!

if grep -q 'local name = "docked.lua"' "$CONFIG_FILE"; then
    sed -i 's/local name = "docked.lua"/local name = "default.lua"/g' "$CONFIG_FILE"
else
    sed -i 's/local name = "default.lua"/local name = "docked.lua"/g' "$CONFIG_FILE"
fi

# Reload Hyprland / trigger your config loader
hyprctl reload
./~/.config/ml4w/scripts/ml4w-toggle-statusbar
./~/.config/ml4w/scripts/ml4w-toggle-statusbar
