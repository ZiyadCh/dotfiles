# -----------------------------
# Powerlevel10k instant prompt
# -----------------------------
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# load plugin explicitly (required)
source ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.oh-my-zsh/custom/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
# -----------------------------
# PATH (optional)
# -----------------------------
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# -----------------------------
# FZF
# -----------------------------
source <(fzf --zsh)

# Ctrl+R fuzzy history (REPLACES broken substring plugin)
bindkey '^R' fzf-history-widget

# -----------------------------
# History
# -----------------------------
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

# -----------------------------
# Aliases (lsd)
# -----------------------------
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'
alias yt='yt-dlp'
alias lg='ls | grep'
alias n='nvim'
alias e='exit'
alias oc='opencode'

# -----------------------------
# zoxide (smart cd)
# -----------------------------
eval "$(zoxide init zsh)"
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}
# -----------------------------
# Powerlevel10k
# -----------------------------
# source ~/powerlevel10k/powerlevel10k.zsh-theme
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
# export PATH="$HOME/.local/bin:$PATH"
#
# #THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
# export SDKMAN_DIR="$HOME/.sdkman"
# [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

eval "$(starship init zsh)"

# Created by `pipx` on 2026-07-20 22:19:56
export PATH="$PATH:/home/kaiser/.local/bin"

export EDITOR="nvim"
export VISUAL="nvim"

# opencode
export PATH=/home/kaiser/.opencode/bin:$PATH
