# Dotfiles Documentation

This repository contains my personal dotfiles and configuration scripts for various applications and tools on Linux. The goal is to provide an easy way to reproduce my development environment on any Linux machine.

## Contents

- **.config/**: Contains configuration files for various applications.
  - **nvim/**: Configuration for Neovim.
    - `init.lua`: Neovim configuration written in Lua.
  - **alacritty/**: Configuration for Alacritty terminal emulator.
    - `alacritty.yml`: Alacritty configuration file.
  - **git/**: Git configuration settings.
    - `config`: Git configuration file with user information and aliases.

- **scripts/**: Contains scripts for setting up the environment.
  - `bootstrap.sh`: Script to automate the setup process for the dotfiles.
  - `install.sh`: Script to install necessary packages and dependencies.

- **.bashrc**: Configuration file for the Bash shell, including environment variables, aliases, and functions.

- **.zshrc**: Configuration file for the Zsh shell, tailored for Zsh users.

- **.tmux.conf**: Configuration file for Tmux, setting up key bindings and other settings.

## Installation Instructions

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/yourusername/dotfiles.git
   cd dotfiles
   ```

2. **Run the Installation Script**:
   Execute the `install.sh` script to install necessary packages and dependencies.
   ```bash
   ./scripts/install.sh
   ```

3. **Run the Bootstrap Script**:
   This script will create symlinks or copy configuration files to their appropriate locations.
   ```bash
   ./scripts/bootstrap.sh
   ```

4. **Reload Your Shell**:
   After setting up, reload your shell configuration:
   ```bash
   source ~/.bashrc  # For Bash users
   source ~/.zshrc   # For Zsh users
   ```

## Usage

- Customize the configuration files as needed.
- Use the provided scripts to easily set up your environment on a new machine.
- Feel free to modify the dotfiles to suit your personal workflow.

## License

This project is licensed under the MIT License. See the LICENSE file for more details.