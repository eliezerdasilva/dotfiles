# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="agnoster"

plugins=( 
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh


# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-macos
#pokemon-colorscripts --no-title -s -r #without fastfetch
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# fastfetch. Will be disabled if above colorscript was chosen to install
fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# Set-up icons for files/directories in terminal using lsd
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'


# ==========================================
# CORREÇÃO: Texto preto no fundo preto
# ==========================================
# Força o Zsh a usar cores visíveis (resolve o problema do texto preto)
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=yellow,bold'
ZSH_HIGHLIGHT_STYLES[command]='fg=green'
ZSH_HIGHLIGHT_STYLES[path]='fg=blue'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'
# ... (várias linhas de configuração)

# Esta linha carrega o Oh My Zsh e os plugins
source $ZSH/oh-my-zsh.sh

# ==========================================
# CORREÇÃO DE CORES DO ZSH-SYNTAX-HIGHLIGHTING
# ==========================================
# Inicializa o array de estilos (necessário para a correção)
typeset -A ZSH_HIGHLIGHT_STYLES

# Corrige parâmetros incompletos (como $P antes de terminar $PWD)
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=red,bold'   # $ dentro de aspas duplas
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]='fg=red,bold'     # $ dentro de aspas com escape
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=red,bold'          # $ com aspas $'...'

# (opcional) Outros estilos úteis para melhor visibilidade
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'                  # comandos desconhecidos
ZSH_HIGHLIGHT_STYLES[command]='fg=green'                           # comandos conhecidos
ZSH_HIGHLIGHT_STYLES[path]='fg=blue'                               # caminhos de arquivo
export PATH="$HOME/bin:$PATH"

. "$HOME/.local/bin/env"
alias config='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
