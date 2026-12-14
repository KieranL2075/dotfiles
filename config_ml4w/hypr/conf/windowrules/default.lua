hl.window_rule({
	name = "Kitty",
	match = {
		class = "kitty",
	},
	float = true,
	size = { "(monitor_w*0.5)", "(monitor_h*0.5)" },
})

hl.window_rule({
	name = "Picture-in-Picture",
	match = {
		title = "^(Picture-in-Picture)$",
	},
	float = true,
	pin = true,
	size = "34% 30%",
	opacity = "1.0 override 1.0 override",
})

hl.window_rule({
	name = "Image viewing",
	match = { class = "^(swayimg.*)$" },
	float = true,
	size = "34% 30%",
	opacity = "1.0 override 1.0 override",
})

hl.window_rule({
	{
		name = "Volume Control",
		match = { class = "^(pavucontrol)$" },
		float = true,
	},
	{
		name = "Bluetooth Manager",
		match = { class = "^(blueman-manager)$" },
		float = true,
	},
	{
		name = "Network Editor",
		match = { class = "^(nm-connection-editor)$" },
		float = true,
	},
	{
		name = "Calculator",
		match = { class = "^(qalculate-gtk)$" },
		float = true,
	},
})
