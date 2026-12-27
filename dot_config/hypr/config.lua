hl.config({
	general = {
		layout = "dwindle",
		gaps_in = 5,
		gaps_out = 10,
		border_size = 2,
		allow_tearing = true,
		no_focus_fallback = true,
	},

	decoration = {
		rounding = 15,
		dim_special = 0.4,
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
		direct_scanout = 2,
		send_content_type = true,
	},

	ecosystem = {
		no_donation_nag = true,
	},
})

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
	master = {
		new_status = "master",
	},
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

hl.config({
	layers = {
		allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
	},
})
