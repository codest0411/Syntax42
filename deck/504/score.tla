---- MODULE Syntax42 ----
EXTENDS Integers, Sequences

Score == 6 * 7

RECURSIVE Fib(_)
Fib(n) == IF n <= 1 THEN n ELSE Fib(n - 1) + Fib(n - 2)

IsPrime(n) == n >= 2 /\ \A d \in 2..(n - 1) : (d * d <= n) => (n % d /= 0)

RECURSIVE Fact(_)
Fact(n) == IF n <= 1 THEN 1 ELSE n * Fact(n - 1)

IsPalindrome(s) == \A i \in 1..Len(s) : s[i] = s[Len(s) + 1 - i]

ReverseSeq(s) == [i \in 1..Len(s) |-> s[Len(s) + 1 - i]]

RECURSIVE BinToDecLoop(_, _)
BinToDecLoop(s, acc) ==
    IF s = <<>> THEN acc
    ELSE BinToDecLoop(Tail(s), acc * 2 + Head(s))

RECURSIVE Gcd(_, _)
Gcd(a, b) == IF b = 0 THEN a ELSE Gcd(b, a % b)

GuessCheck(guess, secret) ==
    IF guess < secret THEN "higher"
    ELSE IF guess > secret THEN "lower"
    ELSE "correct"

MinSeq(s) == CHOOSE m \in {s[i] : i \in 1..Len(s)} : \A k \in 1..Len(s) : m <= s[k]
MaxSeq(s) == CHOOSE m \in {s[i] : i \in 1..Len(s)} : \A k \in 1..Len(s) : m >= s[k]

CelsiusToFahrenheit(c) == (c * 9) \div 5 + 32
EvenOrOdd(n) == IF n % 2 = 0 THEN "even" ELSE "odd"

Calc(a, op, b) ==
    CASE op = "+" -> a + b
      [] op = "-" -> a - b
      [] op = "*" -> a * b
      [] op = "/" -> IF b /= 0 THEN a \div b ELSE 0

ASSUME Score = 42
ASSUME Fib(7) = 13
ASSUME IsPrime(29)
ASSUME Fact(6) = 720
ASSUME Gcd(42, 30) = 6
ASSUME GuessCheck(35, Score) = "higher"
ASSUME CelsiusToFahrenheit(100) = 212
ASSUME EvenOrOdd(Score) = "even"
ASSUME Calc(84, "/", 2) = 42
====
