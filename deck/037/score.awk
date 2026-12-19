function answer42() {
    return 6 * 7
}

function fibonacci(n,    i, a, b, nxt, out) {
    a = 0; b = 1; out = ""
    for (i = 0; i < n; i++) {
        out = (i == 0 ? a : out "," a)
        nxt = a + b; a = b; b = nxt
    }
    return out
}

function is_prime(n,    d) {
    if (n < 2) return 0
    for (d = 2; d * d <= n; d++) {
        if (n % d == 0) return 0
    }
    return 1
}

function reverse_str(s,    i, out) {
    out = ""
    for (i = length(s); i >= 1; i--) out = out substr(s, i, 1)
    return out
}

function is_palindrome(s,    low) {
    low = tolower(s)
    return low == reverse_str(low)
}

function factorial(n,    i, acc) {
    acc = 1
    for (i = 2; i <= n; i++) acc *= i
    return acc
}

function bin_to_dec(bits,    i, val) {
    val = 0
    for (i = 1; i <= length(bits); i++) {
        val = val * 2 + (substr(bits, i, 1) == "1" ? 1 : 0)
    }
    return val
}

function sort_array(arr, n,    i, j, tmp) {
    for (i = 1; i <= n; i++) {
        for (j = 1; j <= n - i; j++) {
            if (arr[j] > arr[j + 1]) {
                tmp = arr[j]; arr[j] = arr[j + 1]; arr[j + 1] = tmp
            }
        }
    }
}

function gcd(a, b,    t) {
    while (b != 0) { t = a % b; a = b; b = t }
    return a
}

function guess_check(guess, target) {
    if (guess < target) return "higher"
    if (guess > target) return "lower"
    return "correct"
}

function array_minmax(arr, n, bounds,    i) {
    bounds["min"] = arr[1]; bounds["max"] = arr[1]
    for (i = 2; i <= n; i++) {
        if (arr[i] < bounds["min"]) bounds["min"] = arr[i]
        if (arr[i] > bounds["max"]) bounds["max"] = arr[i]
    }
}

function char_freq(s, counts,    i, ch) {
    delete counts
    for (i = 1; i <= length(s); i++) {
        ch = substr(s, i, 1)
        counts[ch]++
    }
}

function c_to_f(c) { return (c * 9 / 5) + 32 }
function even_or_odd(n) { return (n % 2 == 0) ? "even" : "odd" }

function calc(a, b, op) {
    if (op == "+") return a + b
    if (op == "-") return a - b
    if (op == "*") return a * b
    if (op == "/" && b != 0) return a / b
    return 0
}

BEGIN {
    n = split("42 7 19 3 25", nums, " ")
    array_minmax(nums, n, mm)
    sort_array(nums, n)
    char_freq("banana", cf)
    printf "42=%d fib=%s prime=%d pal=%d fact=%d rev=%s bin=%d\n",
        answer42(), fibonacci(8), is_prime(17), is_palindrome("Racecar"),
        factorial(6), reverse_str("syntax"), bin_to_dec("101010")
    printf "sorted=%d,%d,%d,%d,%d gcd=%d guess=%s min=%d max=%d a=%d temp=%g %s calc=%g\n",
        nums[1], nums[2], nums[3], nums[4], nums[5], gcd(42, 30),
        guess_check(30, 42), mm["min"], mm["max"], cf["a"],
        c_to_f(25), even_or_odd(42), calc(6, 7, "*")
}
