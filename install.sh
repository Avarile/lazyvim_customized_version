#!/usr/bin/env bash
# Install this LazyVim config on a new machine.
set -euo pipefail
REPO="https://github.com/Avarile/lazyvim_customized_version.git"
NVIM_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
TS=$(date +%Y%m%d%H%M%S)

command -v nvim >/dev/null || { echo "Neovim not found. Install Neovim >= 0.11 first."; exit 1; }
command -v git  >/dev/null || { echo "git not found."; exit 1; }

# Back up any existing config/data
for d in "$NVIM_DIR" "$HOME/.local/share/nvim" "$HOME/.local/state/nvim" "$HOME/.cache/nvim"; do
  [ -e "$d" ] && mv "$d" "$d.bak.$TS" && echo "Backed up $d -> $d.bak.$TS"
done

git clone "$REPO" "$NVIM_DIR"

# Install plugins at the exact versions in lazy-lock.json, then Mason tools
nvim --headless "+Lazy! restore" +qa
echo "Done. Run 'nvim' (Mason will finish installing language servers on first start)."
