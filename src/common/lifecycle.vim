" Restore only the terminal slots we still own. Preserve unset slots too.
if has('nvim')
  function! s:restore_terminal() abort
    for [key, colour] in items(s:installed)
      if get(g:, key, '') ==# colour
        if has_key(s:previous, key)
          let g:[key] = s:previous[key]
        else
          unlet g:[key]
        endif
      endif
    endfor
    let s:installed = {}
  endfunction

  if exists('s:installed')
    call s:restore_terminal()
  endif
  let s:installed = {}
  let s:previous = {}
  augroup nebula_drift_@theme@_terminal
    autocmd!
    if get(g:, 'nebula_drift_@theme@_terminal', 1)
      autocmd ColorSchemePre * ++once call <SID>restore_terminal()
    endif
  augroup END
  if get(g:, 'nebula_drift_@theme@_terminal', 1)
    let s:slots = s:light_mode ? s:light_ansi : s:dark_ansi
    for s:i in range(16)
      let s:key = 'terminal_color_' . s:i
      if has_key(g:, s:key)
        let s:previous[s:key] = g:[s:key]
      endif
      let s:slot = s:slots[s:i]
      let s:installed[s:key] = get(s:palette, s:slot, [s:slot])[0]
      let g:[s:key] = s:installed[s:key]
    endfor
  endif
endif

function! s:clear_matches() abort
  if get(b:, s:flag, 0)
    unlet b:{s:flag}
    for group in s:match_groups
      execute 'silent! syntax clear ' . group
    endfor
  endif
endfunction

function! s:apply_matches() abort
  call s:clear_matches()
  if !get(g:, 'nebula_drift_@theme@_heuristic_syntax', 0)
        \ || index(['c', 'cpp', 'java', 'javascript', 'typescript'], &l:syntax) < 0
        \ || (s:require_syntax && !exists('b:current_syntax'))
    return
  endif
  let b:{s:flag} = 1
  call s:define_matches()
endfunction

function! s:stop_matches() abort
  autocmd! nebula_drift_@theme@_syntax
  for win in getwininfo()
    if getbufvar(win.bufnr, s:flag, 0)
      call win_execute(win.winid, 'call ' . expand('<SID>') . 'clear_matches()')
    endif
  endfor
  " Defer hidden buffers without changing the active window or losing pending
  " cleanup when the same theme is reloaded before the buffer is shown.
  for buf in getbufinfo({'bufloaded': 1})
    if getbufvar(buf.bufnr, s:flag, 0)
      execute 'autocmd! nebula_drift_@theme@_cleanup BufEnter <buffer=' . buf.bufnr
            \ . '> ++once call ' . expand('<SID>') . 'clear_matches()'
    endif
  endfor
endfunction

augroup nebula_drift_@theme@_cleanup
augroup END
augroup nebula_drift_@theme@_syntax
  autocmd!
  if get(g:, 'nebula_drift_@theme@_heuristic_syntax', 0)
    autocmd Syntax * call <SID>apply_matches()
    autocmd BufEnter * if !get(b:, s:flag, 0) | call <SID>apply_matches() | endif
    autocmd ColorSchemePre * call <SID>stop_matches()
  endif
augroup END
if get(g:, 'nebula_drift_@theme@_heuristic_syntax', 0)
  for s:win in getwininfo()
    call win_execute(s:win.winid, 'call ' . expand('<SID>') . 'apply_matches()')
  endfor
endif
