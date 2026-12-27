hl.curve("snappy", { type = "spring", mass = 1, stiffness = 400, damping = 32 })
hl.curve("stiff", { type = "spring", mass = 1, stiffness = 700, damping = 53 })
hl.curve("damping", { type = "spring", mass = 1, stiffness = 1000, damping = 90 })

hl.animation({ leaf = "windows", enabled = true, speed = 1, spring = "stiff", style = "popin" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 1, spring = "snappy" })

hl.animation({ leaf = "fade", enabled = true, speed = 1, spring = "damping" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 1, spring = "damping", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 1, spring = "snappy", style = "slide top" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 1, spring = "damping", style = "slide bottom" })
