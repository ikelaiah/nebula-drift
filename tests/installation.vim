" Run outside the source tree, with only the installed package on packpath.
set termguicolors nomore
try
  packloadall!
  call assert_true(filereadable('pack/nebula/start/nebula-drift/doc/tags'))
  call assert_equal(1, len(globpath(&packpath, 'pack/*/start/*/doc/tags', 0, 1)))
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
  if has('nvim')
    echom string(nvim_list_runtime_paths())
    echom string(nvim_get_runtime_file('doc/nebula-drift.txt', v:true))
  endif
  call add(v:errors, v:throwpoint . ' ' . v:exception)
endtry
if !empty(v:errors)
  echom join(v:errors, "\n")
  cquit
endif
qa!
