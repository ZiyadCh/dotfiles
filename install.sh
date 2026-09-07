#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$HOME/.config.bak.$(date +%Y%m%d%H%M%S)"

declare -a CONFIGS=(
    "hypr"
    "waybar"
    "kitty"
    "nvim"
    "rofi"
    "wlogout"
)

if [[ ! -d "$DOTFILES_DIR/hypr" ]]; then
    echo "ERROR: configs not found in $DOTFILES_DIR" >&2
    exit 1
fi

command -v rsync >/dev/null 2>&1 || { echo "ERROR: rsync is required" >&2; exit 1; }

for name in "${CONFIGS[@]}"; do
    src="$DOTFILES_DIR/$name"
    dst="$CONFIG_DIR/$name"

    if [[ -e "$dst" ]]; then
        echo "backing up $dst -> $BACKUP_DIR"
        mkdir -p "$BACKUP_DIR"
        mv "$dst" "$BACKUP_DIR/$name"
    fi

    mkdir -p "$CONFIG_DIR"
    echo "installing $name -> $dst"
    rsync -a --exclude='.git' "$src/" "$dst/"
done

echo
echo "done. backups (if any) are in $BACKUP_DIR"
