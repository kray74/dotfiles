local mainMod = require("bind-base").mainMod

local terminal = "kitty"

hl.config({
	general = {
		no_focus_fallback = true,
	},
	binds = {
		drag_threshold = 20,
		hide_special_on_workspace_change = true,
		movefocus_cycles_groupfirst = true,
	},
})

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
--[[hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)]]
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
--hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())

-- move focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))

-- move window inside workspace
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.move({ direction = "l", group_aware = true }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.move({ direction = "d", group_aware = true }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.move({ direction = "u", group_aware = true }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.move({ direction = "r", group_aware = true }))

-- move window between workspaces
hl.bind(mainMod .. " + ALT + H", function()
	hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
	hl.dispatch(hl.dsp.window.move({ workspace = "-1" }))
end)
hl.bind(mainMod .. " + ALT + L", function()
	hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
	hl.dispatch(hl.dsp.window.move({ workspace = "+1" }))
end)
hl.bind(mainMod .. " + ALT + S", function()
	hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
	hl.dispatch(hl.dsp.window.move({ workspace = "special:magic" }))
end)

-- switch workspaces
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

-- media keys
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- mouse binds
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + mouse:274", hl.dsp.window.close(), { click = true })
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "-1" }))
