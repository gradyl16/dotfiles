#!/bin/sh
# i3lock-color lock screen for beijing, modelled on shibuya's hyprlock.conf:
# blurred, darkened wallpaper; big clock with a mauve colon; date; greeting; green ring.
# Run by xss-lock (suspend / loginctl lock-session) and $mod+Escape.
wp=$HOME/Pictures/wallpapers/catppuccin/dominik-mayer-7.jpg
cache=${XDG_CACHE_HOME:-$HOME/.cache}/i3lock
res=$(xrandr --current | awk '/\*/ {print $1; exit}')
img=$cache/lock-$res.png

# hyprlock: blur_passes 3, blur_size 7, brightness 0.55. Rendered once per resolution.
if [ ! -s "$img" ] || [ "$wp" -nt "$img" ]; then
  mkdir -p "$cache"
  magick "$wp" -resize "$res^" -gravity center -extent "$res" \
    -blur 0x14 -modulate 55 "$img"
fi

h=$(date +%H); h=${h#0}; h=${h:-0}
if   [ "$h" -lt 5 ];  then greet="Still up"
elif [ "$h" -lt 12 ]; then greet="Good morning"
elif [ "$h" -lt 18 ]; then greet="Good afternoon"
else greet="Good evening"; fi

# Catppuccin Frappé
text=c6d0f5ff; sub=b5bfe2ff; ov1=838ba7ff; green=a6d189ff; mauve=ca9ee6ff
red=e78284ff; peach=ef9f76ff; glass=30344699; none=00000000

exec i3lock --nofork \
  --image="$img" --fill \
  --clock --force-clock \
  --time-str="%H:%M" --time-font="Proxima Nova" --time-size=104 --time-color=$text \
  --time-pos="ix:iy-150" \
  --date-str="%A · %d %B" --date-font="FiraCode Nerd Font Mono" --date-size=14 --date-color=$ov1 \
  --date-pos="tx:ty+40" \
  --greeter-text="$greet, $USER" --greeter-font="Proxima Nova" --greeter-size=20 \
  --greeter-color=$sub --greeter-pos="tx:ty-140" \
  --radius=56 --ring-width=5 --ind-pos="x+w/2:y+h/2+120" \
  --inside-color=$glass --ring-color=$mauve --line-uses-inside --separator-color=$none \
  --keyhl-color=$green --bshl-color=$peach \
  --insidever-color=$glass --ringver-color=$green \
  --insidewrong-color=$glass --ringwrong-color=$red \
  --verif-text="" --wrong-text="" --noinput-text="" --lock-text="" --lockfailed-text="" \
  --modif-color=$ov1 --modif-size=12 \
  --pass-media-keys --pass-volume-keys
