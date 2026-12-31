-- ====================
-- === WINDOW RULES ===
-- ====================

hl.window_rule({
	name = "term-layout",
	match = {
		class = "kitty",
	},
	workspace = "2",
})

hl.window_rule({
	name = "brave-layout",
	match = {
		class = "brave-browser",
	},
	workspace = "3",
	no_initial_focus = true,
})

hl.window_rule({
	name = "signal-layout",
	match = {
		class = "signal",
	},
	workspace = "1",
	group = "set",
	no_initial_focus = false,
})

hl.window_rule({
	name = "slack-layout",
	match = {
		class = "slack",
	},
	workspace = "1",
	group = "invade",
	no_initial_focus = true,
})

hl.window_rule({
	name = "spotify-layout",
	match = {
		class = "spotify",
	},
	workspace = "1",
	group = "barred",
	no_initial_focus = true,
})

hl.window_rule({
	name = "zoom-children-float",
	match = {
		class = "^Zoom$",
	},
	float = true,
})
