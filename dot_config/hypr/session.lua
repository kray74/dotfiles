local manager = "uwsm-app -- "

-- autostart
hl.on("hyprland.start", function()
	hl.dispatch(hl.dsp.exec_raw(M.manager .. "flatpak run org.keepassxc.KeePassXC"))
	hl.dispatch(hl.dsp.exec_raw(M.manager .. "flatpak run org.openrgb.OpenRGB"))
end)

hl.window_rule({
	name = "openrgb-to-scratchpad",
	match = { class = [[org\.openrgb\.OpenRGB]] },
	workspace = "special:magic silent",
})

hl.window_rule({
	name = "keepassxc-to-scratchpad",
	match = { class = [[org\.keepassxc\.KeePassXC]] },
	workspace = "special:magic silent",
})

return { manager = manager }
