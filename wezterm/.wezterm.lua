local wezterm = require("wezterm")
local act = wezterm.action
local config = {}

config.font = wezterm.font_with_fallback({
	{
		family = "BlexMono Nerd Font Mono",
		weight = "Regular",
		harfbuzz_features = { "calt=0", "clig=0", "liga=0" },
	},
	{
		family = "Noto Sans Mono CJK TC",
		weight = "Regular",
	},
	{
		family = "Noto Sans Mono CJK SC",
		weight = "Regular",
	},
	"Noto Color Emoji",
})

config.font_size = 16.0
config.window_background_opacity = 0.95
config.initial_cols = 87
config.initial_rows = 24
config.inactive_pane_hsb = {
	saturation = 0.9,
	brightness = 0.8,
}
config.macos_window_background_blur = 5
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.native_macos_fullscreen_mode = false

config.use_fancy_tab_bar = true
config.window_frame = {
	active_titlebar_bg = "#1e1e2e",
}
config.window_background_image = ""
config.window_background_image_hsb = {
	brightness = 0.3,
	hue = 1.0,
	saturation = 1.0,
}
function get_appearance()
	if wezterm.gui then
		return wezterm.gui.get_appearance()
	end
	return "Dark"
end

function scheme_for_appearance(appearance)
	if appearance:find("Dark") then
		return "tokyonight-storm"
	else
		return "tokyonight-storm"
		--return "rose-pine-moon"
	end
end

config.colors = {
	cursor_bg = "#f5e0dc",
	selection_bg = "#313244",
}

config.color_scheme = scheme_for_appearance(get_appearance())
config.keys = {
	{ key = "t", mods = "CMD|OPT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "n", mods = "CMD|OPT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "w", mods = "CMD|OPT", action = act.CloseCurrentPane({ confirm = true }) },
	{ key = "T", mods = "CMD|SHIFT", action = act.PaneSelect({ mode = "MoveToNewTab" }) },
	{ key = "LeftArrow", mods = "CMD|OPT", action = act.ActivatePaneDirection("Left") },
	{ key = "RightArrow", mods = "CMD|OPT", action = act.ActivatePaneDirection("Right") },
	{ key = "UpArrow", mods = "CMD|OPT", action = act.ActivatePaneDirection("Up") },
	{ key = "DownArrow", mods = "CMD|OPT", action = act.ActivatePaneDirection("Down") },
	{ key = "h", mods = "CMD|OPT", action = act.ActivatePaneDirection("Left") },
	{ key = "j", mods = "CMD|OPT", action = act.ActivatePaneDirection("Down") },
	{ key = "k", mods = "CMD|OPT", action = act.ActivatePaneDirection("Up") },
	{ key = "l", mods = "CMD|OPT", action = act.ActivatePaneDirection("Right") },
	{ key = "h", mods = "CMD|CTRL|OPT", action = act.AdjustPaneSize({ "Left", 1 }) },
	{ key = "j", mods = "CMD|CTRL|OPT", action = act.AdjustPaneSize({ "Down", 1 }) },
	{ key = "k", mods = "CMD|CTRL|OPT", action = act.AdjustPaneSize({ "Up", 1 }) },
	{ key = "l", mods = "CMD|CTRL|OPT", action = act.AdjustPaneSize({ "Right", 1 }) },
}

return config
