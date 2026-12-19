score(42);

allow(actor, "solve", "syntax42") if
    actor.score = 6 * 7 and
    even_or_odd(actor.score, "even");

even_or_odd(n, "even") if n mod 2 = 0;
even_or_odd(n, "odd") if n mod 2 != 0;

fib(0, 0);
fib(1, 1);
fib(n, res) if
    n > 1 and
    fib(n - 1, a) and
    fib(n - 2, b) and
    res = a + b;

factorial(0, 1);
factorial(n, res) if
    n > 0 and
    factorial(n - 1, sub) and
    res = n * sub;

gcd(a, 0, a) if a > 0;
gcd(a, b, res) if
    b > 0 and
    gcd(b, a mod b, res);

guess_check(g, target, "higher") if g < target;
guess_check(g, target, "lower") if g > target;
guess_check(g, target, "correct") if g = target;

c_to_f(c, f) if f = c * 9 / 5 + 32;
f_to_c(f, c) if c = (f - 32) * 5 / 9;

calc(a, b, "+", res) if res = a + b;
calc(a, b, "-", res) if res = a - b;
calc(a, b, "*", res) if res = a * b;
calc(a, b, "/", res) if b != 0 and res = a / b;
