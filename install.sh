#!/usr/bin/env bash
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

brew bundle --file="$DOTFILES/Brewfile"

source "$DOTFILES/macos/defaults.sh"

chsh -s /bin/zsh

symlink() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" && ! -L "$dst" ]]; then
    echo "Backing up existing $dst"
    mv "$dst" "${dst}.bak"
  fi
  ln -sf "$src" "$dst"
}

#symlink "$DOTFILES/zsh/.zshrc"          "$HOME/.zshrc"
#symlink "$DOTFILES/zsh/.zshenv"         "$HOME/.zshenv"
#symlink "$DOTFILES/git/.gitconfig"      "$HOME/.gitconfig"
#symlink "$DOTFILES/ssh/config"          "$HOME/.ssh/config"
#symlink "$DOTFILES/nvim"                "$HOME/.config/nvim"
