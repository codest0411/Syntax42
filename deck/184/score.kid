<?xml version="1.0" encoding="UTF-8"?>
<html xmlns="http://www.w3.org/1999/xhtml"
      xmlns:py="http://genshi.edgewall.org/">
  <?python
    answer = 6 * 7
    def fib(n):
        seq, a, b = [], 0, 1
        for _ in range(n):
            seq.append(a)
            a, b = b, a + b
        return seq
    def is_prime(n):
        return n >= 2 and all(n % d != 0 for d in range(2, int(n ** 0.5) + 1))
    def factorial(n):
        acc = 1
        for i in range(2, n + 1): acc *= i
        return acc
    def gcd(a, b):
        while b: a, b = b, a % b
        return a
    def char_freq(s):
        d = {}
        for c in s: d[c] = d.get(c, 0) + 1
        return d
    nums = sorted([42, 7, 19, 3, 25])
    word = "racecar"
    guess = 30
  ?>
  <head><title>Syntax42 Genshi Report</title></head>
  <body>
    <h1>Answer: ${answer}</h1>
    <p>Fibonacci(8): <span py:for="v in fib(8)">${v} </span></p>
    <p>Prime(29): ${is_prime(29)} | Palindrome: ${word == word[::-1]}</p>
    <p>Factorial(6): ${factorial(6)} | Reverse: ${'Syntax42'[::-1]}</p>
    <p>Binary 101010: ${int('101010', 2)} | Sorted: ${nums}</p>
    <p>GCD(84, 30): ${gcd(84, 30)} | Min/Max: ${min(nums)} / ${max(nums)}</p>
    <p py:choose="True">
      Guess ${guess}:
      <span py:when="guess &lt; answer">higher</span>
      <span py:when="guess &gt; answer">lower</span>
      <span py:otherwise="">correct</span>
    </p>
    <p>20C = ${20 * 9 / 5 + 32}F | 42 is ${'even' if answer % 2 == 0 else 'odd'}</p>
    <ul py:if="len(nums) &gt; 0">
      <li py:for="k, v in sorted(char_freq('syntax42').items())">${k}: ${v}</li>
    </ul>
  </body>
</html>
