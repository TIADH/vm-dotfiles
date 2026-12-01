# Add deno completions to search path
if [[ ":$FPATH:" != *":$HOME/.zsh/completions:"* ]]; then export FPATH="$HOME/.zsh/completions:$FPATH"; fi
fpath=(${XDG_DATA_HOME:-$HOME/.local/share}/mise-completions/zsh $HOME/.zfunc $fpath)

export ZSH="$HOME/.oh-my-zsh"
export EDITOR=nvim
export PATH="/home/ubuntu/.local/bin:$PATH"

ZSH_THEME="robbyrussell"

plugins=(
    git
    zsh-vi-mode
)

source $ZSH/oh-my-zsh.sh

# Aliases
alias la='ls -A'
alias n='nvim'
alias g='git'
alias cm='sigil commit -c'
alias j='just'

eval "$(/home/ubuntu/.local/bin/mise activate zsh)" # added by https://mise.run/zsh
