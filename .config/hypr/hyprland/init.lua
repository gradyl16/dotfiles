-- =================
-- === Autostart ===
-- =================

hl.on("hyprland.start", function ()
  hl.exec_cmd("systemctl --user start hyprpolkitagent")

  -- GTK theme for portal file pickers (xdg-desktop-portal-gtk reads GSettings/dconf, not
  -- settings.ini). Keep in sync with gtk-3.0/gtk-4.0 settings.ini. dconf isn't stowed.
  hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'catppuccin-frappe-green-standard+default'"
    .. " && gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'"
    .. " && gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'"
    .. " && gsettings set org.gnome.desktop.interface cursor-theme 'catppuccin-frappe-green-cursors'"
    .. " && gsettings set org.gnome.desktop.interface cursor-size 24"
    .. " && gsettings set org.gnome.desktop.interface font-name 'Proxima Nova 11'")

  -- Startup apps
  hl.exec_cmd("awww-daemon & wayle shell & brave & kitty & slack & signal-desktop & hypridle")

  -- Clipboard
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
