#!/bin/bash

# コマンド失敗時にスクリプトを終了させる
set -e

# dotfilesの絶対パス
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# 必要なパッケージをインストール
sudo apt update
xargs -a "$DOTFILES/packages.txt" sudo apt install -y

# シンボリックリンクを作成
make_link() {
    local src="$1"
    local dest="$2"

    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        mv "$dest" "$dest.backup"
    fi

    ln -sfn "$src" "$dest"

    echo "Linked: "$dest""
}
make_link "$DOTFILES/.tmux.conf" "$HOME/.tmux.conf"
make_link "$DOTFILES/.bashrc" "$HOME/.bashrc"
mkdir -p "$HOME/.config"
make_link "$DOTFILES/nvim" "$HOME/.config/nvim"
