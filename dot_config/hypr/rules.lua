-- "maximize" single window in workspace
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0 })
hl.window_rule({
	name = "no-gaps-wtv1",
	match = { float = false, workspace = "w[tv1]" },
	border_size = 0,
	rounding = 0,
})

-- ignore maximize requests from all apps
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- fix some dragging issues with XWayland
local drag_wayland = hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})
-- TODO: remove if no issues found with rule disabled
drag_wayland:set_enabled(false)
