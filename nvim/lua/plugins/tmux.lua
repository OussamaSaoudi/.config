-- <C-h/j/k/l> moves between nvim splits and the panes around nvim.
-- In tmux: pairs with christoomey/vim-tmux-navigator in tmux.conf.
-- In Rex: pairs with the "navigate" action in ~/.config/rex/init.lua.
local function navigate(wincmd, direction, tmux_command)
  return function()
    if vim.env.TMUX or not vim.env.REX_BLOCK then
      vim.cmd(tmux_command)
      return
    end
    local before = vim.api.nvim_get_current_win()
    vim.cmd.wincmd(wincmd)
    -- Still in the same split, so this is nvim's edge: move Rex's focus instead.
    if vim.api.nvim_get_current_win() == before and vim.fn.executable("rex") == 1 then
      vim.system({ "rex", "focus", direction })
    end
  end
end

return {
  {
    "christoomey/vim-tmux-navigator",
    init = function()
      vim.g.tmux_navigator_no_mappings = 1
    end,
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    keys = {
      { "<C-h>", navigate("h", "left", "TmuxNavigateLeft"), desc = "Go to left split/pane" },
      { "<C-j>", navigate("j", "down", "TmuxNavigateDown"), desc = "Go to lower split/pane" },
      { "<C-k>", navigate("k", "up", "TmuxNavigateUp"), desc = "Go to upper split/pane" },
      { "<C-l>", navigate("l", "right", "TmuxNavigateRight"), desc = "Go to right split/pane" },
    },
  },
}
