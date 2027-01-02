hl.config({
	general = {
		layout = "dwindle",
		gaps_in = 5,
		gaps_out = 10,
		border_size = 2,
		allow_tearing = true,
		no_focus_fallback = true,
	},

	dwindle = {
		preserve_split = true,
	},

	decoration = {
		rounding = 15,
		-- for special workspace background
		dim_special = 0.6,
		-- for floating panels (e.g. launcher) background
		dim_around = 0.6,
		-- for inactive windows (e.g. in window submap)
		dim_strength = 0.5,

		blur = {
			variant = "frost",
		},
	},

	group = {
		groupbar = {
			height = 24,
			font_size = 16,
			keep_upper_gap = false,
			gradients = true,
			gradient_rounding = 10,
			indicator_height = 0,
		},
	},

	input = {
		kb_layout = "us,ru",
		kb_options = "grp:win_space_toggle",

		numlock_by_default = true,
		follow_mouse = 1,
	},

	binds = {
		drag_threshold = 20,
		hide_special_on_workspace_change = true,
		movefocus_cycles_groupfirst = true,
		scroll_event_delay = 0,
	},

	misc = {
		middle_click_paste = false,
	},

	render = {
		direct_scanout = 1,
	},

	ecosystem = {
		no_donation_nag = true,
	},
})
