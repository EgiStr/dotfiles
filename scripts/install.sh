#!/bin/bash

echo "Updating package list..."
sudo apt update

echo "Installing packages..."
sudo apt install -y git zsh tmux neovim alacritty neofetch btop picom curl

# Install Starship
if ! command -v starship &> /dev/null; then
    echo "Installing Starship..."
    curl -sS https://starship.rs/install.sh | sh -s -- -y
fi

echo "Installation complete. Please run ./scripts/bootstrap.sh to link dotfiles."
