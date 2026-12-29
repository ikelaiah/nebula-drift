set runtimepath^=. termguicolors hidden
function! s:canvas() abort
  return tolower(synIDattr(hlID('Normal'), 'bg#', 'gui'))
endfunction

try
  " A clean load must honour the requested background without a style global.
  set background=light
  colorscheme nebula-drift-omega
  call assert_equal('#fff8eb', s:canvas())
  set background=dark
  call assert_equal('#0c1a1e', s:canvas())
  call assert_false(exists('g:nebula_drift_omega_style'))

  for s:style in ['light', 'dark']
    colorscheme default
    let &background = s:style ==# 'dark' ? 'light' : 'dark'
    let g:nebula_drift_omega_style = s:style
    colorscheme nebula-drift-omega
    call assert_equal(s:style, &background)
    call assert_equal(s:style, g:nebula_drift_omega_style)
    call assert_equal(s:style ==# 'dark' ? '#0c1a1e' : '#fff8eb', s:canvas())
    let &background = s:style ==# 'dark' ? 'light' : 'dark'
    call assert_equal('nebula-drift-omega', get(g:, 'colors_name', ''))
    call assert_equal(s:style ==# 'dark' ? '#0c1a1e' : '#fff8eb', s:canvas())
  endfor

  let g:nebula_drift_omega_style = 'auto'
  let g:nebula_drift_omega_terminal = 0
  let g:nebula_drift_omega_transparent = 1
  let g:nebula_drift_rosette_colors = {'light': {'violet': ['#123456', 24]}}
  colorscheme default
  let g:terminal_color_2 = '#123abc'
  set background=light
  augroup custom_omega
    autocmd!
    autocmd ColorScheme nebula-drift-omega highlight NebulaFunction guifg=#543210
  augroup END
  colorscheme nebula-drift-omega
  call assert_equal('light', &background)
  call assert_equal('', s:canvas())
  call assert_equal('#543210', synIDattr(synIDtrans(hlID('Function')), 'fg#', 'gui'))
  call assert_equal('#123abc', g:terminal_color_2)
  colorscheme nebula-drift-rosette
  call assert_equal('#faf7f5', s:canvas())
  call assert_equal('#123456', synIDattr(hlID('Function'), 'fg#', 'gui'))
  if has('nvim')
    call assert_notequal('#123abc', g:terminal_color_2)
    let g:terminal_color_3 = '#765432'
  endif
  colorscheme nebula-drift-omega
  call assert_equal('#123abc', g:terminal_color_2)
  if has('nvim')
    call assert_equal('#765432', g:terminal_color_3)
  endif

  " A hidden buffer must lose its old matches before the next theme applies.
  syntax on
  let g:nebula_drift_omega_heuristic_syntax = 1
  let g:nebula_drift_rosette_heuristic_syntax = 1
  setfiletype c
  call setline(1, 'value = compute();')
  let s:buf = bufnr()
  for s:name in ['nebula-drift-omega', 'nebula-drift-rosette', 'nebula-drift-omega', 'default']
    enew
    execute 'colorscheme ' . s:name
    execute 'buffer ' . s:buf
    call assert_equal(s:name ==# 'nebula-drift-omega', exists('b:nebula_heuristics'))
    call assert_equal(s:name ==# 'nebula-drift-rosette', exists('b:rosette_matches'))
  endfor
catch
  call add(v:errors, v:throwpoint . ' ' . v:exception)
endtry
if !empty(v:errors)
  echom join(v:errors, "\n")
  cquit
endif
qa!
