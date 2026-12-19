<%
score = 6 * 7

def fibonacci(n) {
  seq = []
  a = 0
  b = 1
  for i in 0..n {
    if i == n { break }
    seq.push(a)
    nxt = a + b
    a = b
    b = nxt
  }
  return seq
}

def is_prime(n) {
  if n < 2 { return false }
  d = 2
  while d * d <= n {
    if n % d == 0 { return false }
    d = d + 1
  }
  return true
}

def reverse_str(s) {
  out = ""
  i = s.length - 1
  while i >= 0 {
    out = out + s[i]
    i = i - 1
  }
  return out
}

def is_palindrome(s) {
  clean = s.downcase
  return clean == reverse_str(clean)
}

def factorial(n) {
  acc = 1
  i = 2
  while i <= n {
    acc = acc * i
    i = i + 1
  }
  return acc
}

def bin_to_dec(bits) {
  acc = 0
  for i in 0..(bits.length - 1) {
    acc = acc * 2 + (bits[i] == "1" ? 1 : 0)
  }
  return acc
}

def sort_nums(arr) {
  xs = arr.dup
  for i in 1..(xs.length - 1) {
    key = xs[i]
    j = i - 1
    while j >= 0 && xs[j] > key {
      xs[j + 1] = xs[j]
      j = j - 1
    }
    xs[j + 1] = key
  }
  return xs
}

def gcd(a, b) {
  while b != 0 { t = a % b; a = b; b = t }
  return a
}

def guess_check(guess, secret) {
  if guess < secret { return "higher" }
  if guess > secret { return "lower" }
  return "correct"
}

def min_max(arr) {
  lo = arr[0]; hi = arr[0]
  for x in arr {
    if x < lo { lo = x }
    if x > hi { hi = x }
  }
  return [lo, hi]
}

def char_freq(s) {
  freq = {}
  for i in 0..(s.length - 1) {
    ch = s[i]
    freq[ch] = (freq[ch] || 0) + 1
  }
  return freq
}

def c_to_f(c) { return c * 9.0 / 5.0 + 32.0 }
def f_to_c(f) { return (f - 32.0) * 5.0 / 9.0 }
def even_or_odd(n) { return (n % 2 == 0) ? "even" : "odd" }

def calc(a, op, b) {
  if op == "+" { return a + b }
  if op == "-" { return a - b }
  if op == "*" { return a * b }
  if op == "/" { return b == 0 ? nil : a / b }
  return nil
}

nums = [5, 1, 9, 3, 7, 2]
%>
Score: <%= score %>
Fib(8): <%= fibonacci(8) %>
Prime(29): <%= is_prime(29) %>
Palindrome(RaceCar): <%= is_palindrome("RaceCar") %>
Fact(6): <%= factorial(6) %>
Reverse: <%= reverse_str("syntax42") %>
Bin(101010): <%= bin_to_dec("101010") %>
Sorted: <%= sort_nums(nums) %>
GCD(42,30): <%= gcd(42, 30) %>
Guess(35): <%= guess_check(35, score) %>
MinMax: <%= min_max(nums) %>
Freq: <%= char_freq("syntax42") %>
Temp: <%= c_to_f(100) %>F / <%= f_to_c(212) %>C
Parity(42): <%= even_or_odd(42) %>
Calc(84/2): <%= calc(84, "/", 2) %>
