local mainMod = require("bind-base").mainMod
local ipc = "noctalia msg "

hl.bind("Super_L", hl.dsp.exec_raw(ipc .. "panel-toggle launcher"), { release = true, description = "Launcher" })

hl.bind(mainMod .. " + V", hl.dsp.exec_raw(ipc .. "panel-toggle clipboard"), { description = "Clipboard manager" })

hl.bind("ALT + Tab", hl.dsp.exec_raw(ipc .. "window-switcher hold"), { description = "Switch windows" })
hl.bind(
	"ALT + SHIFT + Tab",
	hl.dsp.exec_raw(ipc .. "window-switcher hold reverse"),
	{ description = "Switch windows (reverse order)" }
)

hl.bind("Print", hl.dsp.exec_raw(ipc .. "screenshot-annotate"), { description = "Screenshot tool" })
hl.bind("ALT + Print", hl.dsp.exec_raw(ipc .. "screenshot-window"), { description = "Screenshot active window" })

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
	mainMod .. " + F1",
	hl.dsp.exec_raw(ipc .. "panel-toggle kenn/keybind-cheatsheet:cheatsheet"),
	{ description = "Show keybind cheatsheet" }
)
hl.on("config.reloaded", function()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "plugin kenn/keybind-cheatsheet:data all refresh"))
end)

-- noctalia layer animations
-- https://docs.noctalia.dev/noctalia/compositor-settings/hyprland/?section=layer-animations#layer-animations
hl.layer_rule({
	name = "noctalia-no-anim",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
})

hl.layer_rule({
	name = "noctalia-blur",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})
