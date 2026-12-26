-- Detach, the same colour scheme as Ghostty, tmux and Omarchy. The file is vim/colors/detach.vim in this repo.
return {
  { name = "detach", dir = vim.fn.expand("~/.dotfiles/vim"), lazy = false, priority = 1000 },
  { "LazyVim/LazyVim", opts = { colorscheme = "detach" } },
}
