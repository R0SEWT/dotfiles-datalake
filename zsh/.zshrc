export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="fino"

plugins=(git docker docker-compose sudo history)

source $ZSH/oh-my-zsh.sh

# To use oh-my-posh instead of the oh-my-zsh theme, uncomment below and set ZSH_THEME=""
# eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/theme.omp.json)"

for f in ~/.zsh/{path,docker,aliases,functions}.zsh; do
    [ -f "$f" ] && source "$f"
done
