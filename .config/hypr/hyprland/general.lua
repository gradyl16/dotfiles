-- =================
-- === Variables ===
-- =================

hl.config({
	general = {
		border_size = 2,
		gaps_in = 3,
		gaps_out = 10,
	},
	group = {
		merge_groups_on_drag = false,
		groupbar = {
			indicator_height = 4,
			render_titles = false,
			keep_upper_gap = false,

			rounding = 2,
			rounding_power = 4,
			round_only_edges = false,
		},
	},
	decoration = {
		rounding = 2,
		rounding_power = 4,

		dim_inactive = true,
		dim_strength = 0.15,
		dim_special = 0.15,

		blur = {
			size = 3,
		},
	},
	dwindle = {
		preserve_split = true,
	},
	-- XWayland apps can't do fractional scaling: Hyprland would draw them at the logical
	-- size and resample the bitmap (×0.75 on HDMI-A-1, ×1.5 on DP-2), which garbles text.
	-- Render them at native pixels instead (crisp; on DP-2 they appear smaller, fix per app
	-- with QT_SCALE_FACTOR / GDK_SCALE if needed).
	xwayland = {
		force_zero_scaling = true,
	},
	misc = {
		disable_hyprland_logo = true,
		force_default_wallpaper = 2,

		font_family = "FiraCode Nerd Font",
		splash_font_family = "FiraCode Nerd Font",

		mouse_move_enables_dpms = true,
		key_press_enables_dpms = true,
	},
})
