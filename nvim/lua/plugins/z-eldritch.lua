-- Override Omarchy live theme with Eldritch colorscheme (from dotfiles-latest).
-- Delete this file anytime to restore Omarchy live desktop theme syncing.
return {
  {
    "eldritch-theme/eldritch.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "eldritch",
    },
  },
}
