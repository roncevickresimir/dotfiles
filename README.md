# dotfiles

Personal configuration files for an [Omarchy](https://omarchy.org/) setup, managed with [omadot](https://github.com/tomhayes/omadot) (GNU Stow wrapper).

## What's included

| Package | Config |
|---------|--------|
| `hypr` | Hyprland — keybindings, monitors, input, look & feel |
| `omarchy` | Custom themes, backgrounds, branding, hooks |
| `ghostty` | Terminal (font, keybinds, epoll fix) |
| `alacritty` | Alternative terminal |
| `nvim` | LazyVim config |
| `tmux` | Tmux (Ctrl+Space prefix, vi-mode) |
| `waybar` | Status bar |
| `walker` | App launcher |
| `mako` | Notifications |
| `git` | Git aliases and settings |
| `fastfetch` | System info display |
| `btop` | Process monitor |
| `lazygit` | Git TUI |
| `starship.toml` | Shell prompt |
| `bashrc` | Shell aliases, VPN functions, PATH |
| `bash_profile` | Shell profile |
| `local-bin` | Custom scripts (TV toggle, mirror, OBS mic) |

The `omarchy/themes/beachvan` theme is a git submodule from [haripako/omarchy-beachvan-theme](https://github.com/haripako/omarchy-beachvan-theme).

## Install on a new machine

**Prerequisites:** Install [Omarchy](https://omarchy.org/) first, then [omadot](https://github.com/tomhayes/omadot).

```bash
# Clone with submodules
git clone --recurse-submodules https://github.com/roncevickresimir/dotfiles.git ~/.dotfiles

# Stow all packages
cd ~/.dotfiles
omadot put --all
stow --target=$HOME local-bin

# Make scripts executable
chmod +x ~/.local/bin/omarchy-toggle-tv ~/.local/bin/omarchy-mirror-tv ~/.local/bin/obs-virtual-mic.sh

# Apply theme
omarchy theme set beachvan
```

## Adding a new config

```bash
omadot get <package-name>
omadot put <package-name>
cd ~/.dotfiles && git add <package-name> && git commit -m "Add <package-name> config"
```
