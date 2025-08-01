#!/usr/bin/env bash

set -e

cd "$(dirname "${BASH_SOURCE[0]}")"

echo "Pulling latest dotfiles from origin/main..."
git pull origin main

function doInstall() {
  echo "Copying files to \$HOME..."

  rsync --exclude ".git/" \
        --exclude ".DS_Store" \
        --exclude "install.sh" \
        --exclude "README.md" \
        --exclude "LICENSE" \
        -avh --no-perms . ~;

  echo "Sourcing ~/.bashrc..."
  if [ -f ~/.bashrc ]; then
    source ~/.bashrc
  elif [ -f ~/.zshrc ]; then
    source ~/.zshrc
  fi
}

# Handle --force or user confirmation
if [[ "$1" == "--force" || "$1" == "-f" ]]; then
  doInstall
else
  read -p "WARNING: This will copy dotfiles into your home directory and may overwrite existing files. Continue? (y/n) " -n 1
  echo ""
  if [[ $REPLY =~ ^[Yy]$ ]]; then
    doInstall
  else
    echo "Install canceled."
  fi
fi

unset doInstall
