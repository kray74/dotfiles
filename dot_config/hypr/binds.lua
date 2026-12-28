local base = require("helpers")
local manager = require("session").manager
local ipc = require("shell").ipc
local mainMod = "super"

local terminal = "kitty"
local browser = "flatpak run com.vivaldi.Vivaldi"

-- Applications
hl.bind(mainMod .. " + 1", hl.dsp.exec_raw(manager .. terminal), { description = "Launch terminal" })
hl.bind(mainMod .. " + 2", hl.dsp.exec_raw(manager .. browser), { description = "Launch browser" })

-- Windows
hl.bind(mainMod .. " + q", hl.dsp.window.close(), { description = "Close window" })
hl.bind(mainMod .. " + g", hl.dsp.group.toggle(), { description = "Toggle window group" })
hl.bind(mainMod .. " + f", hl.dsp.window.float(), { description = "Toggle window floating" })
hl.bind(
	mainMod .. " + alt + f",
	hl.dsp.window.fullscreen({ mode = "fullscreen" }),
	{ description = "Toggle window fullscreen" }
)
hl.bind(mainMod .. " + c", hl.dsp.window.center(), { description = "Center window" })

hl.bind(mainMod .. " + w", hl.dsp.submap("window"), { description = "Window management mode" })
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
		base.move_window_to_previous_workspace({ follow = false })
	end, { description = "Silently move window to previous workspace" })
	hl.bind("alt + j", function()
		base.move_window_to_special_workspace({ follow = false })
	end, { description = "Silently move window to the scratchpad" })
	hl.bind("alt + k", function()
		base.move_window_to_special_workspace({ workspace = "game", follow = false })
	end, { description = "Silently move window to the game workspace" })
	hl.bind("alt + l", function()
		base.move_window_to_next_workspace({ follow = false })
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

-- move window between workspaces
hl.bind(
	mainMod .. " + alt + h",
	base.move_window_to_previous_workspace,
	{ description = "Move window to the previous workspace" }
)
hl.bind(
	mainMod .. " + alt + l",
	base.move_window_to_next_workspace,
	{ description = "Move window to the next workspace" }
)
hl.bind(
	mainMod .. " + alt + j",
	base.move_window_to_special_workspace,
	{ description = "Move window to the scratchpad" }
)
hl.bind(mainMod .. " + alt + k", function()
	base.move_window_to_special_workspace({ workspace = "game" })
end, { description = "Move window to the game workspace" })

-- Other
hl.bind(mainMod .. " + s", hl.dsp.layout("swapsplit"), { description = "swap split" })
hl.bind(mainMod .. " + alt + s", hl.dsp.layout("togglesplit"), { description = "toggle split" })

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
hl.bind("super_l", hl.dsp.exec_raw(ipc .. "panel-toggle launcher"), { release = true, description = "Launcher" })

hl.bind(mainMod .. " + v", hl.dsp.exec_raw(ipc .. "panel-toggle clipboard"), { description = "Clipboard manager" })

hl.bind("alt + tab", hl.dsp.exec_raw(ipc .. "window-switcher hold"), { description = "Switch windows" })
hl.bind(
	"alt + shift + tab",
	hl.dsp.exec_raw(ipc .. "window-switcher hold reverse"),
	{ description = "Switch windows (reverse order)" }
)

hl.bind("print", hl.dsp.exec_raw(ipc .. "screenshot-annotate"), { description = "Screenshot tool" })
hl.bind("alt + print", hl.dsp.exec_raw(ipc .. "screenshot-window"), { description = "Screenshot active window" })

-- volume control
hl.bind("XF86AudioMute", hl.dsp.exec_raw(ipc .. "volume-mute"), { locked = true, description = "Mute audio volume" })
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_raw(ipc .. "volume-up"),
	{ locked = true, repeating = true, description = "Audio volume up" }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_raw(ipc .. "volume-down"),
	{ locked = true, repeating = true, description = "Audio volume down" }
)
hl.bind(
	mainMod .. " + mouse_down",
	hl.dsp.exec_raw(ipc .. "volume-down"),
	{ locked = true, submap_universal = true, description = "Audio volume down" }
)
hl.bind(
	mainMod .. " + mouse_up",
	hl.dsp.exec_raw(ipc .. "volume-up"),
	{ locked = true, submap_universal = true, description = "Audio volume up" }
)

-- keybind cheatsheet plugin
hl.bind(
	mainMod .. " + f1",
	hl.dsp.exec_raw(ipc .. "panel-toggle kenn/keybind-cheatsheet:cheatsheet"),
	{ description = "Show keybind cheatsheet" }
)

return { mainMod = mainMod }
