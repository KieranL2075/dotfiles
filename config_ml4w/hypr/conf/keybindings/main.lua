-- =============================================================================
-- main.lua - Hyprland Keybindings
-- =============================================================================

local mainMod = "SUPER"

-- -----------------------------------------------------------------------------
-- AZERTY Keyboard Layout Detection & Workspace Mapping
-- -----------------------------------------------------------------------------
local azerty_keys = {
	fr = {
		"ampersand",
		"eacute",
		"quotedbl",
		"apostrophe",
		"parenleft",
		"minus",
		"egrave",
		"underscore",
		"ccedilla",
		"agrave",
	},
	be = {
		"ampersand",
		"eacute",
		"quotedbl",
		"apostrophe",
		"parenleft",
		"section",
		"egrave",
		"exclam",
		"ccedilla",
		"agrave",
	},
}

local non_azerty_variants = {
	fr = { us = true, bepo = true, bepo_afnor = true, dvorak = true },
	be = { wang = true },
}

local function detect_azerty()
	local f = io.open(os.getenv("HOME") .. "/.config/hypr/input.lua", "r")
	if not f then
		return nil
	end
	local content = f:read("*all")
	f:close()

	local layout = content:match('kb_layout%s*=%s*"([^",]*)')
	local variant = content:match('kb_variant%s*=%s*"([^",]*)') or ""
	if not layout then
		return nil
	end
	layout = layout:lower():gsub("%s", "")
	variant = variant:lower():gsub("%s", "")

	local excluded = non_azerty_variants[layout]
	if excluded and excluded[variant] then
		return nil
	end
	return azerty_keys[layout]
end

local ws_keys = detect_azerty()

-- Dynamic Workspaces 1-10
for i = 1, 10 do
	local key = ws_keys and ws_keys[i] or (i % 10)
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Focus workspace " .. i })
	hl.bind(
		mainMod .. " + SHIFT + " .. key,
		hl.dsp.window.move({ workspace = i }),
		{ description = "Move window to workspace " .. i }
	)
end

-- Extended Workspaces 11-20 (from default.conf)
for i = 1, 10 do
	local ws_num = i + 10
	local key = i % 10
	hl.bind(
		mainMod .. " + CTRL + " .. key,
		hl.dsp.focus({ workspace = ws_num }),
		{ description = "Focus workspace " .. ws_num }
	)
	hl.bind(
		mainMod .. " + CTRL + SHIFT + " .. key,
		hl.dsp.window.move({ workspace = ws_num }),
		{ description = "Move window to workspace " .. ws_num }
	)
end

-- -----------------------------------------------------------------------------
-- Core Applications & Terminal
-- -----------------------------------------------------------------------------
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"), { description = "Open Terminal (kitty)" })
hl.bind(
	mainMod .. " + A",
	hl.dsp.exec_cmd("kitty -d ~/Documents/Uni\\ Work/"),
	{ description = "Open Uni Work in Terminal" }
)
hl.bind(
	mainMod .. " + SHIFT + A",
	hl.dsp.exec_cmd("kitty -d ~/dotfiles"),
	{ description = "Open dotfiles in Terminal" }
)
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("firefox"), { description = "Open Browser" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"), { description = "Open File Manager" })

-- -----------------------------------------------------------------------------
-- Window Management & Vim Motions
-- -----------------------------------------------------------------------------
hl.bind(
	mainMod .. " + X",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/killactive.sh"),
	{ description = "Kill active window" }
)
hl.bind(
	mainMod .. " + SHIFT + X",
	hl.dsp.exec_cmd("hyprctl activewindow | grep pid | tr -d 'pid:' | xargs kill"),
	{ description = "Force kill window process" }
)

-- Vim Motions Focus (H / J / K / L)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { description = "Move focus left" })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }), { description = "Move focus down" })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }), { description = "Move focus up" })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }), { description = "Move focus right" })

-- Resizing using Shift + Vim Motions
hl.bind(
	mainMod .. " + SHIFT + H",
	hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
	{ repeating = true, description = "Reduce width" }
)
hl.bind(
	mainMod .. " + SHIFT + J",
	hl.dsp.window.resize({ x = 0, y = 100, relative = true }),
	{ repeating = true, description = "Increase height" }
)
hl.bind(
	mainMod .. " + SHIFT + K",
	hl.dsp.window.resize({ x = 0, y = -100, relative = true }),
	{ repeating = true, description = "Reduce height" }
)
hl.bind(
	mainMod .. " + SHIFT + L",
	hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
	{ repeating = true, description = "Increase width" }
)

-- Floating, Grouping, & Pinning
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle Floating" })
hl.bind(
	mainMod .. " + SHIFT + T",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-toggle-allfloat"),
	{ description = "Toggle floating for all workspace windows" }
)
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pin(), { description = "Pin floating window" })
hl.bind(mainMod .. " + G", hl.dsp.group.toggle(), { description = "Toggle window group" })
hl.bind(
	mainMod .. " + F",
	hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),
	{ description = "Toggle Fullscreen" }
)

-- -----------------------------------------------------------------------------
-- Launchers, Menus & Actions
-- -----------------------------------------------------------------------------
hl.bind(
	mainMod .. " + SPACE",
	hl.dsp.exec_cmd("~/dotfiles/rofi/scripts/launcher_t2"),
	{ description = "Open App Launcher" }
)
hl.bind(
	mainMod .. " + TAB",
	hl.dsp.exec_cmd("qs -p ~/.local/share/quickshell-overview ipc call overview toggle"),
	{ description = "Open Quickshell Window Overview" }
)
hl.bind(
	mainMod .. " + CTRL + SPACE",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/rofiselect.sh"),
	{ description = "Open Rofi Selector" }
)
hl.bind(
	mainMod .. " + V",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-cliphist"),
	{ description = "Open Clipboard Manager" }
)
hl.bind(
	mainMod .. " + CTRL + C",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-cliphist"),
	{ description = "Open Clipboard/Calendar" }
)

-- Screenshots
-- hl.bind("PRINT",                hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh"), { description = "Take a screenshot" })
hl.bind("PRINT", hl.dsp.exec_cmd("~/dotfiles/hypr/scripts/screenshot.sh"), { description = "Take a screenshot" })
hl.bind(
	mainMod .. " + PRINT",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh"),
	{ description = "Take a screenshot (Super)" }
)

-- -----------------------------------------------------------------------------
-- Scripts
-- -- -----------------------------------------------------------------------------
hl.bind(
	mainMod .. " + SHIFT + Q",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/logoutlaunch.sh"),
	{ description = "Logout Menu" }
)
hl.bind(
	mainMod .. " + SHIFT + W",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-wallpaper-app --random"),
	{ description = "Set Random Wallpaper" }
)
hl.bind(
	mainMod .. " + CTRL + TAB",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-toggle-statusbar"),
	{ description = "Toggle status bar" }
)
hl.bind(
	mainMod .. " + CTRL + W",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-wallpaper-app"),
	{ description = "Open Wallpaper Selector" }
)
hl.bind(
	mainMod .. " + SHIFT + R",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/loadconfig.sh"),
	{ description = "Reload Hyprland Config" }
)
hl.bind(
	mainMod .. " + CTRL + S",
	hl.dsp.exec_cmd("qs ipc call sidebar toggle"),
	{ description = "Open ML4W Sidebar widget" }
)
hl.bind(mainMod .. " + CTRL + P", hl.dsp.exec_cmd("hyprpicker -a"), { description = "Color Picker" })
hl.bind(
	mainMod .. " + D",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle-dock.sh"),
	{ description = "Toggle Docking mode" }
)

hl.bind(
	mainMod .. " + Z",
	hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle-low-res.sh"),
	{ description = "Toggle Low Res mode" }
)

-- -----------------------------------------------------------------------------
-- Dock
-- -- -----------------------------------------------------------------------------
hl.bind(
	mainMod .. " + SHIFT + D",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-reload-dock"),
	{ description = "Reload Dock" }
)
hl.bind(
	mainMod .. " + CTRL + D",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-toggle-dock"),
	{ description = "Toggle Dock" }
)
hl.bind(
	mainMod .. " + ALT + D",
	hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-toggle-dock-autohide"),
	{ description = "Toggle Dock Autohide" }
)

-- -----------------------------------------------------------------------------
-- Special Workspaces (Scratchpads) & Workspace Scroll
-- -----------------------------------------------------------------------------
hl.bind(
	mainMod .. " + S",
	hl.dsp.workspace.toggle_special("terminal"),
	{ description = "Toggle special workspace terminal" }
)
hl.bind(
	mainMod .. " + SHIFT + S",
	hl.dsp.window.move({ workspace = "special:terminal" }),
	{ description = "Move window to special workspace terminal" }
)
hl.bind(
	mainMod .. " + R",
	hl.dsp.workspace.toggle_special("special"),
	{ description = "Toggle special workspace special" }
)
hl.bind(
	mainMod .. " + SHIFT + R",
	hl.dsp.window.move({ workspace = "special:special" }),
	{ description = "Move window to special workspace special" }
)
hl.bind(mainMod .. " + M", hl.dsp.workspace.toggle_special("media"), { description = "Toggle special workspace media" })
hl.bind(
	mainMod .. " + SHIFT + M",
	hl.dsp.window.move({ workspace = "special:media" }),
	{ description = "Move window to special workspace special" }
)

hl.bind(
	mainMod .. " + C",
	hl.dsp.workspace.toggle_special("teams"),
	{ description = "Toggle special workspace terminal" }
)
hl.bind(
	mainMod .. " + SHIFT + C",
	hl.dsp.window.move({ workspace = "special:teams" }),
	{ description = "Move window to special workspace terminal" }
)

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Switch to next workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Switch to previous workspace" })

-- -----------------------------------------------------------------------------
-- Mouse Dragging & Resizing
-- -----------------------------------------------------------------------------
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + SHIFT + mouse:272", hl.dsp.window.resize(), { mouse = true })
-- -----------------------------------------------------------------------------
-- Laptop Multimedia & Function Keys
-- -----------------------------------------------------------------------------
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"),
	{ locked = true, repeating = true, description = "Raise volume" }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"),
	{ locked = true, repeating = true, description = "Lower volume" }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true, description = "Mute audio" }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true, description = "Mute microphone" }
)
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("brightnessctl -q s +10%"),
	{ locked = true, repeating = true, description = "Increase brightness" }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("brightnessctl -q s 10%-"),
	{ locked = true, repeating = true, description = "Decrease brightness" }
)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Next track" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Pause audio" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play audio" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Previous track" })
hl.bind("XF86Calculator", hl.dsp.exec_cmd("qalculate-gtk"), { description = "Open calculator" })
-- hl.bind("XF86Lock",             hl.dsp.exec_cmd("hyprlock"),                                     { description = "Lock screen" })
