# === STARTUP ===
# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# === SHELL OPTS ===
# See bash(1) for more options
HISTCONTROL=ignoreboth  # ignore redundant history entries
HISTSIZE=1000
HISTFILESIZE=2000

# Append to the history file, don't overwrite it
shopt -s histappend

# Check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
shopt -s globstar
# ===============

# === SHELL DECORATION ===
# Set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# Make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

command -v vivid >/dev/null && export LS_COLORS="$(vivid generate catppuccin-frappe)"
command -v starship >/dev/null && eval "$(starship init bash)"
# ========================

# === Cmd line QoL ===
# Alias definitions
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Path modifications
if [ -f ~/.bash_paths ]; then
    . ~/.bash_paths
fi

# Better dir navigation
eval "$(zoxide init bash)"

# Enable programmable completion features (you don't need to
# enable this, if it's already enabled in /etc/bash.bashrc and
# /etc/profile sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi
# ========================

# Neovim (editor) env vars
export EDITOR="nvim"
export NVIMRC="$HOME/.config/$EDITOR/init.lua"

# Nvm (Node.js) package management
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
# ====================

# === Crypto stuff ===
# Start gpg-agent if not already running
if ! pgrep -x -u "${USER}" gpg-agent &> /dev/null; then
   gpg-connect-agent /bye &> /dev/null
fi

# Set SSH to use gpg-agent (see 'man gpg-agent', section EXAMPLES)
unset SSH_AGENT_PID
if [ "${gnupg_SSH_AUTH_SOCK_by:-0}" -ne $$ ]; then
  # export SSH_AUTH_SOCK="/run/user/$UID/gnupg/S.gpg-agent.ssh"
  export SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket)"
fi

# Set GPG TTY as stated in 'man gpg-agent'
export GPG_TTY=$(tty)

# Refresh gpg-agent tty in case user switches into an X session
gpg-connect-agent updatestartuptty /bye > /dev/null
# =================

if [[ -n "$ZELLIJ" ]]; then
    PROMPT_COMMAND+=('printf "\033]0;%s\007" bash')
fi

# Terminal multiplexing
# Not over SSH: you are usually already inside zellij on the machine you came from.
# For zellij on a remote host anyway: ssh -t host zellij attach --create Environment
if [[ -z "$ZELLIJ" && -z "$SSH_CONNECTION" ]] && command -v zellij >/dev/null; then
    sessions=$(zellij list-sessions --no-formatting 2>/dev/null)
    if grep '^Environment \[' <<< "$sessions" | grep -qv '(EXITED'; then
        zellij attach "$(zellij list-sessions --short | head -n 1)"
    else
        zellij delete-session Environment &>/dev/null
        zellij attach --create Environment options --default-layout environment
    fi
fi

# Display cool art
command -v fastfetch >/dev/null && fastfetch

# Problems found by the daily health check (~/infra/maintenance), until they're fixed
if [[ -s /var/lib/health/problems ]]; then
  mapfile -t _hp < <(grep -v '^failed services:' /var/lib/health/problems)
  _hf=$(systemctl --failed --no-legend --plain | awk '{print $1}' | paste -sd' ')
  [[ -n $_hf ]] && _hp=("failed services: $_hf (systemctl status NAME)" "${_hp[@]}")
  if ((${#_hp[@]})); then
    printf '\033[1;31mhealth:\033[0m %s\n' "${_hp[0]}"
    ((${#_hp[@]} > 1)) && printf '        and %d more (sudo health)\n' $((${#_hp[@]} - 1))
  fi
  unset _hp _hf
fi
