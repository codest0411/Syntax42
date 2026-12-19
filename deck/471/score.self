(|
  parent* = traits oddball.
  score = 6 * 7.

  fibonacci: n = (| seq <- list copyRemoveAll. a <- 0. b <- 1. |
    0 to: n - 1 Do: [
      seq addLast: a.
      (| next = a + b. | a: b. b: next )
    ].
    seq).

  isPrime: n = (
    (n < 2) ifTrue: [ ^ false ].
    2 to: (n squareRoot asInteger) Do: [| :d |
      (n % d) = 0 ifTrue: [ ^ false ].
    ].
    true).

  reverseString: s = (| out <- ''. |
    (s size - 1) downTo: 0 Do: [| :i | out: out , (s at: i) asString ].
    out).

  isPalindrome: s = (| clean |
    clean: s asLowerCase.
    clean = (reverseString: clean)).

  factorial: n = (| acc <- 1. |
    2 to: n Do: [| :i | acc: acc * i ].
    acc).

  binToDec: bits = (| acc <- 0. |
    bits do: [| :ch | acc: (acc * 2) + ((ch = '1') ifTrue: [1] False: [0]) ].
    acc).

  sortNums: arr = (arr copy sort).

  gcd: a With: b = (| x <- a. y <- b. |
    [ y ~= 0 ] whileTrue: [| t | t: x % y. x: y. y: t ].
    x).

  guess: g Secret: s = (
    (g < s) ifTrue: [ ^ 'higher' ].
    (g > s) ifTrue: [ ^ 'lower' ].
    'correct').

  minMax: arr = (| lo <- arr first. hi <- arr first. |
    arr do: [| :x | lo: (lo min: x). hi: (hi max: x) ].
    lo @ hi).

  charFreq: s = (| d <- dictionary copyRemoveAll. |
    s do: [| :ch | d at: ch Put: ((d at: ch IfAbsent: 0) + 1) ].
    d).

  cToF: c = ((c * 9.0 / 5.0) + 32.0).
  fToC: f = ((f - 32.0) * 5.0 / 9.0).
  evenOrOdd: n = (((n % 2) = 0) ifTrue: ['even'] False: ['odd']).

  calc: a Op: op With: b = (
    (op = '+') ifTrue: [ ^ a + b ].
    (op = '-') ifTrue: [ ^ a - b ].
    (op = '*') ifTrue: [ ^ a * b ].
    (op = '/') ifTrue: [ ^ (b = 0) ifTrue: [nil] False: [a / b] ].
    nil).
|)
