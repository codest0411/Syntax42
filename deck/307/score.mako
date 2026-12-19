## Syntax42 Mako HTML Dashboard Template
<%!
  import math
  from collections import Counter

  def answer():
      return 6 * 7

  def fibonacci(n):
      a, b = 0, 1
      for _ in range(n):
          a, b = b, a + b
      return a

  def is_prime(n):
      return n > 1 and all(n % d != 0 for d in range(2, int(math.isqrt(n)) + 1))

  def is_palindrome(s):
      return s == s[::-1]

  def factorial(n):
      return math.factorial(n)

  def reverse_str(s):
      return s[::-1]

  def bin_to_dec(b):
      return int(b, 2)

  def sort_nums(xs):
      return sorted(xs)

  def gcd(a, b):
      return math.gcd(a, b)

  def guess_check(secret, guess):
      return "higher" if guess < secret else ("lower" if guess > secret else "correct")

  def min_max(xs):
      return min(xs), max(xs)

  def char_freq(s):
      return dict(Counter(s))

  def c_to_f(c):
      return c * 9.0 / 5.0 + 32.0

  def f_to_c(f):
      return (f - 32.0) * 5.0 / 9.0

  def is_even(n):
      return n % 2 == 0

  def calc(a, b, op):
      ops = {"+": a + b, "-": a - b, "*": a * b, "/": a / b if b != 0 else None}
      return ops.get(op)
%>
<%def name="row(label, val)">
  <li><strong>${label | h}:</strong> ${val | h}</li>
</%def>
<%
  nums = [9, 3, 7, 1, 5]
  mn, mx = min_max(nums)
  results = [
      ("Answer", answer()),
      ("Fib(10)", fibonacci(10)),
      ("Prime(17)", is_prime(17)),
      ("Palindrome('radar')", is_palindrome("radar")),
      ("Factorial(6)", factorial(6)),
      ("Reverse('Mako')", reverse_str("Mako")),
      ("BinToDec('101010')", bin_to_dec("101010")),
      ("Sorted", sort_nums(nums)),
      ("GCD(84,30)", gcd(84, 30)),
      ("Guess(42,40)", guess_check(42, 40)),
      ("Min/Max", f"{mn}/{mx}"),
      ("Freq('syntax42')", char_freq("syntax42")),
      ("25C -> F", f"{c_to_f(25):.1f}"),
      ("Even(42)", is_even(42)),
      ("Calc(6*7)", calc(6, 7, "*")),
  ]
%>
<section class="syntax42">
  <h2>Syntax42 Challenges</h2>
  <ul>
  % for label, val in results:
    ${row(label, str(val))}
  % endfor
  </ul>
</section>
