set runtimepath^=. termguicolors
let g:seen = []
augroup nebula_test
  autocmd!
  autocmd ColorScheme * call add(g:seen, [expand('<amatch>'), g:colors_name])
augroup END
let g:terminal_color_1 = '#114477'
unlet! g:terminal_color_3
try
  let s:themes = filter(getcompletion('nebula', 'color'), "v:val =~# '^nebula[-_]drift[-_]'")
  call assert_equal(['nebula-drift-omega', 'nebula-drift-rosette'], sort(s:themes))
  for [s:style, s:omega, s:rosette] in [
        \ ['dark', ['#0c1a1e', '#050e11'], ['#0d0918', '#080512']],
        \ ['light', ['#fff8eb', '#ffffff'], ['#faf7f5', '#fffcfa']]]
    let g:nebula_drift_omega_style = s:style
    for s:hc in [0, 1]
      let g:nebula_drift_omega_high_contrast = s:hc
      let g:nebula_drift_rosette_high_contrast = s:hc
      " Reload Rosette once before returning to Omega to exercise repeated activation.
      for s:name in ['nebula-drift-omega', 'nebula-drift-rosette', 'nebula-drift-rosette', 'nebula-drift-omega']
        let g:seen = []
        execute 'colorscheme ' . s:name
        call assert_equal([[s:name, s:name]], g:seen)
        call assert_equal(s:style, &background)
        let s:expected = s:name =~# 'omega' ? s:omega : s:rosette
        call assert_equal(s:expected[s:hc], tolower(synIDattr(hlID('Normal'), 'bg#', 'gui')))
        if has('nvim')
          luafile tests/switch.lua
        endif
      endfor
    endfor
  endfor
  colorscheme default
  if has('nvim')
    call assert_equal('#114477', g:terminal_color_1)
    call assert_false(exists('g:terminal_color_3'))
  endif
catch
  call add(v:errors, v:throwpoint . ' ' . v:exception)
endtry
if !empty(v:errors)
  echom join(v:errors, "\n")
  cquit
endif
qa!
