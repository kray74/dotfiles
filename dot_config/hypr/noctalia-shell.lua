local mainMod = require("bind-base").mainMod

-- noctalia run as a systemd unit
--[[hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
end)]]

local ipc = "noctalia msg "

hl.bind("Super_L", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"), { release = true })
hl.bind("ALT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold reverse"))
hl.bind("Print", hl.dsp.exec_cmd(ipc .. "screenshot-annotate"))
hl.bind("ALT + Print", hl.dsp.exec_cmd(ipc .. "screenshot-window"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"))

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
