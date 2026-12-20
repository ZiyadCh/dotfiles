------------------------------------------------------------
-- MONITORS
------------------------------------------------------------

hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "0x0",
	scale = 1,
})
hl.monitor({ output = "HDMI-A-1", mode = "1920x1200@60", position = "0x0", scale = 1, mirror = "eDP-1" })
hl.monitor({ output = "DP-2", mode = "1920x1200@60", position = "0x0", scale = 1, mirror = "eDP-1" })
hl.monitor({ output = "DP-4", mode = "1920x1200@60", position = "0x0", scale = 1, mirror = "eDP-1" })

hl.monitor({ output = "", mode = "1920x1200@60", position = "auto", scale = 1, mirror = "eDP-1" })

hl.config({
	scrolling = {
		column_width = 0.8,
		follow_focus = true,
	},
})
