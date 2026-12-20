------------------------------------------------------------
-- SCREEN SAVER
-- asciivault (cmatrix) kitty windows open fullscreen
------------------------------------------------------------

hl.window_rule({
	name = "ascii-screensaver",
	match = { class = "asciivault" },
	fullscreen = true,
})