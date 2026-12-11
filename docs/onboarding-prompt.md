# Omarchy / Linux Antigravity Onboarding Prompt

Paste this prompt into a fresh **Antigravity** session on a new **Omarchy Linux** machine to bootstrap your workstation consistently.

```markdown
I'm setting up this Omarchy / Arch Linux computer for my AI and dev workflow with Antigravity. Please help me onboard this machine step-by-step and verify each step as you go.

1. **System & Network Check (Read-Only First):**
   - Check CPU, RAM, installed tools (`git`, `emacs`, `nvim`, `docker`, `tmux`, `obsidian`, `mullvad`, `gh`), and current network/DNS status.
   - Do NOT change SSH, Tailscale, firewall, DNS, or Mullvad settings unless I explicitly ask.

2. **GitHub CLI & Repos:**
   - Install `github-cli` (`omarchy-pkg-add-curated github-cli`) if missing, then pause for me to run `gh auth login`.
   - Set global git identity cleanly to `mumeez` with the GitHub noreply email.
   - Clone `mumeez/omarchy-setup` and `mumeez/dotfiles-latest` into `~/Projects/`, plus any project repos I request.

3. **Apply Omarchy Overlay:**
   - Run `~/Projects/omarchy-setup/scripts/install.sh` to install global agent rules, portable skills (preserving built-in `omarchy*` skills and skipping macOS-only skills), `fastfetch`, and Neovim plugin overrides (`neorg` + reversible `z-eldritch.lua`).
   - Add `"lazyvim.plugins.extras.ui.smear-cursor"` to `~/.config/nvim/lazyvim.json` and run `nvim --headless "+Lazy! sync" +qa`.
   - Keep Omarchy defaults for `tmux`, `btop`, `kitty`, and `ghostty`.

4. **Doom Emacs:**
   - Install `ttf-nerd-fonts-symbols-mono`, `hunspell-en_us`, `yazi`, and `graphviz`.
   - Back up `~/.config/emacs` to `~/.config/emacs.omarchy.bak`, clone Doom Emacs, copy `~/Projects/dotfiles-latest/doom` to `~/.config/doom`, add `~/.config/emacs/bin` to `~/.bashrc`, and run `~/.config/emacs/bin/doom install --no-config --force`.
   - Verify with `doom doctor` and an Elisp syntax check.

5. **Finish & Ask:**
   - Summarize everything verified, then ask if I want optional extras (Obsidian/Org note repos, Tailscale + key-only SSH, or Docker services).
```
