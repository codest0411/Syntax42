tolk 0.6

const SCORE = 6 * 7;

get fun score(): int {
    return SCORE;
}

get fun fibonacci(n: int): int {
    var a = 0;
    var b = 1;
    var i = 0;
    while (i < n) {
        val nxt = a + b;
        a = b;
        b = nxt;
        i += 1;
    }
    return a;
}

get fun isPrime(n: int): bool {
    if (n < 2) {
        return false;
    }
    var d = 2;
    while (d * d <= n) {
        if (n % d == 0) {
            return false;
        }
        d += 1;
    }
    return true;
}

get fun factorial(n: int): int {
    var acc = 1;
    var i = 2;
    while (i <= n) {
        acc *= i;
        i += 1;
    }
    return acc;
}

get fun gcd(a: int, b: int): int {
    var x = a;
    var y = b;
    while (y != 0) {
        val t = x % y;
        x = y;
        y = t;
    }
    return x;
}

get fun guessCheck(guess: int, secret: int): int {
    if (guess < secret) { return -1; }
    if (guess > secret) { return 1; }
    return 0;
}

get fun cToF(c: int): int {
    return (c * 9) / 5 + 32;
}

get fun isEven(n: int): bool {
    return (n % 2) == 0;
}

get fun calc(a: int, op: int, b: int): int {
    if (op == 0) { return a + b; }
    if (op == 1) { return a - b; }
    if (op == 2) { return a * b; }
    if (op == 3 && b != 0) { return a / b; }
    return 0;
}
