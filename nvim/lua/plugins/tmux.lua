-- ctrl+h/j/k/l moves between Neovim splits and on into tmux panes (pairs with system/.tmux.conf).
return {
  "christoomey/vim-tmux-navigator",
  keys = {
    { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Left split or pane" },
    { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Lower split or pane" },
    { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Upper split or pane" },
    { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Right split or pane" },
  },
}
