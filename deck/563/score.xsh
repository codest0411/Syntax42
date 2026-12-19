#!/usr/bin/env xonsh
from collections import Counter

$SYNTAX42_SCORE = str(6 * 7)

def fibonacci(n):
    seq = []
    for i in range(n):
        seq.append(i if i < 2 else seq[-1] + seq[-2])
    return seq

def is_prime(n):
    return n >= 2 and all(n % d != 0 for d in range(2, int(n ** 0.5) + 1))

def reverse_str(s):
    return s[::-1]

def is_palindrome(s):
    return s.lower() == reverse_str(s).lower()

def factorial(n):
    acc = 1
    for i in range(2, n + 1):
        acc *= i
    return acc

def bin_to_dec(bits):
    return int(bits, 2)

def sort_list(nums):
    return sorted(nums)

def gcd(a, b):
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a

def guess_check(secret, guess):
    return "higher" if guess < secret else ("lower" if guess > secret else "correct")

def min_max(nums):
    return min(nums), max(nums)

def char_freq(s):
    return dict(Counter(s))

def c_to_f(c): return c * 9.0 / 5.0 + 32.0
def f_to_c(f): return (f - 32.0) * 5.0 / 9.0
def even_or_odd(n): return "even" if n % 2 == 0 else "odd"

def calc(a, b, op):
    ops = {"+": a + b, "-": a - b, "*": a * b, "/": a / b if b != 0 else 0.0}
    return ops.get(op, 0.0)

echo @($SYNTAX42_SCORE)
print(fibonacci(7), is_prime(29), is_palindrome("radar"), factorial(5), bin_to_dec("101010"))
print(sort_list([5, 1, 4, 2]), gcd(42, 30), guess_check(42, 30), min_max([9, 2, 7, 4]))
print(char_freq("syntax"), c_to_f(100), even_or_odd(42), calc(6, 7, "*"))
