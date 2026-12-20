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
# Aliases 
# -----------------------------
alias ls='lsd'
alias l='lsd -l'
alias la='lsd -a'
alias lla='lsd -la'
alias lt='lsd --tree'
alias yt='youtube-tui'
alias lg='lsd | grep'
alias n='nvim'
alias e='exit'
alias oc='opencode'
alias lz='lazygit'
alias ins='sudo pacman -S'
alias x='chmod +x '
alias repo='gh repo view --web'
alias srun='./mvnw spring-boot:run'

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
# Arrow key history search
# -----------------------------
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[OA' history-search-backward
bindkey '^[OB' history-search-forward
#starship prompt decoration
eval "$(starship init zsh)"


export EDITOR="nvim"
export VISUAL="nvim"

# opencode
export PATH=/home/kaiser/.opencode/bin:$PATH
# file colors
export LS_COLORS='di=1;36:ln=1;35:so=1;31:pi=33:ex=1;32:bd=1;33:cd=1;33:su=1;41:sg=1;43:tw=1;42:ow=1;42:*.py=1;36:*.js=1;33:*.ts=1;34:*.jsx=1;33:*.tsx=1;34:*.html=1;31:*.css=1;35:*.json=1;33:*.md=1;37:*.txt=1;37:*.c=1;32:*.cpp=1;32:*.h=1;32:*.rs=1;31:*.go=1;36:*.rb=1;31:*.java=38;5;208:*.class=38;5;223:*.kt=38;5;208:*.scala=38;5;208:*.sh=1;32:*.zsh=1;32:*.bash=1;32:*.vim=1;32:*.conf=1;33:*.yml=1;31:*.yaml=1;31:*.toml=1;33:*.xml=1;31:*.csv=1;33:*.log=1;37:*.zip=1;31:*.tar=1;31:*.gz=1;31:*.png=1;34:*.jpg=1;34:*.jpeg=1;34:*.gif=1;34:*.bmp=1;34:*.svg=1;34:*.webp=1;34:*.ico=1;34:*.tiff=1;34:*.mp3=1;35:*.mp4=1;35:*.pdf=1;31:*.doc=1;34:*.docx=1;34'

#export path
export PATH="$PATH:/home/kaiser/.local/bin"

# clear && kitten icat -n --place 33x30@0x0 --scale-up --align left "/home/kaiser/.config/fastfetch/spamton.gif" | fastfetch --logo-width 30 --raw -
export PATH="$HOME/.cargo/bin:$PATH"

nls() {
  nu -c "ls $*"
}
export PATH="$HOME/.cargo/bin:$PATH"
