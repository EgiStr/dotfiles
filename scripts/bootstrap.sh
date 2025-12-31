#!/bin/bash

DOTFILES_DIR="$HOME/dotfiles"

# Function to create symlinks
create_symlink() {
    source_file="$1"
    target_file="$2"

    # Check if target exists
    if [ -e "$target_file" ] || [ -L "$target_file" ]; then
        echo "Backing up existing $target_file to $target_file.bak"
        mv "$target_file" "${target_file}.bak"
    fi

    ln -s "$source_file" "$target_file"
    echo "Created symlink: $target_file -> $source_file"
}

# Ensure .config exists
mkdir -p "$HOME/.config"

# Shells and Git
create_symlink "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
create_symlink "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
create_symlink "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
create_symlink "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"

# Config directories
create_symlink "$DOTFILES_DIR/.config/alacritty" "$HOME/.config/alacritty"
create_symlink "$DOTFILES_DIR/.config/neofetch" "$HOME/.config/neofetch"
create_symlink "$DOTFILES_DIR/.config/btop" "$HOME/.config/btop"
create_symlink "$DOTFILES_DIR/.config/picom" "$HOME/.config/picom"
create_symlink "$DOTFILES_DIR/.config/nvim" "$HOME/.config/nvim"

# Single config files in .config
create_symlink "$DOTFILES_DIR/.config/starship.toml" "$HOME/.config/starship.toml"

echo "Dotfiles setup complete! Please restart your shell."
