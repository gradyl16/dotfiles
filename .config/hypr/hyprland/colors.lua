-- Catppuccin Frappé palette (official port: github.com/catppuccin/hyprland)
local M = require("hyprland.catppuccin-frappe")

hl.window_rule({
	match = {
		xwayland = true,
	},
	border_color = M.peach,
})

hl.window_rule({
	match = {
		float = true,
	},
	decorate = false,
})

hl.window_rule({
	match = {
		class = "^(hyprpolkitagent|gcr-prompter)$",
	},
	decorate = true,
})

hl.config({
	general = {
		col = {
			active_border = {
				colors = { M.blue, M.mauve },
				angle = 90,
			},
			inactive_border = M.surface1,
			nogroup_border = M.surface0,
			nogroup_border_active = {
				colors = { M.blue, M.mauve },
				angle = 90,
			},
		},
		border_size = 2,
	},
	group = {
		col = {
			border_inactive = {
				colors = { M.blue, M.mauve },
				angle = 90,
			},
			border_active = {
				colors = { M.blue, M.green },
				angle = 90,
			},
		},
		groupbar = {
			col = {
				active = {
					colors = { M.lavender, M.green },
					angle = 90,
				},
				inactive = M.surface1,
			},
		},
	},
})
