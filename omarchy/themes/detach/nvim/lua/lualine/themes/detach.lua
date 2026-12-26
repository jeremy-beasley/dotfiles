-- Detach for lualine, the Neovim status bar. Same mode colours as the old airline theme.
local bg = "#1b1b1b"
local function mode(colour)
  return {
    a = { fg = "#121212", bg = colour, gui = "bold" },
    b = { fg = "#cbcbcb", bg = "#373737" },
    c = { fg = "#afafaf", bg = bg },
  }
end
return {
  normal = mode("#afafaf"),
  insert = mode("#92c486"),
  visual = mode("#f5a9ad"),
  replace = mode("#ec7f62"),
  command = mode("#ffce82"),
  terminal = mode("#94b8c4"),
  inactive = {
    a = { fg = "#8d8d8d", bg = bg },
    b = { fg = "#8d8d8d", bg = bg },
    c = { fg = "#8d8d8d", bg = bg },
  },
}
