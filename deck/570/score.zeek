module Syntax42;

export {
    const score: count = 6 * 7;
}

function fibonacci(n: count): vector of count {
    local seq: vector of count = vector();
    local i: count = 0;
    while (i < n) {
        seq += (i < 2) ? i : seq[i - 1] + seq[i - 2];
        ++i;
    }
    return seq;
}

function is_prime(n: int): bool {
    if (n < 2) return F;
    local d = 2;
    while (d * d <= n) {
        if (n % d == 0) return F;
        ++d;
    }
    return T;
}

function reverse_str(s: string): string {
    local out = "";
    local i = |s|;
    while (i > 0) {
        --i;
        out += s[i];
    }
    return out;
}

function is_palindrome(s: string): bool {
    return to_lower(s) == to_lower(reverse_str(s));
}

function factorial(n: count): count {
    local acc: count = 1;
    local i: count = 2;
    while (i <= n) { acc *= i; ++i; }
    return acc;
}

function bin_to_dec(bits: string): count {
    local val: count = 0;
    for (_, ch in bits)
        val = val * 2 + (ch == "1" ? 1 : 0);
    return val;
}

function sort_vec(nums: vector of int): vector of int {
    return sort(nums, function(a: int, b: int): int { return a - b; });
}

function gcd(a: int, b: int): int {
    local x = a < 0 ? -a : a;
    local y = b < 0 ? -b : b;
    while (y != 0) { local t = x % y; x = y; y = t; }
    return x;
}

function guess_check(secret: int, guess: int): string {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

function min_max(nums: vector of int): vector of int {
    local lo = nums[0]; local hi = nums[0];
    for (_, v in nums) {
        if (v < lo) lo = v;
        if (v > hi) hi = v;
    }
    return vector(lo, hi);
}

function char_freq(s: string): table[string] of count {
    local freq: table[string] of count = table();
    for (_, ch in s)
        freq[ch] = (ch in freq) ? freq[ch] + 1 : 1;
    return freq;
}

function c_to_f(c: double): double { return c * 9.0 / 5.0 + 32.0; }
function f_to_c(f: double): double { return (f - 32.0) * 5.0 / 9.0; }
function even_or_odd(n: int): string { return (n % 2 == 0) ? "even" : "odd"; }

function calc(a: double, b: double, op: string): double {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0.0) return a / b;
    return 0.0;
}

event zeek_init() {
    print fmt("%d prime=%s pal=%s bin=%d gcd=%d %s c2f=%.1f %s calc=%.0f",
        score, is_prime(29), is_palindrome("radar"), bin_to_dec("101010"),
        gcd(42, 30), guess_check(42, 30), c_to_f(100.0), even_or_odd(42), calc(6.0, 7.0, "*"));
}
