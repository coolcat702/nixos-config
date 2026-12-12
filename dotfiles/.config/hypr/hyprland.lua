local c = dofile(os.getenv("HOME") .. "/.config/hypr/mocha.lua")

local terminal = "kitty"
local browser = "firefox"
local files = "thunar"
local menu = "walker"
local bar = "waybar"
local screenshot =
	[[mkdir -p "$HOME/Pictures/screenshots" && grim -g "$(slurp)" "$HOME/Pictures/screenshots/screenshot-$(date +%Y%m%d-%H%M%S).png" && wl-copy < "$(ls -t "$HOME/Pictures/screenshots"/screenshot-*.png | head -n1)" && notify-send "Screenshot" "Saved and copied to clipboard." -i "$(ls -t "$HOME/Pictures/screenshots"/screenshot-*.png | head -n1)"]]

hl.on("hyprland.start", function()
	hl.exec_cmd("asusctl profile set quiet")
	hl.exec_cmd("wl-clip-persist -c both")
	hl.exec_cmd("swaync")
	hl.exec_cmd("swaybg -i ~/.config/hypr/background.png")
	hl.exec_cmd("elephant")
	hl.exec_cmd("walker --gapplication-service")
	hl.exec_cmd("hyprlock --immediate-render")
	hl.exec_cmd('hyprctl setcursor "Bibata-Modern-Ice" 20')
	hl.exec_cmd("hypridle")
	hl.exec_cmd(bar)
	hl.exec_cmd(terminal)
end)

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 15,
		border_size = 2,
		["col.active_border"] = c.blue,
		["col.inactive_border"] = c.surface1,
		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},

	xwayland = {
		force_zero_scaling = true,
	},

	decoration = {
		rounding = 15,
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = c.base,
		},
		blur = {
			enabled = true,
			size = 7,
			passes = 2,
			noise = 0.1,
			contrast = 1,
		},
	},

	animations = {
		enabled = true,
		-- bezier = "myBezier, 0.05, 0.9, 0.1, 1.05",
		-- animation = {
		-- 	"windows, 1, 7, myBezier",
		-- 	"windowsOut, 1, 7, default, popin 75%",
		-- 	"border, 1, 10, default",
		-- 	"borderangle, 1, 8, default",
		-- 	"fade, 1, 7, default",
		-- 	"workspaces, 1, 6, default",
		-- },
	},

	misc = {
		disable_splash_rendering = true,
		disable_hyprland_logo = true,
	},

	input = {
		touchpad = {
			disable_while_typing = false,
		},
		accel_profile = "flat",
	},
})

hl.monitor({
	output = "",
	scale = 1.67,
})

hl.curve("myBezier", {
	type = "bezier",
	points = { { 0.05, 0.9 }, { 0.1, 1.05 } },
})

-- 3. Declare each individual animation rule
hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 75%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })
-- animations = {
-- 	enabled = true,
-- 	bezier = "myBezier, 0.05, 0.9, 0.1, 1.05",
-- 	animation = {
-- 		"windows, 1, 7, myBezier",
-- 		"windowsOut, 1, 7, default, popin 75%",
-- 		"border, 1, 10, default",
-- 		"borderangle, 1, 8, default",
-- 		"fade, 1, 7, default",
-- 		"workspaces, 1, 6, default",
-- 	},
-- }

-- Keybinds
local mod = "SUPER"

-- Apps
hl.bind(mod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + M", hl.dsp.exit())
hl.bind(mod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + V", hl.dsp.window.float())
hl.bind(mod .. " + R", hl.dsp.exec_cmd(files))
hl.bind(mod .. " + N", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mod .. " + ESCAPE", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd(screenshot))
hl.bind(mod .. " + W", hl.dsp.exec_cmd("pkill " .. bar .. " || " .. bar))

-- Audio / Brightness
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl -- set-sink-volume 0 -5%"))
hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl -- set-sink-volume 0 -1%"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl -- set-sink-volume 0 +5%"))
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl -- set-sink-volume 0 +1%"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl -- set-sink-mute 0 toggle"))

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"))
hl.bind("SHIFT + XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 1%-"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s +5%"))
hl.bind("SHIFT + XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s +1%"))

-- Navigation & Window Management
local directions = {
	H = { d = "left", x = -20, y = 0 },
	L = { d = "right", x = 20, y = 0 },
	K = { d = "up", x = 0, y = -20 },
	J = { d = "down", x = 0, y = 20 },
}
for key, dir in pairs(directions) do
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = dir.d }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = dir.d }))
	hl.bind(mod .. " + CTRL + " .. key, hl.dsp.window.resize({ x = dir.x, y = dir.y }))
end

-- Workspaces
for i = 1, 10 do
	local s = tostring(i)
	hl.bind(mod .. " + " .. s:sub(#s, #s), hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. s:sub(#s, #s), hl.dsp.window.move({ workspace = i }))
end
