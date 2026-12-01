#!/usr/bin/env bash
set -euo pipefail

install_zsh() {
    echo "Installing zsh"

    sudo apt update
    sudo apt install -y zsh
}

set_default_shell() {
    echo "Setting zsh as the default shell"
    if [ "$SHELL" != "$(command -v zsh)" ]; then
        chsh -s "$(command -v zsh)"
        echo "Default shell changed. Log out and back in for it to take effect."
    else
        echo "zsh is already the default shell"
    fi
}

install_omz() {
    echo "Installing ohmyzsh"

    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
}

install_zsh_vi_mode() {
    echo "Installing zsh-vi-mode as an omz plugin"

    local zsh_custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
    git clone https://github.com/jeffreytse/zsh-vi-mode \
      "$zsh_custom/plugins/zsh-vi-mode"
}

copy_config() {
    echo "Copying config files"

    local script_dir
    script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    cp "$script_dir/.zshrc" "$HOME/.zshrc"

    mkdir -p "$HOME/.config"
    cp -r "$script_dir/.config/." "$HOME/.config/"
}

install_mise() {
    echo "Installing mise"

    curl -fsSL https://mise.run/zsh | sh
    zsh -ic "mise install"
}

install_docker() {
    echo "Installing Docker Engine"

    sudo apt update
    sudo apt install -y ca-certificates curl

    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
    sudo chmod a+r /etc/apt/keyrings/docker.asc

    echo "Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc" | sudo tee /etc/apt/sources.list.d/docker.sources >/dev/null

    sudo apt update
    sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

    sudo groupadd -f docker
    sudo usermod -aG docker "$USER"
    echo "Docker installed. Log out and back in for the docker group to take effect."
}

install_lazyvim() {
    echo "Installing LazyVim"

    git clone https://github.com/LazyVim/starter ~/.config/nvim
    rm -rf ~/.config/nvim/.git
}

main() {
    install_zsh
    set_default_shell
    copy_config
    install_mise
    install_omz
    install_zsh_vi_mode
    install_docker
}

main "$@"
