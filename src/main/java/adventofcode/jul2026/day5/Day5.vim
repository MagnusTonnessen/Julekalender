function! s:press(value, button) abort
  if a:button ==# 'oct'
    return str2nr(printf('%o', a:value), 10)
  elseif a:button ==# 'bksp'
    return a:value / 10
  elseif a:button[0] ==# '*'
    return a:value * str2nr(a:button[1:], 10)
  elseif a:button[0] ==# '/'
    return a:value / str2nr(a:button[1:], 10)
  elseif a:button =~# '->'
    let [from, to] = split(a:button, '->')
    return str2nr(substitute(string(a:value), from, to, 'g'), 10)
  endif
  return str2nr((a:value == 0 ? '' : string(a:value)) . a:button, 10)
endfunction

function! s:sum_reachable(buttons, max_presses, max_value) abort
  let reached = {'0': 1}
  let frontier = [0]
  let total = 0
  let depth = 0

  while !empty(frontier) && (a:max_presses is v:null || depth < a:max_presses)
    let next = []
    for value in frontier
      for button in a:buttons
        let result = s:press(value, button)
        if a:max_value isnot v:null && result > a:max_value
          continue
        endif
        if !has_key(reached, result)
          let reached[result] = 1
          call add(next, result)
          let total += result
        endif
      endfor
    endfor
    let frontier = next
    let depth += 1
  endwhile

  return total
endfunction

let s:input = argc() ? argv(0) : expand('<sfile>:p:h') . '/Day5.txt'
let s:buttons = map(split(join(readfile(s:input))), {_, token -> token[1:-2]})
let s:part_one = s:sum_reachable(s:buttons, 3, v:null)
let s:part_two = s:sum_reachable(s:buttons, v:null, 9999)
call writefile([string(s:part_one), string(s:part_two)], '/dev/stdout')
qa!
