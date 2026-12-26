-- LazyVim's own lean extra calls a setup() that lean.nvim no longer has,
-- so the plugin is configured here through vim.g.lean_config instead.
return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    dependencies = { "nvim-lua/plenary.nvim" },
    init = function()
      vim.g.lean_config = { mappings = true }
    end,
  },
}
