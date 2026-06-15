#!/usr/bin/env bash
# Symlink configs from this repo into place, and fetch external dependencies
# (alacritty themes + tmux plugins) that are intentionally NOT committed here.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    echo "  backup: $dest -> $dest.bak"
    mv "$dest" "$dest.bak"
  fi
  ln -sfn "$src" "$dest"
  echo "  linked: $dest -> $src"
}

echo "==> Linking alacritty"
link "$DOTFILES/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml"

echo "==> Linking tmux"
link "$DOTFILES/tmux.conf" "$HOME/.tmux.conf"

echo "==> Alacritty themes (external repo, referenced by alacritty.toml)"
THEMES="$HOME/.config/alacritty/themes"
if [[ ! -d "$THEMES/.git" ]]; then
  git clone --depth 1 https://github.com/alacritty/alacritty-theme.git "$THEMES"
else
  echo "  present: $THEMES"
fi

echo "==> tmux plugin manager (tpm)"
TPM="$HOME/.tmux/plugins/tpm"
if [[ ! -d "$TPM/.git" ]]; then
  git clone --depth 1 https://github.com/tmux-plugins/tpm.git "$TPM"
else
  echo "  present: $TPM"
fi

echo
echo "Done. Next steps:"
echo "  - tmux: press prefix + I (capital i) to install plugins via tpm"
echo "  - alacritty: config live-reloads automatically"
