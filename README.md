# LazyVim customized config

My Neovim + LazyVim configuration. Plugin versions are pinned in `lazy-lock.json`.

## Requirements
- macOS or Linux (x86_64/arm64; on Windows use WSL), with `git`, `curl`, `tar`
- The installer downloads **Neovim** (latest release, into `~/.local`, no sudo) and the
  **JetBrainsMono Nerd Font** if they are missing
- Recommended: a C compiler (treesitter), ripgrep, fd, lazygit, node (some LSPs)

Installer options: `NERD_FONT=FiraCode` (other font), `SKIP_NVIM=1`, `SKIP_FONT=1`, `PREFIX=...`.
After install, set your terminal's font to "JetBrainsMono Nerd Font".

## Install
```sh
curl -fsSL https://raw.githubusercontent.com/Avarile/lazyvim_customized_version/main/install.sh | bash
```
or manually:
```sh
git clone https://github.com/Avarile/lazyvim_customized_version.git ~/.config/nvim
nvim --headless "+Lazy! restore" +qa
```
Existing nvim config/data are backed up to `*.bak.<timestamp>` by the script.

## Updating this repo
```sh
cd ~/.config/nvim && git add -A && git commit -m "update config" && git push
```
