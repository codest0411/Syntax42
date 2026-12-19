SCORE ::= 6 * 7

fibonacci n/int -> List:
  seq := []
  a := 0
  b := 1
  n.repeat:
    seq.add a
    nxt := a + b
    a = b
    b = nxt
  return seq

is-prime n/int -> bool:
  if n < 2: return false
  d := 2
  while d * d <= n:
    if n % d == 0: return false
    d++
  return true

reverse-str s/string -> string:
  out := ""
  for i := s.size - 1; i >= 0; i--:
    out += s[i..i + 1]
  return out

is-palindrome s/string -> bool:
  clean := s.to-ascii-lower
  return clean == (reverse-str clean)

factorial n/int -> int:
  acc := 1
  for i := 2; i <= n; i++: acc *= i
  return acc

bin-to-dec bits/string -> int:
  acc := 0
  bits.do: |c| acc = acc * 2 + (c == '1' ? 1 : 0)
  return acc

sort-nums xs/List -> List:
  return xs.sort

gcd a/int b/int -> int:
  while b != 0:
    t := a % b
    a = b
    b = t
  return a

guess-check guess/int secret/int=SCORE -> string:
  if guess < secret: return "higher"
  if guess > secret: return "lower"
  return "correct"

min-max xs/List -> List:
  lo := xs[0]
  hi := xs[0]
  xs.do: |x|
    if x < lo: lo = x
    if x > hi: hi = x
  return [lo, hi]

char-freq s/string -> Map:
  freq := {:}
  for i := 0; i < s.size; i++:
    ch := s[i..i + 1]
    freq[ch] = (freq.get ch --if-absent=: 0) + 1
  return freq

c-to-f c/float -> float: return c * 9.0 / 5.0 + 32.0
f-to-c f/float -> float: return (f - 32.0) * 5.0 / 9.0
even-or-odd n/int -> string: return n % 2 == 0 ? "even" : "odd"

calc a/float op/string b/float -> float?:
  if op == "+": return a + b
  if op == "-": return a - b
  if op == "*": return a * b
  if op == "/" and b != 0.0: return a / b
  return null

main:
  nums := [5, 1, 9, 3, 7, 2]
  print "score=$SCORE fib=$(fibonacci 8) prime=$(is-prime 29) pal=$(is-palindrome "RaceCar")"
  print "fact=$(factorial 6) rev=$(reverse-str "syntax42") bin=$(bin-to-dec "101010") sort=$(sort-nums nums)"
  print "gcd=$(gcd 42 30) guess=$(guess-check 35) minmax=$(min-max nums) freq=$(char-freq "syntax42")"
  print "temp=$(c-to-f 100.0)/$(f-to-c 212.0) parity=$(even-or-odd 42) calc=$(calc 84.0 "/" 2.0)"
