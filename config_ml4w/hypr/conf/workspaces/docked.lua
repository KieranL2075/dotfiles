local function map_workspaces(start_id, end_id, monitor_name)
	for i = start_id, end_id do
		hl.workspace_rule({
			workspace = tostring(i),
			monitor = monitor_name,
		})
	end
end

hl.workspace_rule({
	workspace = 1,
	monitor = "DP-5", -- Quotes around "DP-5" resolve the subtraction syntax error
	default = true,
})

map_workspaces(2, 3, "DP-5")
map_workspaces(4, 6, "HDMI-A-1")
map_workspaces(7, 9, "DP-7")
map_workspaces(10, 10, "DP-5")
