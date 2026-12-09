#!/bin/bash
set -euxo pipefail

ZSH="$(dirname "$(realpath "$0")")"
pushd "$ZSH" >/dev/null

# Make sure SSH uses TOFU (so that git clone is non-interactive)
if [ ! -f ~/.ssh/config ]; then
    mkdir -p ~/.ssh
    cat <<EOF > ~/.ssh/config
# TOFU
Host *
    StrictHostKeyChecking accept-new
EOF
fi


# Needed for Neovim, etc.
$ZSH/install-tools.sh

# RC files
cd "$HOME"
ln -sf "$ZSH/zshenv" .zshenv
ln -sf "$ZSH/zshenv" .zprofile
ln -sf "$ZSH/zshenv" .profile
ln -sf "$ZSH/zshrc" .zshrc

popd >/dev/null

# XDG config directories
# Merge with an existing ~/.config if created by other tooling
if ! [ -d ~/.config/.git ]; then
    trap 'rm -rf ~/.config/.git' ERR
    mkdir -p ~/.config
    git -C ~/.config init
    git -C ~/.config remote add origin git@github.com:rdnetto/xdg-config.git
    git -C ~/.config fetch origin
    git -C ~/.config checkout -f -t origin/master
    git -C ~/.config submodule update --init --recursive
    trap - ERR
fi

[ -f ~/.config/nvim/profile ] || (cd ~/.config/nvim && ./install.sh "${VIM_PROFILE:-light}")
