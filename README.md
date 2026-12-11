# LazyVim customized config

My Neovim + LazyVim configuration. Plugin versions are pinned in `lazy-lock.json`.

## Requirements
- Neovim >= 0.11, git, a C compiler (for treesitter), a Nerd Font
- Recommended: ripgrep, fd, lazygit, node (for some LSPs)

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
