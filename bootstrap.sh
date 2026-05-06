#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

if ! command -v stow &>/dev/null; then
    echo ">> Instalando GNU Stow..."
    sudo apt-get update -qq && sudo apt-get install -y stow
fi

if ! command -v dolt &>/dev/null; then
    echo ">> Instalando Dolt..."
    curl -L -o /tmp/dolt.tar.gz https://github.com/dolthub/dolt/releases/latest/download/dolt-linux-amd64.tar.gz
    tar -xzf /tmp/dolt.tar.gz -C /tmp
    cp -f /tmp/dolt-linux-amd64/bin/dolt "$HOME/.local/bin/dolt"
    chmod +x "$HOME/.local/bin/dolt"
    rm -rf /tmp/dolt.tar.gz /tmp/dolt-linux-amd64
fi

backup_dir="$HOME/.dotfiles-backup-$(date +%Y%m%d%H%M%S)"
for file in .zshrc .gitconfig .gitignore_global; do
    if [ -f "$HOME/$file" ] && [ ! -L "$HOME/$file" ]; then
        mkdir -p "$backup_dir"
        cp "$HOME/$file" "$backup_dir/$file"
        rm "$HOME/$file"
        echo ">> Backed up and removed ~/$file"
    fi
done

cd "$DOTFILES_DIR"
for pkg in zsh git; do
    if [ -d "$pkg" ]; then
        echo ">> Stowing $pkg..."
        stow --restow "$pkg"
    fi
done

for pkg in btop oh-my-posh; do
    if [ -d "$pkg" ]; then
        echo ">> Stowing $pkg (no-folding)..."
        stow --no-folding --restow "$pkg"
    fi
done

if [ ! -d "$DOTFILES_DIR/.beads" ]; then
    echo ">> Inicializando beads..."
    bd init
fi

echo ">> Listo. Reinicia tu shell o ejecuta: source ~/.zshrc"
