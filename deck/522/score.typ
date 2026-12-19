#let score = 6 * 7

#let fibonacci(n) = {
  let seq = ()
  let (a, b) = (0, 1)
  for _ in range(n) {
    seq.push(a)
    (a, b) = (b, a + b)
  }
  seq
}

#let is-prime(n) = {
  if n < 2 { return false }
  let d = 2
  while d * d <= n {
    if calc.rem(n, d) == 0 { return false }
    d += 1
  }
  true
}

#let reverse-str(s) = s.clusters().rev().join()
#let is-palindrome(s) = lower(s) == reverse-str(lower(s))

#let factorial(n) = range(1, n + 1).fold(1, (a, b) => a * b)
#let bin-to-dec(bits) = bits.clusters().fold(0, (acc, c) => acc * 2 + if c == "1" { 1 } else { 0 })
#let gcd(a, b) = {
  while b != 0 { (a, b) = (b, calc.rem(a, b)) }
  a
}

#let guess-check(guess, secret: score) = if guess < secret { "higher" } else if guess > secret { "lower" } else { "correct" }

#let char-freq(s) = {
  let freq = (:)
  for ch in s.clusters() { freq.insert(ch, freq.at(ch, default: 0) + 1) }
  freq
}

#let c-to-f(c) = c * 9 / 5 + 32
#let f-to-c(f) = (f - 32) * 5 / 9
#let even-or-odd(n) = if calc.even(n) { "even" } else { "odd" }

#let nums = (5, 1, 9, 3, 7, 2)
#let sorted = nums.sorted()

= Syntax42 Typst Report
#table(
  columns: 2,
  [Score], [#score],
  [Fibonacci(8)], [#fibonacci(8).map(str).join(", ")],
  [Prime(29)], [#is-prime(29)],
  [Palindrome(RaceCar)], [#is-palindrome("RaceCar")],
  [Factorial(6)], [#factorial(6)],
  [Reverse(syntax42)], [#reverse-str("syntax42")],
  [Bin(101010)], [#bin-to-dec("101010")],
  [Sorted / MinMax], [#sorted.map(str).join(", ") (#calc.min(..nums), #calc.max(..nums))],
  [GCD(42, 30)], [#gcd(42, 30)],
  [Guess(35)], [#guess-check(35)],
  [Freq(syntax42)], [#repr(char-freq("syntax42"))],
  [Temp], [#c-to-f(100)F / #f-to-c(212)C],
  [Parity(42)], [#even-or-odd(42)],
  [Calc(84 / 2)], [#(84 / 2)],
)
