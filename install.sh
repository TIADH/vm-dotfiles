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

    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
}

install_zsh_vi_mode() {
    echo "Installing zsh-vi-mode as an omz plugin"

    git clone https://github.com/jeffreytse/zsh-vi-mode \
      "$ZSH_CUSTOM/plugins/zsh-vi-mode"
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

    curl -fsSL https://mise.run | sh
    zsh -c "mise install"
    zsh -c "misecompsync --new-only --shell zsh"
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

main() {
    install_zsh
    set_default_shell
    install_omz
    install_zsh_vi_mode
    copy_config
    install_mise
    install_docker
}

main "$@"
