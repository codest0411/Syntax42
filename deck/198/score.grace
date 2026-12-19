def answer = 6 * 7

method fibonacci(n) {
  def seq = list.empty
  var a := 0
  var b := 1
  for (1..n) do { _ ->
    seq.add(a)
    def nxt = a + b
    a := b
    b := nxt
  }
  return seq
}

method isPrime(n) {
  if (n < 2) then { return false }
  var d := 2
  while { (d * d) <= n } do {
    if ((n % d) == 0) then { return false }
    d := d + 1
  }
  return true
}

method reverseStr(s) {
  var out := ""
  for (s.size .. 1 by -1) do { i -> out := out ++ s.at(i) }
  return out
}

method isPalindrome(s) { s == reverseStr(s) }

method factorial(n) {
  var acc := 1
  for (2..n) do { i -> acc := acc * i }
  return acc
}

method binToDec(bits) {
  var acc := 0
  for (bits) do { ch -> acc := acc * 2 + (if (ch == "1") then { 1 } else { 0 }) }
  return acc
}

method sortNums(xs) { xs.copy.sort }

method gcd(aIn, bIn) {
  var a := aIn; var b := bIn
  while { b != 0 } do {
    def t = a % b; a := b; b := t
  }
  return a
}

method guessCheck(secret, guess) {
  if (guess < secret) then { "higher" }
  elseif { guess > secret } then { "lower" }
  else { "correct" }
}

method minMax(xs) {
  var lo := xs.first; var hi := xs.first
  for (xs) do { v ->
    if (v < lo) then { lo := v }
    if (v > hi) then { hi := v }
  }
  return [lo, hi]
}

method charFreq(s) {
  def counts = dictionary.empty
  for (s) do { ch -> counts.at(ch) put((counts.at(ch) ifAbsent { 0 }) + 1) }
  return counts
}

method cToF(c) { c * 9 / 5 + 32 }
method fToC(f) { (f - 32) * 5 / 9 }
method evenOrOdd(n) { if ((n % 2) == 0) then { "even" } else { "odd" } }

method calc(op, a, b) {
  if (op == "+") then { a + b }
  elseif { op == "-" } then { a - b }
  elseif { op == "*" } then { a * b }
  else { a / b }
}

print "Answer={answer} GCD={gcd(84, 30)} Parity={evenOrOdd(answer)}"
