#!/usr/bin/env bash
# One-command setup: Neovim + JetBrainsMono Nerd Font + this LazyVim config.
# Supports macOS and Linux (x86_64 / arm64). No sudo needed.
#
# Options (env vars):
#   NERD_FONT=JetBrainsMono   Nerd Font family to install (any name from nerd-fonts releases)
#   SKIP_NVIM=1               don't install Neovim
#   SKIP_FONT=1               don't install the Nerd Font
#   PREFIX=$HOME/.local       where Neovim goes (binary linked into $PREFIX/bin)
set -euo pipefail

REPO="https://github.com/Avarile/lazyvim_customized_version.git"
NVIM_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
PREFIX="${PREFIX:-$HOME/.local}"
NERD_FONT="${NERD_FONT:-JetBrainsMono}"
MIN_NVIM="0.11.2"
TS=$(date +%Y%m%d%H%M%S)

log() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
need() { command -v "$1" >/dev/null || { echo "Missing required tool: $1"; exit 1; }; }
need git; need curl; need tar

OS=$(uname -s); ARCH=$(uname -m)
case "$OS" in Darwin) os=macos ;; Linux) os=linux ;; *) echo "Unsupported OS: $OS (use WSL on Windows)"; exit 1 ;; esac
case "$ARCH" in x86_64|amd64) arch=x86_64 ;; arm64|aarch64) arch=arm64 ;; *) echo "Unsupported arch: $ARCH"; exit 1 ;; esac

version_ge() { [ "$(printf '%s\n%s\n' "$2" "$1" | sort -V | head -1)" = "$2" ]; }

# ---------- Neovim ----------
install_nvim() {
  local tmp url
  tmp=$(mktemp -d)
  url="https://github.com/neovim/neovim/releases/latest/download/nvim-${os}-${arch}.tar.gz"
  log "Downloading Neovim ($os-$arch)"
  curl -fL --progress-bar "$url" -o "$tmp/nvim.tar.gz"
  rm -rf "$PREFIX/opt/nvim"
  mkdir -p "$PREFIX/opt/nvim" "$PREFIX/bin"
  tar -xzf "$tmp/nvim.tar.gz" -C "$PREFIX/opt/nvim" --strip-components=1
  ln -sf "$PREFIX/opt/nvim/bin/nvim" "$PREFIX/bin/nvim"
  rm -rf "$tmp"
  export PATH="$PREFIX/bin:$PATH"
  log "Installed $("$PREFIX/bin/nvim" --version | head -1) -> $PREFIX/bin/nvim"
  if ! grep -qs "$PREFIX/bin" "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.profile" 2>/dev/null; then
    echo "NOTE: add this to your shell rc file:  export PATH=\"$PREFIX/bin:\$PATH\""
  fi
}

if [ -z "${SKIP_NVIM:-}" ]; then
  if command -v nvim >/dev/null; then
    cur=$(nvim --version | head -1 | sed -E 's/^NVIM v([0-9.]+).*/\1/')
    if version_ge "$cur" "$MIN_NVIM"; then log "Neovim $cur already installed"; else install_nvim; fi
  else
    install_nvim
  fi
fi

# ---------- Nerd Font ----------
if [ -z "${SKIP_FONT:-}" ]; then
  if [ "$os" = macos ]; then FONT_DIR="$HOME/Library/Fonts"; else FONT_DIR="$HOME/.local/share/fonts/$NERD_FONT"; fi
  if ls "$FONT_DIR" 2>/dev/null | grep -qi "${NERD_FONT}NerdFont"; then
    log "$NERD_FONT Nerd Font already installed"
  else
    [ "$os" = linux ] && need xz
    tmp=$(mktemp -d)
    log "Downloading $NERD_FONT Nerd Font"
    curl -fL --progress-bar "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/${NERD_FONT}.tar.xz" -o "$tmp/font.tar.xz"
    mkdir -p "$tmp/font" "$FONT_DIR"
    tar -xJf "$tmp/font.tar.xz" -C "$tmp/font"
    find "$tmp/font" \( -name '*.ttf' -o -name '*.otf' \) -exec cp {} "$FONT_DIR/" \;
    rm -rf "$tmp"
    command -v fc-cache >/dev/null && fc-cache -f "$FONT_DIR" >/dev/null
    log "Font installed to $FONT_DIR — set your terminal font to '$NERD_FONT Nerd Font'"
  fi
fi

# ---------- Config ----------
if [ -d "$NVIM_DIR/.git" ] && git -C "$NVIM_DIR" remote get-url origin 2>/dev/null | grep -q lazyvim_customized_version; then
  log "Config already present, pulling latest"
  git -C "$NVIM_DIR" pull --ff-only
else
  for d in "$NVIM_DIR" "$HOME/.local/share/nvim" "$HOME/.local/state/nvim" "$HOME/.cache/nvim"; do
    [ -e "$d" ] && mv "$d" "$d.bak.$TS" && log "Backed up $d -> $d.bak.$TS"
  done
  git clone "$REPO" "$NVIM_DIR"
fi

# ---------- Plugins (exact versions from lazy-lock.json) ----------
log "Installing plugins"
nvim --headless "+Lazy! restore" +qa
log "Done. Run 'nvim' — Mason finishes installing language servers on first start."
