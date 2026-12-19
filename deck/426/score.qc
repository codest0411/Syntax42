float score;

float(float a, float b) qc_mod = {
    return a - floor(a / b) * b;
};

float(float n) fib = {
    local float a, b, i, t;
    a = 0; b = 1; i = 0;
    while (i < n) { t = a + b; a = b; b = t; i = i + 1; }
    return a;
};

float(float n) is_prime = {
    local float d;
    if (n < 2) return FALSE;
    d = 2;
    while (d * d <= n) {
        if (qc_mod(n, d) == 0) return FALSE;
        d = d + 1;
    }
    return TRUE;
};

float(float n) factorial = {
    local float r, i;
    r = 1; i = 2;
    while (i <= n) { r = r * i; i = i + 1; }
    return r;
};

float(float a, float b) gcd = {
    local float t;
    while (b != 0) { t = qc_mod(a, b); a = b; b = t; }
    return a;
};

string(float g, float tgt) guess_check = {
    if (g < tgt) return "higher";
    if (g > tgt) return "lower";
    return "correct";
};

float(float c) c_to_f = { return c * 9 / 5 + 32; };
string(float n) even_or_odd = { return qc_mod(n, 2) == 0 ? "even" : "odd"; };

float(float a, float b, string op) calc = {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0) return a / b;
    return 0;
};

void() main = {
    score = 6 * 7;
    bprint("score=", ftos(score), " fib=", ftos(fib(10)), " prime=", ftos(is_prime(29)), "\n");
    bprint("fact=", ftos(factorial(6)), " gcd=", ftos(gcd(48, 18)), " guess=", guess_check(40, score), "\n");
    bprint("c2f=", ftos(c_to_f(100)), " parity=", even_or_odd(score), " calc=", ftos(calc(21, 2, "*")), "\n");
};
