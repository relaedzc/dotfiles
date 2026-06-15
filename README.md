# dotfiles

Configuration files for Linux — currently Alacritty and tmux.

## Contents

| File         | Symlinked to                          | Notes |
|--------------|---------------------------------------|-------|
| `alacritty.toml` | `~/.config/alacritty/alacritty.toml` | Terminal config (JetBrainsMono Nerd Font, ayu_dark theme) |
| `tmux.conf`  | `~/.tmux.conf`                        | tmux config, plugins managed by tpm |
| `install.sh` | —                                     | Symlinks the above and fetches external deps |

## Install

```bash
git clone https://github.com/relaedzc/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer backs up any existing real file to `*.bak` before linking.

## External dependencies (not committed)

These are tooling-managed and intentionally excluded (see `.gitignore`):

- **Alacritty themes** — `~/.config/alacritty/themes` is a clone of
  [alacritty/alacritty-theme](https://github.com/alacritty/alacritty-theme).
  `alacritty.toml` imports `themes/themes/ayu_dark.toml`. `install.sh` clones it.
- **tmux plugins** — managed by [tpm](https://github.com/tmux-plugins/tpm).
  `install.sh` clones tpm; then press `prefix + I` inside tmux to install:
  `tmux-sensible`, `tmux-ayu-theme`.

## Requirements

- [JetBrainsMono Nerd Font](https://www.nerdfonts.com/)
- `zsh` at `/usr/bin/zsh` (alacritty launches it as the shell)
