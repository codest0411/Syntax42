function answer() { return 6 * 7; }

function fibonacci(n) {
    let seq = [];
    for (let i = 0; i < n; i++)
        push(seq, i < 2 ? i : seq[i - 1] + seq[i - 2]);
    return seq;
}

function is_prime(n) {
    if (n < 2) return false;
    for (let d = 2; d * d <= n; d++)
        if (n % d == 0) return false;
    return true;
}

function reverse_str(s) {
    return join("", reverse(split(s, "")));
}

function is_palindrome(s) {
    return lc(s) == lc(reverse_str(s));
}

function factorial(n) {
    let acc = 1;
    for (let i = 2; i <= n; i++) acc *= i;
    return acc;
}

function bin_to_dec(bits) {
    let val = 0;
    for (let ch in split(bits, ""))
        val = val * 2 + (ch == "1" ? 1 : 0);
    return val;
}

function sort_nums(nums) {
    return sort(nums, (a, b) => a - b);
}

function gcd(a, b) {
    a = a < 0 ? -a : a; b = b < 0 ? -b : b;
    while (b != 0) { let t = a % b; a = b; b = t; }
    return a;
}

function guess_check(secret, guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

function min_max(nums) {
    let lo = nums[0], hi = nums[0];
    for (let v in nums) { if (v < lo) lo = v; if (v > hi) hi = v; }
    return [lo, hi];
}

function char_freq(s) {
    let freq = {};
    for (let ch in split(s, "")) freq[ch] = (freq[ch] ?? 0) + 1;
    return freq;
}

function c_to_f(c) { return c * 9.0 / 5.0 + 32.0; }
function f_to_c(f) { return (f - 32.0) * 5.0 / 9.0; }
function even_or_odd(n) { return (n % 2 == 0) ? "even" : "odd"; }

function calc(a, b, op) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0) return a / b;
    return 0;
}

printf("%d prime=%J pal=%J fact=%d bin=%d gcd=%d %s mm=%J c2f=%.1f %s calc=%.0f\n",
    answer(), is_prime(29), is_palindrome("radar"), factorial(5), bin_to_dec("101010"),
    gcd(42, 30), guess_check(42, 30), min_max([9, 2, 7, 4]), c_to_f(100), even_or_odd(42), calc(6, 7, "*"));
