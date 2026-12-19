version 18
clear all

local score = 6 * 7
display "score = " `score'

mata:
real rowvector fib_seq(real scalar n) {
    real rowvector seq
    real scalar a, b, nxt, i
    seq = J(1, n, 0)
    a = 0; b = 1
    for (i = 1; i <= n; i++) {
        seq[i] = a
        nxt = a + b
        a = b
        b = nxt
    }
    return(seq)
}

real scalar is_prime(real scalar n) {
    real scalar d
    if (n < 2) return(0)
    for (d = 2; d * d <= n; d++) {
        if (mod(n, d) == 0) return(0)
    }
    return(1)
}

string scalar reverse_str(string scalar s) {
    return(strreverse(s))
}

real scalar is_palindrome(string scalar s) {
    string scalar clean
    clean = strlower(s)
    return(clean == strreverse(clean))
}

real scalar fact_num(real scalar n) {
    real scalar acc, i
    acc = 1
    for (i = 2; i <= n; i++) acc = acc * i
    return(acc)
}

real scalar bin_to_dec(string scalar bits) {
    real scalar acc, i
    acc = 0
    for (i = 1; i <= strlen(bits); i++) {
        acc = acc * 2 + (substr(bits, i, 1) == "1")
    }
    return(acc)
}

real scalar gcd_num(real scalar a, real scalar b) {
    real scalar t
    while (b != 0) {
        t = mod(a, b)
        a = b
        b = t
    }
    return(a)
}

string scalar guess_check(real scalar guess, real scalar secret) {
    if (guess < secret) return("higher")
    if (guess > secret) return("lower")
    return("correct")
}

real scalar calc_op(real scalar a, string scalar op, real scalar b) {
    if (op == "+") return(a + b)
    if (op == "-") return(a - b)
    if (op == "*") return(a * b)
    if (op == "/" & b != 0) return(a / b)
    return(.)
}

nums = (5, 1, 9, 3, 7, 2)
fib_seq(8)
is_prime(29)
is_palindrome("RaceCar")
fact_num(6)
reverse_str("syntax42")
bin_to_dec("101010")
sort(nums', 1)'
gcd_num(42, 30)
guess_check(35, 42)
minmax(nums)
100 * 9 / 5 + 32
mod(42, 2) == 0 ? "even" : "odd"
calc_op(84, "/", 2)
end
