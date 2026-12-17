#!/bin/sh
# Launch kitty with a font size suited to the focused monitor.
# DP-2 is a 4K panel at scale 1.5 (to match the others' 2560x1440 layout), so the
# default 11pt looks oversized there; 9pt is one Ctrl+Shift+Minus step down.
# Windows keep their size if moved to another monitor (Ctrl+Shift+Backspace resets).
mon=$(hyprctl activeworkspace -j 2>/dev/null | sed -n 's/.*"monitor": *"\([^"]*\)".*/\1/p')
case "$mon" in
  DP-2) exec kitty -o font_size=9 "$@" ;;
  *)    exec kitty "$@" ;;
esac
