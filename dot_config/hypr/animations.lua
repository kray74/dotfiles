-- Default curves and animations, see https://wiki.hypr.land/configuring/core/animations/
--hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
--hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
--hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
--hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
--hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- damping ratio = damping / (2 * sqrt(mass * stiffness))
-- gentle ratio: 0.64 (120, 14)
-- bouncy ratio: 0.29 (300, 10)
-- stiff ratio: 0.94 (700, 50)
-- ratio: 0.75
hl.curve("snappy", { type = "spring", mass = 1.0, stiffness = 400, damping = 30 })

--hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
--hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
--hl.animation({ leaf = "windows", enabled = true, speed = 4, spring = "test2", style = "slide" })
--hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, spring = "test2", style = "popin" })
--hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, spring = "test2", style = "popin" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2, spring = "snappy" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "default" })
--hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
--hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
--hl.animation({ leaf = "fadeDim", enabled = true, speed = 2, bezier = "quick" })
--hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
--hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
--hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
--hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
--hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
--hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
--hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
--hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
--hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

hl.animation({
	leaf = "specialWorkspace",
	enabled = true,
	speed = 2,
	spring = "snappy",
	style = "slide top",
})
