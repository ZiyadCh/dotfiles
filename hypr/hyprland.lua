------------------------------------------------------------
-- MODULES
------------------------------------------------------------
require("modules.monitors")
require("modules.autostart")
require("modules.animations")
require("modules.appearance")
require("modules.keybinds")
require("modules.webapps")
require("modules.plugins")
hl.config({
	general = {
		layout = "scrolling",
	},
	input = {
		kb_layout = "us,fr",
		kb_options = "grp:alt_shift_toggle",
		touchpad = {
			natural_scroll = true,
			disable_while_typing = true,
		},
	},
})

hl.config({
	scrolling = {
		follow_focus = true,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.window_rule({ name = "screensaver", match = { class = "asciivault" }, fullscreen = true })
