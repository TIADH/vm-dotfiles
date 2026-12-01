# VM Dotfiles

Dotfiles for a fresh Ubuntu VM.

## Description

This repository contains the configuration and setup script for a fresh Ubuntu VM.

- **zsh** as the default shell, with [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh), the `robbyrussell` theme, the `git` plugin, and [zsh-vi-mode](https://github.com/jeffreytse/zsh-vi-mode)
- **mise** for managing development tools (Node, Go, Rust, Neovim, uv, and more), defined in `.config/mise/config.toml`
- **Docker Engine** with the current user added to the `docker` group
- **LazyVim** as the Neovim configuration
- `.zshrc` with useful aliases (`la`, `n`, `g`, `j`)

## Install

```sh
git clone https://github.com/TIADH/vm-dotfiles
cd vm-dotfiles
chmod +x install.sh
./install.sh
```

Then restart the VM.
