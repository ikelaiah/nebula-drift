" GTK may deliver more than one resize event during GUI startup. Require
" the intended layout on two timer ticks with a full redraw between them.
let s:redrawn = 0
function! s:layout(timer) abort
  let width = str2nr($NEBULA_CAPTURE_COLUMNS)
  if &columns != width || &lines != 25
    let s:redrawn = 0
    return
  endif
  if width == 100
    if winnr('$') != 2 || winnr() != 2
      let s:redrawn = 0
      return
    endif
    " 49 columns on the left, one divider, 50 columns on the right.
    if winwidth(1) != 49 || winwidth(2) != 50
      let s:redrawn = 0
      vertical resize 50
      return
    endif
  endif
  if !s:redrawn
    redraw!
    let s:redrawn = 1
    return
  endif
  call timer_stop(a:timer)
  " Publish the title without starting another full repaint.
  set title titlestring=NebulaCaptureReady
  redraw
endfunction

autocmd VimEnter * call timer_start(150, function('<SID>layout'), {'repeat': -1})
