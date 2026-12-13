
#   ________      _______. __    __  .______        ______
#  |       /     /       ||  |  |  | |   _  \      /      |
#  `---/  /     |   (----`|  |__|  | |  |_)  |    |  ,----'
#     /  /       \   \    |   __   | |      /     |  |
# __ /  /----.----)   |   |  |  |  | |  |\  \----.|  `----.
#(__)________|_______/    |__|  |__| | _| `._____| \______|
#

# Path to your oh-my-zsh installation.
ZSH="$HOME/.oh-my-zsh"

if [ ! -d "$ZSH" ]; then
    git clone https://github.com/ohmyzsh/ohmyzsh.git $ZSH
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git $ZSH/custom/themes/powerlevel10k
    git clone https://github.com/zsh-users/zsh-autosuggestions $ZSH/custom/plugins/zsh-autosuggestions
    git clone https://github.com/zdharma-continuum/fast-syntax-highlighting.git $ZSH/custom/plugins/fast-syntax-highlighting
    git clone https://github.com/zsh-users/zsh-completions $ZSH/custom/plugins/zsh-completions
    git clone https://github.com/chisui/zsh-nix-shell.git $ZSH/custom/plugins/nix-shell
    git clone https://github.com/spwhitt/nix-zsh-completions.git $ZSH/custom/plugins/nix-zsh-completions
fi

plugins=(nix-shell nix-zsh-completions zsh-autosuggestions fast-syntax-highlighting zsh-completions colored-man-pages extract)

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
ZSH_THEME="powerlevel10k/powerlevel10k"
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

HYPHEN_INSENSITIVE="true"
UPDATE_ZSH_DAYS=5
ENABLE_CORRECTION="false"
COMPLETION_WAITING_DOTS="true"

ZSH_CACHE_DIR=$HOME/.cache/oh-my-zsh
if [ ! -d $ZSH_CACHE_DIR ]; then
  mkdir -p $ZSH_CACHE_DIR
fi

ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

source $ZSH/oh-my-zsh.sh

# Extended globbing
setopt extendedglob
setopt nocaseglob
setopt rcexpandparam
setopt nocheckjobs
setopt numericglobsort
setopt nobeep
setopt appendhistory
setopt histignorealldups
setopt autocd
setopt HIST_IGNORE_SPACE

# Aliases
alias ohmyzsh='nvim ~/.oh-my-zsh'
alias cp='cp -R'
alias rm='rm -Ivr'
alias :q='exit'
alias vim='nvim'
alias .='cd ../'
alias ..='cd ../../'

# Funções
c() {
    if [ $# -eq 0 ] ; then
        clear
    elif [ -d "$1" ] ; then
        cd "$1"
    elif [ -f "$1" ] ; then
        cat "$1"
    fi
}

ram() {
  local sum items app="$1"
  if [ -z "$app" ]; then
    echo "First argument - pattern to grep from processes"
  else
    sum=0
    for i in `ps aux | grep -i "$app" | grep -v "grep" | awk '{print $6}'`; do
      sum=$(($i + $sum))
    done
    sum=$(echo "scale=2; $sum / 1024.0" | bc)
    if [[ $sum != "0" ]]; then
      echo "${fg[blue]}${app}${reset_color} uses ${fg[green]}${sum}${reset_color} MBs of RAM."
    else
      echo "There are no processes with pattern '${fg[blue]}${app}${reset_color}' are running."
    fi
  fi
}

clima() {
    local cache="$HOME/.cache/clima"
    local tmp="/tmp/clima"
    if curl -s 'pt.wttr.in' > $tmp; then
        mv $tmp $cache
        cat $cache
    elif [ -e $cache ]; then
        echo "Without internet connection, using local cache."
        cat $cache
    else
        echo "You need internet connection!"
    fi
}
export PATH="$HOME/.local/bin:$PATH"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/seraphybr/.lmstudio/bin"
# End of LM Studio CLI section
