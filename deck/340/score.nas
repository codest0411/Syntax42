var answer = func() { return 6 * 7; };

var fib = func(n) {
    var a = 0; var b = 1;
    for (var i = 0; i < n; i += 1) { var t = a + b; a = b; b = t; }
    return a;
};

var is_prime = func(n) {
    if (n < 2) return 0;
    for (var d = 2; d * d <= n; d += 1) if (math.mod(n, d) == 0) return 0;
    return 1;
};

var reverse_str = func(s) {
    var out = "";
    for (var i = size(s) - 1; i >= 0; i -= 1) out ~= chr(s[i]);
    return out;
};

var is_palindrome = func(s) { return s == reverse_str(s); };

var factorial = func(n) {
    var r = 1;
    for (var i = 2; i <= n; i += 1) r *= i;
    return r;
};

var bin_to_dec = func(bits) {
    var acc = 0;
    for (var i = 0; i < size(bits); i += 1) acc = acc * 2 + (bits[i] - `0`);
    return acc;
};

var sort_vec = func(xs) { return sort(xs, func(a, b) a - b); };

var gcd = func(a, b) {
    while (b != 0) { var t = math.mod(a, b); a = b; b = t; }
    return abs(a);
};

var guess_check = func(secret, guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
};

var min_max = func(xs) {
    var mn = xs[0]; var mx = xs[0];
    foreach (var v; xs) { if (v < mn) mn = v; if (v > mx) mx = v; }
    return [mn, mx];
};

var char_freq = func(s) {
    var m = {};
    for (var i = 0; i < size(s); i += 1) {
        var ch = chr(s[i]);
        m[ch] = contains(m, ch) ? m[ch] + 1 : 1;
    }
    return m;
};

var c_to_f = func(c) c * 9.0 / 5.0 + 32.0;
var f_to_c = func(f) (f - 32.0) * 5.0 / 9.0;
var is_even = func(n) math.mod(n, 2) == 0;

var calc = func(a, b, op) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    return (op == "/" and b != 0) ? a / b : nil;
};

var nums = [9, 3, 7, 1, 5];
var mm = min_max(nums);
print(answer(), " ", fib(10), " ", is_prime(17), " ", is_palindrome("radar"), " ", factorial(6), "\n");
print(reverse_str("Nasal"), " ", bin_to_dec("101010"), " ", sort_vec(nums)[0], " ", gcd(84, 30), "\n");
print(guess_check(42, 40), " ", mm[0], "/", mm[1], " ", char_freq("nasal")["a"], " ", c_to_f(25), " ", is_even(42), " ", calc(6, 7, "*"), "\n");
