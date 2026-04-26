#!/usr/bin/env bash
# Creates symlinks from ~ to each file in ~/github/dotfiles

DOTFILES="$HOME/github/dotfiles"

# map: dotfiles filename -> home symlink name
declare -A files=(
  [zshrc]=.zshrc
)

for src in "${!files[@]}"; do
  dest="$HOME/${files[$src]}"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "Backing up existing $dest -> ${dest}.bak"
    mv "$dest" "${dest}.bak"
  fi
  ln -sf "$DOTFILES/$src" "$dest"
  echo "Linked $dest -> $DOTFILES/$src"
done

echo ""
echo "Done. Run: source ~/.zshrc"
