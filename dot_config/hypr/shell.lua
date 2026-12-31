local M = {}

local ipc = "noctalia msg "
M.ipc = ipc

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
