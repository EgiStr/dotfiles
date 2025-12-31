#!/bin/bash

# This script automates the setup process for the dotfiles.

# Function to create symlinks
create_symlink() {
    source_file="$1"
    target_file="$2"

    if [ -e "$target_file" ]; then
        echo "Warning: $target_file already exists. Skipping."
    else
        ln -s "$source_file" "$target_file"
        echo "Created symlink: $target_file -> $source_file"
    fi
}

# Create symlinks for shell configuration files
create_symlink "$HOME/dotfiles/.bashrc" "$HOME/.bashrc"
create_symlink "$HOME/dotfiles/.zshrc" "$HOME/.zshrc"
create_symlink "$HOME/dotfiles/.tmux.conf" "$HOME/.tmux.conf"

# Create configuration directory for Neovim
mkdir -p "$HOME/.config/nvim"
create_symlink "$HOME/dotfiles/.config/nvim/init.lua" "$HOME/.config/nvim/init.lua"

# Create configuration directory for Alacritty
mkdir -p "$HOME/.config/alacritty"
create_symlink "$HOME/dotfiles/.config/alacritty/alacritty.yml" "$HOME/.config/alacritty/alacritty.yml"

# Create configuration directory for Git
mkdir -p "$HOME/.config/git"
create_symlink "$HOME/dotfiles/.config/git/config" "$HOME/.config/git/config"

echo "Dotfiles setup complete!"