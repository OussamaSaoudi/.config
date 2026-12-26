return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = { flavour = "mocha", transparent_background = true },
  },
  {
    "LazyVim/LazyVim",
    -- Neovim bundles its own "catppuccin" theme, which ignores the options
    -- above, so ask for the plugin's by its full name.
    opts = { colorscheme = "catppuccin-mocha" },
  },
}
