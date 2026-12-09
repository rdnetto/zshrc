#!/bin/bash
set -exuo pipefail

if grep -q Ubuntu /etc/os-release ; then
    sudo apt install -y -o Dpkg::Options::="--force-overwrite" \
        fasd powerline zsh kitty-terminfo neovim ripgrep tig fzf bat atop

    # Starship
    which starship || (curl -fsSL https://starship.rs/install.sh | sh -s -- -b ~/.local/bin -y)

    # Herdr
    which hc || (curl -fsSL https://releases.herdr.dev/core/install.sh | sh)
fi

