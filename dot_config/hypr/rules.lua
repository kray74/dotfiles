local colors = require("noctalia/palette").colors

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

hl.window_rule({
	name = "highlight-xwayland",
	match = { xwayland = true },
	border_color = colors.tertiary,
})

hl.window_rule({
	name = "transparent-cut-windows",
	match = { tag = "cut" },
	opacity = 0.8,
})

-- Gaming

hl.window_rule({
	name = "tag-steam-games",
	match = { class = "^steam_app_.*" },
	tag = "+game",
})

hl.window_rule({
	name = "tag-wine-games",
	match = { class = [[.*\.exe$]], fullscreen = true },
	tag = "+game",
})

-- catch wine games which starts in windowed mode and then goes fullscreen
-- static effects wont be applied from window rules!
hl.on("window.fullscreen", function(window)
	if window.class:match("%.exe$") then
		hl.dispatch(hl.dsp.window.tag({ tag = "+game", window = window }))
		hl.dispatch(hl.dsp.window.move({ window = window, workspace = "special:game" }))
	end
end)

hl.window_rule({
	name = "game-window-rules",
	match = { tag = "game" },

	-- static effects (applied only on window creation)
	content = "game",
	workspace = "special:game",

	-- dynamic effects (applied at any time when tag added)
	immediate = true,
})

-- Applications

hl.window_rule({
	name = "openrgb-floating-settings",
	match = {
		class = [[org\.openrgb\.OpenRGB]],
		title = "Audio settings",
	},
	float = true,
})

hl.window_rule({
	name = "disable-hdr-for-vivaldi",
	match = {
		class = "^Vivaldi.*",
		fullscreen = true,
	},
	no_auto_hdr = true,
	-- no_vrr = true
})

hl.window_rule({
	name = "keepassxc-passkey-pin",
	match = {
		class = "org.keepassxc.KeePassXC",
		title = "KeePassXC - учётные данные ключа доступа",
		float = true,
	},
	pin = true,
	center = true,
})
