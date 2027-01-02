local ws = require("dynamic-workspaces")
local manager = require("session").manager
local shell = require("shell")
local mainMod = "super"

local terminal = "kitty"
local browser = "flatpak run com.vivaldi.Vivaldi"

-- Register bind action followed by a submap reset
---@param key string
---@param action function|HL.Dispatcher
---@param description string
---@return HL.Keybind
local function auto_reset(key, action, description)
	return hl.bind(key, function()
		hl.dispatch(action)
		hl.dispatch(hl.dsp.submap("reset"))
	end, { description = description })
end

hl.bind("super_l", function()
	shell.hide_all_panels()
	hl.dispatch(hl.dsp.submap("system"))
end, { release = true, description = "+system" })

hl.define_submap("system", function()
	-- ignore not bound keys
	hl.bind("catchall", hl.dsp.no_op())

	-- quit submap mode
	hl.bind("escape", hl.dsp.submap("reset"), { description = "Cancel" })

	-- shell
	auto_reset("super_l", shell.toggle_launcher, "Launcher")
	auto_reset("v", shell.toggle_clipboard_manager, "Clipboard manager")

	-- applications
	auto_reset("1", hl.dsp.exec_raw(manager .. terminal), "Launch terminal")
	auto_reset("2", hl.dsp.exec_raw(manager .. browser), "Launch browser")

	-- windows
	auto_reset("q", hl.dsp.window.close(), "Close window")
	auto_reset("g", hl.dsp.group.toggle(), "Toggle window group")
	auto_reset("f", hl.dsp.window.float(), "Toggle window floating")
	auto_reset("shift + f", hl.dsp.window.fullscreen({ mode = "fullscreen" }), "Toggle window fullscreen")
	auto_reset("c", hl.dsp.window.center(), "Center floating window")
	auto_reset("h", hl.dsp.focus({ direction = "l" }), "Move focus left")
	auto_reset("j", hl.dsp.focus({ direction = "d" }), "Move focus down")
	auto_reset("k", hl.dsp.focus({ direction = "u" }), "Move focus up")
	auto_reset("l", hl.dsp.focus({ direction = "r" }), "Move focus right")
	auto_reset("x", hl.dsp.window.tag({ tag = "cut" }), "Cut window")
	auto_reset("p", function()
		local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
		for _, window in ipairs(hl.get_windows({ tag = "cut" })) do
			hl.dispatch(hl.dsp.window.move({ window = window, workspace = workspace }))
			hl.dispatch(hl.dsp.window.tag({ window = window, tag = "-cut" }))
		end
	end, "Move cut-out windows here")
	auto_reset("u", function()
		for _, window in ipairs(hl.get_windows({ tag = "cut" })) do
			hl.dispatch(hl.dsp.window.tag({ window = window, tag = "-cut" }))
		end
	end, "Undo cut windows")

	-- move window between workspaces
	auto_reset("alt + h", ws.move_window_to_previous_workspace, "Move window to the previous workspace")
	auto_reset("alt + l", ws.move_window_to_next_workspace, "Move window to the next workspace")
	auto_reset("alt + j", ws.move_window_to_special_workspace, "Move window to the scratchpad")
	auto_reset("alt + k", function()
		ws.move_window_to_special_workspace({ workspace = "game" })
	end, "Move window to the game workspace")

	-- other
	auto_reset("s", hl.dsp.layout("swapsplit"), "swap split")
	auto_reset("shift + s", hl.dsp.layout("togglesplit"), "toggle split")
end)

hl.bind(mainMod .. " + w", hl.dsp.submap("window"), { description = "+window" })
hl.define_submap("window", function()
	hl.bind("escape", hl.dsp.submap("reset"))

	hl.bind("h", hl.dsp.focus({ direction = "l" }), { description = "Move focus left" })
	hl.bind("j", hl.dsp.focus({ direction = "d" }), { description = "Move focus down" })
	hl.bind("k", hl.dsp.focus({ direction = "u" }), { description = "Move focus up" })
	hl.bind("l", hl.dsp.focus({ direction = "r" }), { description = "Move focus right" })

	hl.bind(
		"shift + h",
		hl.dsp.window.move({ direction = "l", group_aware = true }),
		{ description = "Move window left" }
	)
	hl.bind(
		"shift + j",
		hl.dsp.window.move({ direction = "d", group_aware = true }),
		{ description = "Move window down" }
	)
	hl.bind(
		"shift + k",
		hl.dsp.window.move({ direction = "u", group_aware = true }),
		{ description = "Move window up" }
	)
	hl.bind(
		"shift + l",
		hl.dsp.window.move({ direction = "r", group_aware = true }),
		{ description = "Move window right" }
	)

	hl.bind("alt + h", function()
		ws.move_window_to_previous_workspace({ follow = false })
	end, { description = "Silently move window to previous workspace" })
	hl.bind("alt + j", function()
		ws.move_window_to_special_workspace({ follow = false })
	end, { description = "Silently move window to the scratchpad" })
	hl.bind("alt + k", function()
		ws.move_window_to_special_workspace({ workspace = "game", follow = false })
	end, { description = "Silently move window to the game workspace" })
	hl.bind("alt + l", function()
		ws.move_window_to_next_workspace({ follow = false })
	end, { description = "Silently move window to next workspace" })

	hl.bind("q", hl.dsp.window.close(), { description = "Close window" })
	hl.bind("f", hl.dsp.window.float(), { description = "Toggle window floating" })
	hl.bind("s", hl.dsp.layout("swapsplit"), { description = "swap split" })
	-- works with floating windows too
	hl.bind("n", hl.dsp.window.cycle_next(), { description = "Focus next window" })
	hl.bind("shift + n", hl.dsp.window.cycle_next({ next = false }), { description = "Focus previous window" })

	-- ignore other keys
	hl.bind("catchall", hl.dsp.no_op())
end)

-- dim inactive windows in window management mode
hl.on("keybinds.submap", function(name)
	if name == "window" then
		hl.config({ decoration = { dim_inactive = true } })
	elseif name == "" then
		hl.config({ decoration = { dim_inactive = false } })
	end
end)

-- Workspaces

-- switch workspaces
hl.bind(mainMod .. " + h", PrevWorkspace, { description = "Previous workspace" })
hl.bind(mainMod .. " + j", hl.dsp.workspace.toggle_special("magic"), { description = "Toggle scratchpad" })
hl.bind(mainMod .. " + k", hl.dsp.workspace.toggle_special("game"), { description = "Toggle game workspace" })
hl.bind(mainMod .. " + l", NextWorkspace, { description = "Next workspace" })

-- reserved for overview or something similar
hl.bind(mainMod .. " + tab", hl.dsp.no_op(), { description = "Reserved for future use" })

-- media keys
hl.bind("XF86AudioPrev", hl.dsp.exec_raw("playerctl previous"), { locked = true, description = "Previous audio track" })
hl.bind("XF86AudioNext", hl.dsp.exec_raw("playerctl next"), { locked = true, description = "Next audio track" })
hl.bind(
	"XF86AudioPause",
	hl.dsp.exec_raw("playerctl play-pause"),
	{ locked = true, description = "Play/pause audio track" }
)
hl.bind(
	"XF86AudioPlay",
	hl.dsp.exec_raw("playerctl play-pause"),
	{ locked = true, description = "Play/pause audio track" }
)

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- shell
hl.bind("alt + tab", shell.window_switcher, { description = "Switch windows" })
hl.bind("alt + shift + tab", function()
	shell.window_switcher({ reverse = true })
end, { description = "Switch windows (reverse order)" })

hl.bind("print", shell.screenshot_tool, { description = "Screenshot tool" })
hl.bind("alt + print", shell.screenshot_active_window, { description = "Screenshot active window" })

-- volume control
hl.bind("XF86AudioMute", shell.volume_mute, { locked = true, description = "Mute audio volume" })
hl.bind("XF86AudioRaiseVolume", shell.volume_up, { locked = true, repeating = true, description = "Audio volume up" })
hl.bind(
	"XF86AudioLowerVolume",
	shell.volume_down,
	{ locked = true, repeating = true, description = "Audio volume down" }
)
hl.bind(
	mainMod .. " + mouse_down",
	shell.volume_down,
	{ locked = true, submap_universal = true, description = "Audio volume down" }
)
hl.bind(
	mainMod .. " + mouse_up",
	shell.volume_up,
	{ locked = true, submap_universal = true, description = "Audio volume up" }
)

return { mainMod = mainMod }
