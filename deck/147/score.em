class Syntax42
  answer: -> 6 * 7

  fib: (n) ->
    seq = []
    a = 0
    b = 1
    for _ in [0...n]
      seq.push a
      next = a + b
      a = b
      b = next
    seq

  isPrime: (n) ->
    return false if n < 2
    d = 2
    while d * d <= n
      return false if n % d == 0
      d++
    true

  reverseStr: (s) -> s.split('').reverse().join('')
  isPalindrome: (s) -> s == @reverseStr(s)

  factorial: (n) ->
    acc = 1
    for i in [2..n]
      acc *= i
    acc

  binToDec: (bits) -> parseInt(bits, 2)
  sortNums: (arr) -> arr.slice().sort((a, b) -> a - b)

  gcd: (a, b) ->
    while b != 0
      t = a % b
      a = b
      b = t
    a

  guessCheck: (target, g) ->
    if g < target then 'higher' else if g > target then 'lower' else 'correct'

  minMax: (arr) -> [Math.min.apply(null, arr), Math.max.apply(null, arr)]

  charFreq: (s) ->
    freq = {}
    for ch in s
      freq[ch] = (freq[ch] ? 0) + 1
    freq

  cToF: (c) -> c * 9 / 5 + 32
  fToC: (f) -> (f - 32) * 5 / 9
  evenOrOdd: (n) -> if n % 2 == 0 then 'even' else 'odd'

  calc: (op, a, b) ->
    switch op
      when '+' then a + b
      when '-' then a - b
      when '*' then a * b
      when '/' then if b != 0 then a / b else null

engine = Syntax42.create()
console.log engine.answer(), engine.fib(8), engine.isPrime(29), engine.calc('*', 6, 7)
