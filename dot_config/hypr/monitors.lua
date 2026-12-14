hl.monitor({
	output = "",
	mode = "2560x1440@165",
	bitdepth = 10,
	sdrbrightness = 1.0,
	position = "auto",
	scale = "auto",
	vrr = 3,
})

hl.config({
	render = {
		direct_scanout = 2,
		send_content_type = true,
	},
})
