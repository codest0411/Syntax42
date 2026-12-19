answer = -> 6 * 7

fib = (n) ->
  seq = []
  [a, b] = [0, 1]
  for _ in [0...n]
    seq.push a
    [a, b] = [b, a + b]
  seq

isPrime = (n) ->
  return false if n < 2
  d = 2
  while d * d <= n
    return false if n % d is 0
    d++
  true

reverseStr = (s) -> s.split('').reverse().join('')
isPalindrome = (s) -> s is reverseStr s
factorial = (n) -> if n <= 1 then 1 else [2..n].reduce (a, b) -> a * b
binToDec = (bits) -> parseInt bits, 2
sortNums = (arr) -> [arr...].sort (a, b) -> a - b

gcd = (a, b) ->
  [a, b] = [b, a % b] while b isnt 0
  a

guessCheck = (target, g) ->
  if g < target then 'higher' else if g > target then 'lower' else 'correct'

minMax = (arr) -> [Math.min(arr...), Math.max(arr...)]

charFreq = (s) ->
  freq = {}
  freq[ch] = (freq[ch] ? 0) + 1 for ch in s
  freq

cToF = (c) -> c * 9 / 5 + 32
fToC = (f) -> (f - 32) * 5 / 9
evenOrOdd = (n) -> if n % 2 is 0 then 'even' else 'odd'

calc = (op, a, b) ->
  switch op
    when '+' then a + b
    when '-' then a - b
    when '*' then a * b
    when '/' then if b isnt 0 then a / b else null

nums = [9, 2, 7, 4, 1]
console.log
  answer: answer(), fib: fib(8), prime: isPrime(29), pal: isPalindrome('radar')
  fact: factorial(6), rev: reverseStr('hello'), bin: binToDec('101010')
  sorted: sortNums(nums), gcd: gcd(84, 30), guess: guessCheck(42, 42)
  minmax: minMax(nums), freq: charFreq('syntax42'), f: cToF(100), c: fToC(212)
  parity: evenOrOdd(42), calc: calc('*', 6, 7)
