-- =================
-- === Autostart ===
-- =================

hl.on("hyprland.start", function ()
  hl.exec_cmd("systemctl --user start hyprpolkitagent")

  -- Startup apps
  hl.exec_cmd("hyprpanel & hyprpaper & awww-daemon & wayle shell & brave & kitty & slack & signal-desktop & hypridle")

  -- Clipboard
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
