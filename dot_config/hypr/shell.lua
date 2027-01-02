local colors = require("noctalia/palette").colors
local ipc = "noctalia msg "

local M = {
	colors = colors,
	ipc = ipc,
}

function M.hide_all_panels()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "panel-close launcher"))
	hl.dispatch(hl.dsp.exec_raw(ipc .. "panel-close clipboard"))
end

function M.toggle_launcher()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "panel-toggle launcher"))
end

function M.toggle_clipboard_manager()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "panel-toggle clipboard"))
end

--- @param opts {reverse: boolean?}
function M.window_switcher(opts)
	local reverse = ""
	if opts and opts.reverse then
		reverse = " reverse"
	end

	hl.dispatch(hl.dsp.exec_raw(ipc .. "window-switcher hold" .. reverse))
end

function M.screenshot_tool()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "screenshot-annotate"))
end

function M.screenshot_active_window()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "screenshot-window"))
end

function M.volume_mute()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "volume-mute"))
end

function M.volume_up()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "volume-up"))
end

function M.volume_down()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "volume-down"))
end

hl.config({
	general = {
		col = {
			active_border = colors.primary,
			inactive_border = colors.outline_variant,
		},
	},
	decoration = {
		shadow = {
			color = colors.shadow,
		},
		glow = {
			--color = rgba,
		},
	},
	group = {
		col = {
			border_active = colors.primary,
			border_inactive = colors.outline_variant,
			border_locked_active = colors.error,
			border_locked_inactive = colors.outline_variant,
		},

		groupbar = {
			col = {
				active = colors.primary,
				inactive = colors.surface,
				locked_active = colors.error,
				locked_inactive = colors.surface,
			},
			text_color = colors.on_primary,
			text_color_inactive = colors.on_surface,
			text_color_locked_active = colors.on_error,
			text_color_locked_inactive = colors.on_surface,
		},
	},
})

hl.layer_rule({
	name = "noctalia-no-anim",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
})

hl.layer_rule({
	name = "noctalia-dim-around",
	match = { namespace = "^noctalia-(panel|window-switcher)$" },
	dim_around = true,
})

return M
