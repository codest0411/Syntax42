local fn answer() { return 6 * 7 }

local fn fib(n) {
    local seq = {}
    local a, b = 0, 1
    for i = 1, n {
        seq[i] = a
        a, b = b, a + b
    }
    return seq
}

local fn is_prime(n) {
    if n < 2 { return false }
    local d = 2
    while d * d <= n {
        if n % d == 0 { return false }
        d += 1
    }
    return true
}

local fn reverse_str(s) { return string.reverse(s) }
local fn is_palindrome(s) { return s == string.reverse(s) }

local fn factorial(n) {
    local acc = 1
    for i = 2, n { acc *= i }
    return acc
}

local fn bin_to_dec(bits) {
    local val = 0
    for i = 1, #bits {
        val = val * 2 + (string.sub(bits, i, i) == "1" ? 1 : 0)
    }
    return val
}

local fn sort_arr(arr) {
    local copy = { table.unpack(arr) }
    table.sort(copy)
    return copy
}

local fn gcd(a, b) {
    while b != 0 { a, b = b, a % b }
    return a
}

local fn guess_check(target, g) {
    if g < target { return "higher" }
    elseif g > target { return "lower" }
    return "correct"
}

local fn min_max(arr) {
    local mn, mx = arr[1], arr[1]
    for _, v in ipairs(arr) {
        if v < mn { mn = v }
        if v > mx { mx = v }
    }
    return mn, mx
}

local fn char_freq(s) {
    local freq = {}
    for i = 1, #s {
        local ch = string.sub(s, i, i)
        freq[ch] = (freq[ch] || 0) + 1
    }
    return freq
}

local fn c_to_f(c) { return c * 9 / 5 + 32 }
local fn f_to_c(f) { return (f - 32) * 5 / 9 }
local fn even_or_odd(n) { return n % 2 == 0 ? "even" : "odd" }

local fn calc(op, a, b) {
    match op {
        "+" => { return a + b }
        "-" => { return a - b }
        "*" => { return a * b }
        "/" => { return b != 0 ? a / b : nil }
    }
}

local mn, mx = min_max({9, 2, 7, 4, 1})
print(answer(), is_prime(29), is_palindrome("radar"), factorial(6), reverse_str("hello"))
print(bin_to_dec("101010"), gcd(84, 30), guess_check(42, 42), mn, mx, c_to_f(100), even_or_odd(42), calc("*", 6, 7))
