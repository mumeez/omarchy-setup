#!/usr/bin/env bash
# install.sh — Apply mumeez's Omarchy overlay configs safely without clobbering Omarchy defaults.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Applying Omarchy overlay from $ROOT_DIR..."

# 1. Global agent rules
mkdir -p "$HOME/.agents"
cp "$ROOT_DIR/agents/AGENTS.md" "$HOME/.agents/AGENTS.md"
echo "  ✓ Installed ~/.agents/AGENTS.md"

# 2. Fastfetch
mkdir -p "$HOME/.config/fastfetch"
cp "$ROOT_DIR/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
echo "  ✓ Installed ~/.config/fastfetch/config.jsonc"

# 3. Neovim LazyVim extras (preserves Omarchy's base config and remote_clipboard.lua)
mkdir -p "$HOME/.config/nvim/lua/plugins"
cp "$ROOT_DIR/nvim/lua/plugins/neorg.lua" "$HOME/.config/nvim/lua/plugins/neorg.lua"
cp "$ROOT_DIR/nvim/lua/plugins/z-eldritch.lua" "$HOME/.config/nvim/lua/plugins/z-eldritch.lua"
echo "  ✓ Installed Neovim plugin overrides (neorg + eldritch)"

# 4. Symlink portable skills from dotfiles-latest if present
DOTFILES_SKILLS="$HOME/Projects/dotfiles-latest/agentic-tools/skills"
if [[ -d "$DOTFILES_SKILLS" ]]; then
  mkdir -p "$HOME/.agents/skills" "$HOME/.gemini/config/skills"
  for skill in "$DOTFILES_SKILLS"/*/; do
    name="$(basename "$skill")"
    case "$name" in
      aerospace|sketchybar|rex) continue ;;
    esac
    ln -sfn "$skill" "$HOME/.agents/skills/$name"
    ln -sfn "$skill" "$HOME/.gemini/config/skills/$name"
  done
  echo "  ✓ Linked portable skills from dotfiles-latest (preserving built-in omarchy skills)"
fi

echo
echo "Done! Next optional steps:"
echo "  - Run: nvim --headless '+Lazy! sync' +qa"
echo "  - Run: omarchy pkg add ttf-nerd-fonts-symbols-mono hunspell-en_us yazi graphviz"
echo "  - Set up Doom Emacs from ~/Projects/dotfiles-latest/doom"
