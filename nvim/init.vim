" Neovim shares Vim's setup: same ~/.vimrc, plugins (~/.vim/plugged) and the
" gravity colorscheme, so the two editors stay in sync.
set runtimepath^=~/.vim runtimepath+=~/.vim/after
let &packpath = &runtimepath
source ~/.vimrc
