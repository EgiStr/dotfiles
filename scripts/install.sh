#!/bin/bash

# This script installs necessary packages and dependencies for the dotfiles configuration.

# Update package list
echo "Updating package list..."
sudo apt update

# Install essential packages
echo "Installing essential packages..."
sudo apt install -y git zsh tmux neovim alacritty

# Install additional packages as needed
# Add any other packages that are required for your setup
# For example:
# sudo apt install -y package_name

# Optional: Install a font for Alacritty
# Uncomment and modify the following line if you want to install a specific font
# sudo apt install -y fonts-font-awesome

echo "Installation complete. Please run the bootstrap script to set up your dotfiles."