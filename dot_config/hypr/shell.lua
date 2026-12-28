local ipc = "noctalia msg "

hl.on("config.reloaded", function()
	hl.dispatch(hl.dsp.exec_raw(ipc .. "plugin kenn/keybind-cheatsheet:data all refresh"))
end)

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

return { ipc = ipc }
