default score = 6 * 7

define guide = Character("Syntax42", color="#fbbf24")

init python:
    from collections import Counter

    def fib(n):
        a, b = 0, 1
        for _ in range(n):
            a, b = b, a + b
        return a

    def is_prime(n):
        return n >= 2 and all(n % d != 0 for d in range(2, int(n ** 0.5) + 1))

    def factorial(n):
        r = 1
        for i in range(2, n + 1):
            r *= i
        return r

    def gcd(a, b):
        while b:
            a, b = b, a % b
        return a

    def guess_check(g, target):
        return "higher" if g < target else ("lower" if g > target else "correct")

label start:
    $ nums = [9, 2, 7, 4, 1]
    $ fib10 = fib(10)
    $ prime29 = is_prime(29)
    $ fact6 = factorial(6)
    $ gcd_val = gcd(48, 18)
    $ freq = dict(Counter("syntax42"))
    $ temp_f = 100 * 9 / 5 + 32

    guide "Score is [score] ([ 'even' if score % 2 == 0 else 'odd' ]), Fib(10)=[fib10], 29 prime=[prime29]."
    guide "6!=[fact6], binary 101010=[int('101010', 2)], sorted=[sorted(nums)], min=[min(nums)], max=[max(nums)]."
    guide "GCD(48,18)=[gcd_val], 100C=[temp_f]F, 'radar' palindrome=['radar' == 'radar'[::-1]]."

    menu:
        "Guess 40":
            guide "[guess_check(40, score)]"
        "Guess 42":
            guide "[guess_check(42, score)]"
    return
