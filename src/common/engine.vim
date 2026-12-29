" Explicit style settings take priority over the editor background.
if index(['dark', 'light'], s:style) >= 0
  " Reversing :set background during an automatic reload makes Vim drop
  " g:colors_name. Sync on activation or a new pin, then keep the palette
  " pinned without fighting a later editor background change.
  if get(g:, 'colors_name', '') !=# 'nebula-drift-@theme@' || get(s:, 'last_style', '') !=# s:style
    let &background = s:style
  endif
  let s:light_mode = s:style ==# 'light'
else
  if !has('nvim') && !exists('g:colors_name') && &background ==# 'light'
        \ && exists('*execute') && execute('verbose set background?') !~# "\\n\\s*\\S.*\\n\\s*\\S"
    " Classic Vim can default to light without a user setting.
    set background=dark
  endif
  let s:light_mode = &background ==# 'light'
endif
let s:last_style = s:style
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'nebula-drift-@theme@'

let s:palette = copy(s:light_mode ? s:light : s:dark)
if get(g:, 'nebula_drift_@theme@_high_contrast', 0)
  call extend(s:palette, s:light_mode ? s:light_hc : s:dark_hc)
endif
let s:transparent = get(g:, 'nebula_drift_@theme@_transparent', 0)

" Roles contain an RGB value and, for indexed themes, an xterm colour.
" An empty role clears the channel. RGB-only themes omit cterm colours.
function! s:paint(group, fg, bg, ...) abort
  let bg = s:transparent && index(s:transparent_groups, a:group) >= 0 ? '' : a:bg
  let ink = empty(a:fg) ? s:none : s:palette[a:fg]
  let paper = empty(bg) ? s:none : s:palette[bg]
  let cmd = 'highlight ' . a:group . ' guifg=' . ink[0] . ' guibg=' . paper[0]
  if s:indexed
    let cmd .= ' ctermfg=' . ink[1] . ' ctermbg=' . paper[1]
  endif
  let cmd .= ' gui=' . get(a:000, 0, 'none') . ' cterm=' . get(a:000, 1, 'none')
  if a:0 >= 3
    let cmd .= ' guisp=' . s:palette[a:3][0]
  endif
  execute cmd
endfunction
let s:none = ['NONE', 'NONE']
