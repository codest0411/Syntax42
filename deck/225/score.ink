VAR answer = 42
VAR secret = 42

-> start

=== start ===
Syntax42 Interactive Challenge: 6 * 7 = {6 * 7}.
+ [Fibonacci & Factorial] -> seq_math
+ [Prime & Parity Check] -> number_props
+ [Guessing & Temperature] -> game_tools
+ [Simple Calculator] -> calc_demo

=== seq_math ===
Fib(8) = {fib(8)}, Factorial(6) = {factorial(6)}, GCD(84, 30) = {gcd(84, 30)}.
-> start

=== number_props ===
Is 29 prime? {is_prime(29)}. Is {answer} even? {even_or_odd(answer)}.
-> start

=== game_tools ===
Guess 30 against {secret}: {guess_check(secret, 30)}.
20 C in Fahrenheit is {c_to_f(20)} F; 68 F in Celsius is {f_to_c(68)} C.
-> start

=== calc_demo ===
6 * 7 = {calc("*", 6, 7)}, 42 / 7 = {calc("/", 42, 7)}.
-> END

=== function fib(n) ===
  {n <= 1:
    ~ return n
  - else:
    ~ return fib(n - 1) + fib(n - 2)
  }

=== function factorial(n) ===
  {n <= 1:
    ~ return 1
  - else:
    ~ return n * factorial(n - 1)
  }

=== function gcd(a, b) ===
  {b == 0:
    ~ return a
  - else:
    ~ return gcd(b, a % b)
  }

=== function is_prime(n) ===
  {n < 2:
    ~ return false
  }
  ~ temp d = 2
  ~ return check_div(n, d)

=== function check_div(n, d) ===
  {d * d > n:
    ~ return true
  - else:
    {n % d == 0:
      ~ return false
    - else:
      ~ return check_div(n, d + 1)
    }
  }

=== function guess_check(s, g) ===
  {g < s:
    ~ return "higher"
  - else:
    {g > s:
      ~ return "lower"
    - else:
      ~ return "correct"
    }
  }

=== function c_to_f(c) ===
  ~ return c * 9 / 5 + 32

=== function f_to_c(f) ===
  ~ return (f - 32) * 5 / 9

=== function even_or_odd(n) ===
  {n % 2 == 0:
    ~ return "even"
  - else:
    ~ return "odd"
  }

=== function calc(op, a, b) ===
  {op:
  - "+": ~ return a + b
  - "-": ~ return a - b
  - "*": ~ return a * b
  - "/": ~ return a / b
  }
