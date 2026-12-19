function syntax42_answer() {
    return 6 * 7;
}

function fibonacci(n) {
    var seq = array_create(n, 0);
    var a = 0, b = 1;
    for (var i = 0; i < n; i++) {
        seq[i] = a;
        var nxt = a + b;
        a = b;
        b = nxt;
    }
    return seq;
}

function is_prime(n) {
    if (n < 2) return false;
    for (var d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

function reverse_str(s) {
    var out = "";
    for (var i = string_length(s); i >= 1; i--) {
        out += string_char_at(s, i);
    }
    return out;
}

function is_palindrome(s) {
    return s == reverse_str(s);
}

function factorial(n) {
    var acc = 1;
    for (var i = 2; i <= n; i++) acc *= i;
    return acc;
}

function bin_to_dec(bits) {
    var acc = 0;
    for (var i = 1; i <= string_length(bits); i++) {
        acc = acc * 2 + (string_char_at(bits, i) == "1" ? 1 : 0);
    }
    return acc;
}

function sort_nums(arr) {
    var copy = [];
    array_copy(copy, 0, arr, 0, array_length(arr));
    array_sort(copy, true);
    return copy;
}

function gcd(a, b) {
    while (b != 0) {
        var t = a % b;
        a = b;
        b = t;
    }
    return a;
}

function guess_check(secret, guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

function min_max(arr) {
    var lo = arr[0], hi = arr[0];
    for (var i = 1; i < array_length(arr); i++) {
        lo = min(lo, arr[i]);
        hi = max(hi, arr[i]);
    }
    return [lo, hi];
}

function char_freq(s) {
    var counts = {};
    for (var i = 1; i <= string_length(s); i++) {
        var ch = string_char_at(s, i);
        counts[$ ch] = variable_struct_exists(counts, ch) ? counts[$ ch] + 1 : 1;
    }
    return counts;
}

function c_to_f(c) { return c * 9.0 / 5.0 + 32.0; }
function f_to_c(f) { return (f - 32.0) * 5.0 / 9.0; }
function even_or_odd(n) { return (n % 2 == 0) ? "even" : "odd"; }

function calc(op, a, b) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b != 0 ? a / b : 0;
        default: return 0;
    }
}

show_debug_message("Syntax42=" + string(syntax42_answer()));
