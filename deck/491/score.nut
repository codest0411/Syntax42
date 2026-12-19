local score = 6 * 7;

function fibonacci(n) {
    local seq = [];
    local a = 0, b = 1;
    for (local i = 0; i < n; i++) {
        seq.append(a);
        local nxt = a + b;
        a = b;
        b = nxt;
    }
    return seq;
}

function is_prime(n) {
    if (n < 2) return false;
    for (local d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

function reverse_str(s) {
    local out = "";
    for (local i = s.len() - 1; i >= 0; i--) out += s.slice(i, i + 1);
    return out;
}

function is_palindrome(s) {
    local clean = s.tolower();
    return clean == reverse_str(clean);
}

function factorial(n) {
    local acc = 1;
    for (local i = 2; i <= n; i++) acc *= i;
    return acc;
}

function bin_to_dec(bits) {
    local acc = 0;
    for (local i = 0; i < bits.len(); i++) {
        acc = acc * 2 + (bits.slice(i, i + 1) == "1" ? 1 : 0);
    }
    return acc;
}

function sort_nums(arr) {
    local copy = clone arr;
    copy.sort();
    return copy;
}

function gcd(a, b) {
    while (b != 0) {
        local t = a % b;
        a = b;
        b = t;
    }
    return a;
}

function guess_check(guess, secret) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

function min_max(arr) {
    local lo = arr[0], hi = arr[0];
    foreach (x in arr) {
        if (x < lo) lo = x;
        if (x > hi) hi = x;
    }
    return [lo, hi];
}

function char_freq(s) {
    local freq = {};
    for (local i = 0; i < s.len(); i++) {
        local ch = s.slice(i, i + 1);
        freq[ch] <- (ch in freq ? freq[ch] + 1 : 1);
    }
    return freq;
}

function c_to_f(c) { return c * 9.0 / 5.0 + 32.0; }
function f_to_c(f) { return (f - 32.0) * 5.0 / 9.0; }
function even_or_odd(n) { return n % 2 == 0 ? "even" : "odd"; }

function calc(a, op, b) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b == 0 ? null : a.tofloat() / b;
        default: return null;
    }
}

local nums = [5, 1, 9, 3, 7, 2];
print(format("score=%d prime=%s pal=%s fact=%d rev=%s bin=%d gcd=%d guess=%s temp=%.1f parity=%s calc=%.1f\n",
    score, is_prime(29).tostring(), is_palindrome("RaceCar").tostring(), factorial(6),
    reverse_str("syntax42"), bin_to_dec("101010"), gcd(42, 30), guess_check(35, score),
    c_to_f(100), even_or_odd(42), calc(84, "/", 2)));
local mm = min_max(nums);
local sorted = sort_nums(nums);
local freq = char_freq("syntax42");
print(format("minmax=[%d,%d] sorted0=%d freq_a=%d\n", mm[0], mm[1], sorted[0], freq["a"]));
