-- =============================
-- === Environment Variables ===
-- =============================
--
-- # See https://wiki.hypr.land/Configuring/Environment-variables/

-- For debugging only
-- hl.env("HYPRLAND_TRACE", "1")

-- Themes
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
-- Catppuccin Frappé Green (official catppuccin/cursors, AUR package catppuccin-cursors-frappe)
hl.env("XCURSOR_THEME", "catppuccin-frappe-green-cursors")
hl.env("HYPRCURSOR_THEME", "catppuccin-frappe-green-cursors")

hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM","wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME","qt5ct")

-- Desktop compatibility
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

hl.env("XDG_CURRENT_DESKTOP","Hyprland")
hl.env("XDG_SESSION_DESKTOP","Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")

-- Session isn't started from a login shell, so GUI apps (GitKraken, IDEs, fuzzel launches)
-- never see .bashrc's SSH_AUTH_SOCK. Point them at gpg-agent's SSH socket so they can
-- push and SSH-sign commits.
hl.env("SSH_AUTH_SOCK", "/run/user/1000/gnupg/S.gpg-agent.ssh")
