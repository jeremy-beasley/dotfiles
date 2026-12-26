-- Same colour scheme as the Mac: ./nvim/colors/detach.vim
return {
  {
    name = "detach",
    dir = vim.fn.expand("~/.config/omarchy/themes/detach/nvim"),
    lazy = false,
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "detach",
    },
  },
}
