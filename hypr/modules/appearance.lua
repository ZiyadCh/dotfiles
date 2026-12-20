hl.config({

	-- borders
	general = {
		border_size = 5,
		gaps_in = 10,
		gaps_out = 10,
		col = {
			active_border = {
				-- colors = {
				-- 	"rgba(000000ff)", -- bright center
				-- 	"rgba(4d7fffff)", -- blue
				-- 	"rgba(aa78ffff)", -- violet
				-- 	"rgba(ffffffff)", -- bright center
				-- },
				-- colors = {
				-- 	"rgba(63cfffff)", -- cyan
				-- 	"rgba(4d7fffff)", -- blue
				-- 	"rgba(aa78ffff)", -- violet
				-- 	"rgba(ff4abaff)", -- pink
				-- 	"rgba(ffb347ff)", -- warm highlight
				-- 	"rgba(ffffffff)", -- bright center
				-- },
				--
				colors = {
					"rgba(aa78ffff)", -- violet
					"rgba(4d7fffff)", -- blue
					"rgba(8d7fffff)", -- blue
				},
				angle = 45,
			},
		},
	},
	decoration = {
		rounding = 0,
		-- inner glow
		glow = {
			enabled = 0,
			range = 60,
			color = 0xff110033,
			-- render_power = 2,
		},

		-- opacity & blur
		active_opacity = 0.85,
		inactive_opacity = 0.75,

		blur = {
			enabled = true,
			size = 1,
			passes = 3,
			noise = 0,
			vibrancy = 1,
			contrast = 1.3,
		},

		shadow = {
			enabled = true,
			range = 40,
			render_power = 4,
			color = 0xff000000,
		},
	},
})

hl.window_rule({
	name = "opacity",
	match = {
		class = "helium",
	},

	opacity = "0.95 override 0.95 override ",
})

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprctl setcursor kris-cursor-linux 42")
end)

hl.layer_rule({
	match = { namespace = "logout_dialog" },
	blur = true,
})
