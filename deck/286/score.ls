# Syntax42 - LiveScript

multiply = (a, b) -> a * b

fibonacci = (n) ->
  out = []
  [a, b] = [0, 1]
  for til n
    out.push a
    [a, b] = [b, a + b]
  out

is-prime = (n) ->
  return false if n < 2
  d = 2
  while d * d <= n
    return false if n % d is 0
    d++
  true

rev-str = (s) -> s.split '' .reverse! .join ''

is-palindrome = (s) ->
  lower = s.to-lower-case!
  lower is rev-str lower

factorial = (n) ->
  res = 1
  for i from 2 to n => res *= i
  res

bin-to-dec = (bits) ->
  acc = 0
  for ch in bits.split '' => acc = acc * 2 + (if ch is '1' then 1 else 0)
  acc

sort-nums = (xs) ->
  arr = xs.slice!
  for i from 1 til arr.length
    key = arr[i]
    j = i - 1
    while j >= 0 and arr[j] > key
      arr[j + 1] = arr[j]
      j--
    arr[j + 1] = key
  arr

gcd = (a, b) ->
  while b isnt 0
    [a, b] = [b, a % b]
  a

guess-check = (target, guess) ->
  | guess < target => 'higher'
  | guess > target => 'lower'
  | otherwise      => 'correct'

min-max = (xs) -> [Math.min(...xs), Math.max(...xs)]

char-freq = (s) ->
  counts = {}
  for ch in s.split '' => counts[ch] = (counts[ch] ? 0) + 1
  counts

c-to-f = (c) -> c * 9 / 5 + 32
f-to-c = (f) -> (f - 32) * 5 / 9
even-or-odd = (n) -> if n % 2 is 0 then 'even' else 'odd'

calc = (a, op, b) ->
  switch op
  | '+' => a + b
  | '-' => a - b
  | '*' => a * b
  | '/' => if b is 0 then NaN else a / b
  | _   => throw new Error "Unsupported operator: #{op}"

console.log do
  mul: multiply 6, 7
  fib: fibonacci 7
  prime: is-prime 17
  palin: is-palindrome 'racecar'
  fact: factorial 6
  rev: rev-str 'syntax'
  bin: bin-to-dec '101010'
  sorted: sort-nums [5 1 4 2 8]
  gcd: gcd 42, 18
  guess: guess-check 42, 30
  minmax: min-max [9 2 7 4]
  freq: char-freq 'banana'
  temp: [c-to-f(100), f-to-c(212)]
  parity: even-or-odd 42
  calc: calc 6, '*', 7
