class Syntax42 {
  def answer { 6 * 7 }

  def fib: n {
    seq = [0, 1]
    while: { seq size < n } do: {
      seq << (seq[-1] + seq[-2])
    }
    seq take: n
  }

  def prime?: n {
    if: (n < 2) then: { return false }
    (2 .. (n sqrt floor)) each: |d| {
      if: (n % d == 0) then: { return false }
    }
    true
  }

  def palindrome?: s { s == (s reverse) }

  def factorial: n {
    acc = 1
    (2 .. n) each: |i| { acc = acc * i }
    acc
  }

  def reverse_str: s { s reverse }

  def bin_to_dec: bits {
    bits chars inject: 0 into: |acc, ch| {
      acc * 2 + (ch == "1" if_true: { 1 } else: { 0 })
    }
  }

  def sort_nums: arr { arr sort }

  def gcd: a with: b {
    while: { b != 0 } do: {
      t = a % b
      a = b
      b = t
    }
    a
  }

  def guess: guess secret: secret {
    if: (guess < secret) then: { "higher" } else: {
      if: (guess > secret) then: { "lower" } else: { "correct" }
    }
  }

  def min_max: arr { [arr min, arr max] }

  def char_freq: s {
    counts = <[]>
    s chars each: |ch| { counts[ch]: ((counts[ch] || 0) + 1) }
    counts
  }

  def c_to_f: c { c * 9.0 / 5.0 + 32.0 }
  def f_to_c: f { (f - 32.0) * 5.0 / 9.0 }
  def even_or_odd: n { if: (n % 2 == 0) then: { "even" } else: { "odd" } }

  def calc: a op: op with: b {
    match op {
      case "+" -> a + b
      case "-" -> a - b
      case "*" -> a * b
      case "/" -> a / b
    }
  }
}

s42 = Syntax42 new
s42 answer println
