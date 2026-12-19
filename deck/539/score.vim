function! s:Score() abort
  return 6 * 7
endfunction

function! s:Fibonacci(n) abort
  let l:seq = []
  for l:i in range(0, a:n - 1)
    call add(l:seq, l:i < 2 ? l:i : l:seq[l:i - 1] + l:seq[l:i - 2])
  endfor
  return l:seq
endfunction

function! s:IsPrime(n) abort
  if a:n < 2 | return 0 | endif
  let l:d = 2
  while l:d * l:d <= a:n
    if a:n % l:d == 0 | return 0 | endif
    let l:d += 1
  endwhile
  return 1
endfunction

function! s:ReverseStr(s) abort
  return join(reverse(split(a:s, '\zs')), '')
endfunction

function! s:IsPalindrome(s) abort
  return a:s ==# s:ReverseStr(a:s)
endfunction

function! s:Factorial(n) abort
  let l:acc = 1
  for l:i in range(2, a:n) | let l:acc *= l:i | endfor
  return l:acc
endfunction

function! s:BinToDec(bits) abort
  let l:val = 0
  for l:ch in split(a:bits, '\zs')
    let l:val = l:val * 2 + str2nr(l:ch)
  endfor
  return l:val
endfunction

function! s:SortList(nums) abort
  return sort(copy(a:nums), {a, b -> a - b})
endfunction

function! s:Gcd(a, b) abort
  let l:x = abs(a:a)
  let l:y = abs(a:b)
  while l:y != 0
    let [l:x, l:y] = [l:y, l:x % l:y]
  endwhile
  return l:x
endfunction

function! s:GuessCheck(secret, guess) abort
  return a:guess < a:secret ? 'higher' : (a:guess > a:secret ? 'lower' : 'correct')
endfunction

function! s:MinMax(nums) abort
  return [min(a:nums), max(a:nums)]
endfunction

function! s:CharFreq(s) abort
  let l:freq = {}
  for l:ch in split(a:s, '\zs')
    let l:freq[l:ch] = get(l:freq, l:ch, 0) + 1
  endfor
  return l:freq
endfunction

function! s:CToF(c) abort
  return a:c * 9.0 / 5.0 + 32.0
endfunction

function! s:FToC(f) abort
  return (a:f - 32.0) * 5.0 / 9.0
endfunction

function! s:EvenOrOdd(n) abort
  return a:n % 2 == 0 ? 'even' : 'odd'
endfunction

function! s:Calc(a, b, op) abort
  if a:op ==# '+' | return a:a + a:b
  elseif a:op ==# '-' | return a:a - a:b
  elseif a:op ==# '*' | return a:a * a:b
  elseif a:op ==# '/' && a:b != 0 | return a:a / a:b
  endif
  return 0
endfunction

echom s:Score() string(s:Fibonacci(7)) s:IsPrime(29) s:IsPalindrome('radar') s:BinToDec('101010')
