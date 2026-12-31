#!/bin/sh
# Text snippets for hyprlock labels (Pango markup). Catppuccin Frappé.
case "$1" in
  clock)   printf '<b>%s</b><span foreground="#ca9ee6">:</span>%s' "$(date +%H)" "$(date +%M)" ;;
  hour)    date +%H ;;
  minute)  date +%M ;;
  date)    date +'%A · %d %B' | tr '[:lower:]' '[:upper:]' ;;
  greet)   h=$(date +%H); h=${h#0}
           if   [ "$h" -lt 5 ];  then g="Still up"
           elif [ "$h" -lt 12 ]; then g="Good morning"
           elif [ "$h" -lt 18 ]; then g="Good afternoon"
           else g="Good evening"; fi
           printf '%s, <span foreground="#a6d189">%s</span>' "$g" "$USER" ;;
  prompt)  printf '<span foreground="#a6d189">%s@%s</span> <span foreground="#737994">~</span> <span foreground="#ca9ee6">❯</span> <span foreground="#a5adce">locked</span>' "$USER" "$(cat /etc/hostname)" ;;
  sys)     up=$(uptime -p | sed 's/^up //; s/ hours\?/h/; s/ minutes\?/m/; s/ days\?/d/; s/,//g')
           printf '<span foreground="#737994">kernel</span>  %s\n<span foreground="#737994">uptime</span>  %s\n<span foreground="#737994">theme </span>  catppuccin frappé' "$(uname -r | cut -d- -f1)" "$up" ;;
esac
