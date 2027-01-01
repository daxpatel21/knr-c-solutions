" Source this file from ~/.vimrc. Only map keys in this checkout.
let s:root = expand('<sfile>:p:h:h')

function! s:ExerciseMake(goal) abort
  let exercise = expand('%:p:h:h')
  let target = expand('%:t:r')
  if target !~# '^[a-zA-Z0-9_-]\+$' || !filereadable(exercise . '/Makefile')
    echoerr 'Expected an exercise Makefile and a simple C filename'
    return
  endif
  if a:goal !=# 'clean'
    update
  endif
  execute '!make -C ' . shellescape(exercise, 1) . ' TARGET=' . target . ' ' . a:goal
endfunction

function! s:ExerciseKeys() abort
  if expand('%:p:h:h:h:h') !=# s:root
    return
  endif
  nnoremap <buffer> <F5> :call <SID>ExerciseMake('all')<CR>
  nnoremap <buffer> <F6> :call <SID>ExerciseMake('run')<CR>
  nnoremap <buffer> <F4> :call <SID>ExerciseMake('clean')<CR>
endfunction

augroup KnrExerciseKeys
  autocmd!
  autocmd BufRead,BufNewFile */ch-*/ex-*/src/*.c call <SID>ExerciseKeys()
augroup END
