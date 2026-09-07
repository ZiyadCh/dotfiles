hl.config({

	-- borders
	general = {
		border_size = 6,
		gaps_in = 10,
		gaps_out = 15,
		col = {
			active_border = {
				colors = {
					"rgba(63cfffff)", -- cyan
					"rgba(4d7fffff)", -- blue
					"rgba(aa78ffff)", -- violet
					-- "rgba(ff4abaff)", -- pink
					-- "rgba(ffb347ff)", -- warm highlight
					-- "rgba(ffffffff)", -- bright center
				},
				angle = 45,
			},
		},
	},
	decoration = {
		rounding = 0,

		-- inner glow
		glow = {
			enabled = 1,
			range = 90,
			color = 0xff442255,
			-- render_power = 2,
		},

		-- opacity & blur
		active_opacity = 0.90,
		inactive_opacity = 0.65,

		blur = {
			enabled = true,
			size = 2,
			passes = 4,
			noise = 0.1,
			vibrancy = 1,
			contrast = 2,
		},

		shadow = {
			enabled = true,
			range = 10,
			render_power = 9,
			color = 0xff332244,
		},
	},
})

hl.window_rule({
	name = "opacity",
	match = {
		class = "helium",
	},

	opacity = "0.90 override 0.95 override ",
})
hl.layer_rule({
	match = { namespace = "waybar" },
	blur = true,
})

hl.layer_rule({
	match = { namespace = "rofi" },
	blur = false,
})

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprctl setcursor Qogir-light 64")
end)
