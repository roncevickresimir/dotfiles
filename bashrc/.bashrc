# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source ~/.local/share/omarchy/default/bash/rc

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

alias 'log'='git log --oneline -n 10'

vpn:on() { sudo wg-quick up proton && echo "VPN connected" && curl -s https://ipinfo.io/ip; }
vpn:off() { sudo wg-quick down proton && echo "VPN disconnected"; }
vpn:status() {
  if sudo wg show proton &>/dev/null; then
    echo "VPN: connected"
    curl -s https://ipinfo.io/ip
  else
    echo "VPN: disconnected"
  fi
}

set -h
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
set +h
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Added by flyctl installer
export FLYCTL_INSTALL="/home/kronc/.fly"
export PATH="$FLYCTL_INSTALL/bin:$PATH"
