# ls aliases (colorls)
if [ -x /usr/bin/dircolors ]; then
  alias dir='dir --color=auto'
  alias vdir='vdir --color=auto'

  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
fi

alias ls='lsd'
alias ll='lsd -lA'
alias la='lsd -A'
alias l='lsd -l'

# Dir changing shortcuts
alias ..='cd ..'
alias ...='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'

# Pkg mgmt
alias up='paru -Syu'
alias in='paru -S'
alias un='paru -R'

# Android
alias adbls='adb shell ps -A | grep -E "facebook|instagram|musically|snapchat|messenger|spotify|pubg"'
adbkill() {
  adb shell "ps -A | grep $1 | awk '{print \$2}' | while read pid; do su -c "kill -9 \$pid"; done"
}

# Misc
alias s='kitten ssh'
alias sb='ssh -i ~/.ssh/shibuya dylen@beijing'
alias st='ssh -i ~/.ssh/shibuya dylen@tokyo'
alias sy='ssh -i ~/.ssh/shibuya root@yokohama'
alias g='git'

if [ "$HOSTNAME" = beijing ] && [ -x ~/infra/selfhost/dc ]; then
  alias dc='sudo ~/infra/selfhost/dc'
fi
alias pipsh='pipenv shell --fancy'

tomovies() { rsync -rlth --chmod=g+w --info=progress2 --partial "$@" beijing:/mnt/multi/media/movies/; }
totv() { rsync -rlth --chmod=g+w --info=progress2 --partial "$@" beijing:/mnt/multi/media/tv/; }

zds() {
  zellij list-sessions --short | while IFS= read -r session; do
    if [[ $session =~ .*-.* ]]; then
      zellij delete-session --force $session
    fi
  done
}
