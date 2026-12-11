<p align="center">
  <strong>omarchy-setup</strong>
</p>

<h1 align="center">Omarchy Linux Workstation &amp; AI Lab</h1>

<p align="center">
  <strong>Personal Omarchy (Arch Linux + Hyprland) overlay configs, Doom Emacs + Neovim setup, and agentic AI workflow for low-power mini PCs and Linux workstations.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/OS-Omarchy%20Linux-1793D1?style=flat-square&labelColor=1B1C24" alt="Omarchy Linux" />
  <img src="https://img.shields.io/badge/WM-Hyprland-04D1F9?style=flat-square&labelColor=1B1C24" alt="Hyprland" />
  <img src="https://img.shields.io/badge/Editors-Doom%20Emacs%20%2B%20LazyVim-37F499?style=flat-square&labelColor=1B1C24" alt="Doom Emacs + LazyVim" />
  <img src="https://img.shields.io/badge/AI-Antigravity%20%2B%20Gemini-A855F7?style=flat-square&labelColor=1B1C24" alt="Antigravity + Gemini" />
  <img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square&labelColor=1B1C24" alt="MIT License" />
</p>

---

## Philosophy

Instead of fighting Omarchy's built-in defaults, this repo works as a **lightweight, reversible overlay** on top of stock Omarchy:

- **Keep what Omarchy does best:** Hyprland defaults, Omarchy shell, live theming for `kitty` / `ghostty` / `btop`, `tmux`, and LazyVim's `remote_clipboard.lua`.
- **Bring in cross-platform personal tools:** Doom Emacs (`dotfiles-latest/doom`), Org-mode / `org-roam`, Obsidian vaults, Neovim extras (`neorg`, `smear-cursor`, optional `eldritch` theme), `fastfetch`, and portable AI rules & skills.
- **Built for always-on mini PCs:** Designed to turn compact, low-wattage Linux machines (e.g., Intel N150) into clean, isolated AI/dev sandboxes—keeping my primary macOS laptop clean while offloading experiments and coding agents to Linux.

> Companion repository: [**dotfiles-latest**](https://github.com/mumeez/dotfiles-latest) holds my shared Doom Emacs config, portable AI skills, and macOS setup. This repo supersedes the archived `arch-tools`.

---

## Stack Overview

| Layer | Setup | Notes |
|---|---|---|
| **Base OS** | [Omarchy](https://omarchy.org/) (Arch Linux + Hyprland) | Updated via `omarchy update` |
| **Primary Editors** | Doom Emacs (Evil-mode) + LazyVim (`nvim`) | `JetBrainsMono Nerd Font` + `Symbols Nerd Font Mono` |
| **Notes & Knowledge** | Emacs `org-mode` / `org-roam` + Obsidian | Git-backed sync helpers (`vault-sync`, `org-sync`) |
| **AI Agent Stack** | Antigravity (`agy` CLI + Desktop) + 23 Skills | Omarchy system skills + portable workflow, SwiftUI, design & doc skills |
| **CLI & Polish** | `gh`, `yazi`, `graphviz`, `hunspell-en_us`, `fastfetch`, `tmux`, `btop` | Minimal dependencies, zero bloat |
| **Remote Access** | Tailscale (WireGuard mesh) + Key-Only OpenSSH | Zero open router ports, password logins disabled |

---

## Repository Layout

```text
omarchy-setup/
├── agents/
│   └── AGENTS.md                   # Global agent instructions (~/.agents/AGENTS.md)
├── docs/
│   └── onboarding-prompt.md        # Reusable AI prompt to bootstrap a fresh Omarchy box
├── fastfetch/
│   └── config.jsonc                # Custom Fastfetch layout (~/.config/fastfetch/config.jsonc)
├── nvim/
│   └── lua/plugins/
│       ├── neorg.lua               # Neorg plugin spec for LazyVim
│       └── z-eldritch.lua          # Reversible Eldritch colorscheme override
├── scripts/
│   └── install.sh                  # Idempotent overlay installer for a fresh Omarchy machine
├── LICENSE
└── README.md
```

---

## Quickstart on a Fresh Omarchy Machine

### 1. Install GitHub CLI & Authenticate
```bash
omarchy-pkg-add-curated github-cli
gh auth login
```

### 2. Clone Setup Repos
```bash
mkdir -p ~/Projects
gh repo clone mumeez/omarchy-setup ~/Projects/omarchy-setup
gh repo clone mumeez/dotfiles-latest ~/Projects/dotfiles-latest
```

### 3. Apply the Omarchy Overlay
```bash
~/Projects/omarchy-setup/scripts/install.sh
```
This safely copies:
- `agents/AGENTS.md` → `~/.agents/AGENTS.md`
- `fastfetch/config.jsonc` → `~/.config/fastfetch/config.jsonc`
- `nvim/lua/plugins/*.lua` → `~/.config/nvim/lua/plugins/` *(without touching Omarchy's base LazyVim files; delete `z-eldritch.lua` anytime to restore Omarchy live desktop theming)*

### 4. Install Doom Emacs & Polish Packages
```bash
# Optional Doom polish packages (icons, spellcheck dictionary, yazi, org-roam graphviz)
omarchy pkg add ttf-nerd-fonts-symbols-mono hunspell-en_us yazi graphviz

# Back up stock Emacs config and install Doom Emacs
mv ~/.config/emacs ~/.config/emacs.omarchy.bak
git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs
cp -r ~/Projects/dotfiles-latest/doom ~/.config/doom
~/.config/emacs/bin/doom install --no-config --force
```

### 5. Optional: Safe Remote Access (No Open Router Ports)
```bash
# Private encrypted mesh VPN (Tailscale Personal is free up to 100 devices)
omarchy install service tailscale

# Hardened key-only SSH (disables password auth + enables UFW rate limiting)
omarchy setup security sshd

# Keep always-on mini PC awake when accessed remotely
omarchy toggle idle stay-awake
```

---

## Cross-Platform macOS App Development from Linux

Native macOS SwiftUI / AppKit apps like [**Seeker**](https://github.com/mumeez/Seeker) and [**Diver**](https://github.com/mumeez/Diver) live in `~/Projects/` for editing, refactoring, and AI-assisted development directly on Linux, with automated **`macos-latest` GitHub Actions CI** running `swift build` and `swift test` on every push and pull request.

---

## License

MIT © [mumeez](https://github.com/mumeez)
