" airline theme for the gravity colorscheme; follows &background.
let g:airline#themes#gravity#palette = {}
function! airline#themes#gravity#refresh() abort
  if &background ==# 'dark'
    let s:N = airline#themes#generate_color_map(['#121212', '#FFCE00', 0, 0], ['#ECEDE6', '#262626', 0, 0], ['#6E6E68', '#1C1C1C', 0, 0])
    let s:I = airline#themes#generate_color_map(['#FDFFF8', '#0064B4', 0, 0], ['#ECEDE6', '#262626', 0, 0], ['#6E6E68', '#1C1C1C', 0, 0])
    let s:V = airline#themes#generate_color_map(['#000000', '#FF8FAE', 0, 0], ['#ECEDE6', '#262626', 0, 0], ['#6E6E68', '#1C1C1C', 0, 0])
    let s:R = airline#themes#generate_color_map(['#FDFFF8', '#FA2300', 0, 0], ['#ECEDE6', '#262626', 0, 0], ['#6E6E68', '#1C1C1C', 0, 0])
    let s:X = airline#themes#generate_color_map(['#6E6E68', '#262626', 0, 0], ['#6E6E68', '#1C1C1C', 0, 0], ['#6E6E68', '#1C1C1C', 0, 0])
  else
    let s:N = airline#themes#generate_color_map(['#FFCE00', '#000000', 0, 0], ['#151515', '#D6D7CB', 0, 0], ['#3A3A36', '#E4E5D9', 0, 0])
    let s:I = airline#themes#generate_color_map(['#FDFFF8', '#0064B4', 0, 0], ['#151515', '#D6D7CB', 0, 0], ['#3A3A36', '#E4E5D9', 0, 0])
    let s:V = airline#themes#generate_color_map(['#000000', '#FF8FAE', 0, 0], ['#151515', '#D6D7CB', 0, 0], ['#3A3A36', '#E4E5D9', 0, 0])
    let s:R = airline#themes#generate_color_map(['#FDFFF8', '#FA2300', 0, 0], ['#151515', '#D6D7CB', 0, 0], ['#3A3A36', '#E4E5D9', 0, 0])
    let s:X = airline#themes#generate_color_map(['#6E6E68', '#D6D7CB', 0, 0], ['#6E6E68', '#E4E5D9', 0, 0], ['#6E6E68', '#E4E5D9', 0, 0])
  endif
  let g:airline#themes#gravity#palette.normal = s:N
  let g:airline#themes#gravity#palette.insert = s:I
  let g:airline#themes#gravity#palette.visual = s:V
  let g:airline#themes#gravity#palette.replace = s:R
  let g:airline#themes#gravity#palette.inactive = s:X
endfunction
call airline#themes#gravity#refresh()
