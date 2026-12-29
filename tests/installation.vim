" Run outside the source tree, with only the installed package on packpath.
set termguicolors nomore
try
  let &packpath = getcwd()
  packloadall
  helptags pack/nebula/start/nebula-drift/doc
  help nebula-drift-migration
  call assert_equal('nebula-drift.txt', expand('%:t'))
  close
  for s:name in ['nebula-drift-omega', 'nebula-drift-rosette']
    execute 'colorscheme ' . s:name
    call assert_equal(s:name, g:colors_name)
    if has('nvim')
      lua assert(require('lualine.themes.' .. vim.g.colors_name).normal.a.bg)
    endif
    execute 'help ' . s:name
    call assert_equal(s:name . '.txt', expand('%:t'))
    close
  endfor
catch
  call add(v:errors, v:throwpoint . ' ' . v:exception)
endtry
if !empty(v:errors)
  echom join(v:errors, "\n")
  cquit
endif
qa!
