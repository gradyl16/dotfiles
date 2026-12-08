-- ================
-- === MONITORS ===
-- ================
--
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

-- Logical QHD
--
hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@144",
	position = "0x0",
	scale = 0.75   -- 1920/0.75 = 2560, 1080/0.75 = 1440
})
hl.monitor({
	output = "DP-2",
	mode = "3840x2160@165",
	position = "2560x0",
	scale = 1.5    -- 3840/1.5 = 2560, 2160/1.5 = 1440
})
hl.monitor({
	output = "DP-1",
	mode = "2560x1440@144",
	position = "auto",
	scale = 1
})

-- Logical UHD
--
-- hl.monitor({
--     output = "HDMI-A-1",
--     mode = "1920x1080@144",
--     position = "0x0",
--     scale = 0.5
-- })
--
-- hl.monitor({
--     output = "DP-2",
--     mode = "3840x2160@165",
--     position = "3840x0",
--     scale = 1.0
-- })
--
-- hl.monitor({
--     output = "DP-1",
--     mode = "2560x1440@144",
--     position = "7680x0",
--     scale = 0.666667
-- })
