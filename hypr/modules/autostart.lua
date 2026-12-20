------------------------------------------------------------
-- AUTOSTART
------------------------------------------------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	hl.exec_cmd("swayosd-libinput-backend")
	hl.exec_cmd("swayosd-server")
	hl.exec_cmd("swaybg -i $HOME/.config/hypr/wallpapers/sasuke-uchiha-1920x1200-12181.jpg")
	-- hl.exec_cmd(
	-- 	"mpvpaper -o 'no-audio loop video-unscaled=no --panscan=1.0' eDP-1 \"$HOME/Videos/Dark Fountain,Deltarune wallpaper [TaUupYcpG8w].webm\""
	-- )
end)
