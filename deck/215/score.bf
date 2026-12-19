function answer42() {
    return 6 * 7;
}

function fibonacci(n) {
    seq = {1, n};
    a = 0; b = 1;
    for (i = 0; i < n; i = i + 1) {
        seq[i] = a;
        nxt = a + b; a = b; b = nxt;
    }
    return seq;
}

function is_prime(n) {
    if (n < 2) { return 0; }
    for (d = 2; d * d <= n; d = d + 1) {
        if ((n % d) == 0) { return 0; }
    }
    return 1;
}

function reverse_str(s) {
    out = "";
    for (i = Abs(s) - 1; i >= 0; i = i - 1) {
        out = out + s[i];
    }
    return out;
}

function is_palindrome(s) { return s == reverse_str(s); }

function factorial(n) {
    acc = 1;
    for (i = 2; i <= n; i = i + 1) { acc = acc * i; }
    return acc;
}

function bin_to_dec(bits) {
    acc = 0;
    for (i = 0; i < Abs(bits); i = i + 1) {
        acc = acc * 2 + (bits[i] == "1");
    }
    return acc;
}

function gcd(a, b) {
    while (b != 0) { t = a % b; a = b; b = t; }
    return a;
}

function guess_check(secret, guess) {
    if (guess < secret) { return "higher"; }
    if (guess > secret) { return "lower"; }
    return "correct";
}

function min_max(vec) {
    lo = vec[0]; hi = vec[0];
    for (i = 1; i < Columns(vec); i = i + 1) {
        if (vec[i] < lo) { lo = vec[i]; }
        if (vec[i] > hi) { hi = vec[i]; }
    }
    return {{lo, hi}};
}

function c_to_f(c) { return c * 9.0 / 5.0 + 32.0; }
function f_to_c(f) { return (f - 32.0) * 5.0 / 9.0; }
function even_or_odd(n) { if ((n % 2) == 0) { return "even"; } return "odd"; }

function calc(op, a, b) {
    if (op == "+") { return a + b; }
    if (op == "-") { return a - b; }
    if (op == "*") { return a * b; }
    if (op == "/" && b != 0) { return a / b; }
    return 0;
}

fprintf(stdout, "Answer=", answer42(), " Fact6=", factorial(6), " GCD=", gcd(84, 30), "\n");
