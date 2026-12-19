<%args>
    secret => 42
    guess => 40
    celsius => 25.0
</%args>
<%init>
    import math
    from collections import Counter

    answer = 6 * 7

    def fib(n):
        a, b = 0, 1
        for _ in range(n):
            a, b = b, a + b
        return a

    def is_prime(n):
        return n > 1 and all(n % d != 0 for d in range(2, int(math.isqrt(n)) + 1))

    nums = [9, 3, 7, 1, 5]
    sorted_nums = sorted(nums)
    hint = "higher" if guess < secret else ("lower" if guess > secret else "correct")
    fahrenheit = celsius * 9.0 / 5.0 + 32.0
    freq = dict(Counter("myghty"))
</%init>
<%def name="metric(title, value)">
  <tr><th><% title %></th><td><% str(value) %></td></tr>
</%def>
<table class="syntax42">
  <& metric, title="Answer", value=answer &>
  <& metric, title="Fib(10)", value=fib(10) &>
  <& metric, title="Prime(17)", value=is_prime(17) &>
  <& metric, title="Palindrome('radar')", value=("radar" == "radar"[::-1]) &>
  <& metric, title="Factorial(6)", value=math.factorial(6) &>
  <& metric, title="Reverse('Myghty')", value="Myghty"[::-1] &>
  <& metric, title="Bin('101010')", value=int("101010", 2) &>
  <& metric, title="Sorted", value=sorted_nums &>
  <& metric, title="GCD(84,30)", value=math.gcd(84, 30) &>
  <& metric, title="GuessCheck", value=hint &>
  <& metric, title="Min/Max", value=(min(nums), max(nums)) &>
  <& metric, title="CharFreq", value=freq &>
  <& metric, title="TempF", value=fahrenheit &>
  <& metric, title="Even(42)", value=(answer % 2 == 0) &>
  <& metric, title="Calc(6*7)", value=(6 * 7) &>
</table>
