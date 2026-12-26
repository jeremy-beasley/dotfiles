" Use Vim settings, rather than Vi
" This must be first because it changes other options as a side effect
set nocompatible
filetype off

" Map the leader key to a comma.
 let mapleader = ','

" Make backspace behave in a sane manner
set backspace=indent,eol,start

" Switch syntax highlighting on
syntax on

" Set show mode and last status
set laststatus=2

" Enable file type detection and do language-dependent indenting
filetype plugin indent on
set autoindent


" Eliminate delays on ESC in vim
set ttimeoutlen=10
set timeoutlen=1000

" Show linenumbers 
set number 

" Set search options for incremental search and highlighting as you go 
set incsearch
set hlsearch

" Set tabs, indents and line lengths
set tabstop=4
set shiftwidth=4
" set textwidth=80

" Enable clipboard
set clipboard=unnamed

" Disable default status line and let lightline take care of the work
set noshowmode

" watch for file changes and auto update
set autoread         

" Don't redraw vim in all situations
set lazyredraw        

" Automatically rebalance windows on vim resize
autocmd VimResized * :wincmd =

" Zoom a vim pane, <C-w>= to re-balance
nnoremap <leader>- :wincmd _<cr>:wincmd \|<cr>
nnoremap <leader>= :wincmd =<cr>

" Change the terminal's title
set title            

" Fold settings
set nofoldenable               " Have all folds open by default
set foldnestmax=10             " Set deepest fold to x levels
set foldmethod=indent          " Decide where to fold based off syntax
set foldcolumn=2               " The width of the gutter column showing folds by line

" Toggle folds with the space bar
nnoremap <Space> za

" Disable arrow keys
noremap <Up> <NOP>
noremap <Down> <NOP>
noremap <Left> <NOP>
noremap <Right> <NOP> 

" Enable highlighting of the current line
set cursorline

" Set cursorline colors
highlight CursorLine cterm=underline 
highlight CursorLine ctermfg=220

" Set color of number column on cursorline
highlight CursorLineNR ctermfg=220

" Cursor shape per mode (DECSCUSR), matching the zsh vi-mode cursor:
" steady block in Normal, blinking beam in Insert, steady underline in Replace
let &t_SI = "\e[5 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"


"""""""""""""""
" INSTALL PLUGINS 
"""""""""""""""""""

call plug#begin('~/.vim/plugged')

" Plugin for todos
Plug 'folke/todo-comments.nvim'

"Status line
" Plug 'itchyny/lightline.vim'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

"Disraction free writing 
Plug 'junegunn/goyo.vim'
Plug 'junegunn/limelight.vim'

" Commenting
Plug 'tpope/vim-commentary'

" Dash integration 
Plug 'rizzatti/dash.vim'

" Shortcuts for adding/changing surrounding delimiters
Plug 'tpope/vim-surround'

" Enable auto pairs
Plug 'jiangmiao/auto-pairs'

" Enable syntax checking
Plug 'vim-syntastic/syntastic'

" Enable keyboard shortcut navigation from tmux and vim 
Plug 'christoomey/vim-tmux-navigator'

" Enable runner to communicate between vim and tmux
Plug 'christoomey/vim-tmux-runner'

" Wes Anderson color scheme
" Plug 'gilgigilgil/anderson.vim'

" Seoul color scheme 
" Plug 'junegunn/seoul256.vim'


" Vim One Half color scheme
" Plug 'sonph/onehalf', {'rtp': 'vim/'}

" Emoji support for markdown files
Plug 'junegunn/vim-emoji'

" Code completion with 'Conqueror of Code' 
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Install Git fugitive plugin
Plug 'tpope/vim-fugitive'

" Install Carbon code snippet plugin
Plug 'kristijanhusak/vim-carbon-now-sh'

" Install ctags auto-update plugin
Plug 'craigemery/vim-autotag'

" Install auto close tags
Plug 'alvan/vim-closetag'

" PlugInstall and PlugUpdate will clone fzf in ~/.fzf and run the install script
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
Plug 'junegunn/fzf.vim'


" Enable Nerdtree, icon highlighting and devicons
Plug 'scrooloose/nerdtree'
Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
Plug 'ryanoasis/vim-devicons'

" Vim prettier for formatting 
Plug 'prettier/vim-prettier'

" All of your Plugins must be added before the following line
call plug#end()


""""""""
" PLUGIN CONFIGURATIONS 
"""""""""""
" Exact colors, matching the terminal theme
set termguicolors
" Send real italics even when $TERM is screen-256color (panes opened before the tmux change)
let &t_ZH = "\e[3m"
let &t_ZR = "\e[23m"

" Set colorscheme 
" colorscheme onehalfdark
" let g:seoul256_background = 233
" let g:seoul256_light_background = 256
" colorscheme seoul256
" colorscheme seoul256-light
" set background=dark 
" set background=light

" detach colorscheme + airline theme live in the repo (vim/colors, vim/autoload);
" dark only, matching the Ghostty theme detach-night.
set runtimepath^=~/.dotfiles/vim
let g:airline_theme = 'detach'
set background=dark
colorscheme detach

" Solid line between splits
set fillchars+=vert:│

" Short status bar: mode, file, position. Errors and warnings still show when there are any.
let g:airline#extensions#default#layout = [['a', 'c'], ['z', 'error', 'warning']]
let g:airline_section_z = '%l:%v'
let g:airline_mode_map = {
      \ '__': '-', 'n': 'N', 'i': 'I', 'ic': 'I', 'R': 'R', 'Rv': 'R', 'c': 'C',
      \ 'v': 'V', 'V': 'V', "\<C-v>": 'V', 's': 'S', 'S': 'S', "\<C-s>": 'S', 't': 'T', 'multi': 'M' }

" Configure lightline colorscheme 
" let g:lightline = {
"        \ 'colorscheme': 'Tomorrow_Night_Blue',
"        \ }

" Configure nerdtree with ctrl+N kb shortcut, to enable hidden files and
" devicons
map <C-n> :NERDTreeToggle<CR>
let g:NERDTreeShowHidden=1
set encoding=utf8
set guifont=FiraCode\ Nerd\ Font\ Retina:h12

" Open NerdTree only when vim is given a directory (ctrl+N toggles it any time)
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists("s:std_in") | exe 'NERDTree' argv()[0] | wincmd p | ene | endif

" Close vim if NerdTree is the last window open 
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif

" Configure fzf.vim 
nnoremap <C-f> :Files<Cr>

" Configure rgrep 
nnoremap <silent> <C-f> :Files<CR>

" Configure Syntastic
set statusline+=%#warningmsg#
set statusline+=%{SyntasticStatuslineFlag()}
set statusline+=%*
let g:syntastic_always_populate_loc_list = 1
let g:syntastic_auto_loc_list = 1
let g:syntastic_check_on_open = 1
let g:syntastic_check_on_wq = 0

" Configure vim-emoji only for Markdown files
augroup emoji_complete
  autocmd!
  autocmd FileType markdown setlocal completefunc=emoji#complete
augroup END

" Configure COC for code completion with a tab
inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ <SID>check_back_space() ? "\<TAB>" :
      \ coc#refresh()
inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"

function! s:check_back_space() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction
