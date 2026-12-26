return {
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters = {
        -- stay quiet when hlint isn't installed
        hlint = {
          condition = function()
            return vim.fn.executable("hlint") == 1
          end,
        },
      },
    },
  },
}
