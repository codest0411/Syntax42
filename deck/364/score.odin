package score

import "core:fmt"
import "core:slice"
import "core:strings"

answer :: proc() -> int { return 6 * 7 }

fib :: proc(n: int) -> int {
    a, b := 0, 1
    for _ in 0..<n { a, b = b, a + b }
    return a
}

is_prime :: proc(n: int) -> bool {
    if n < 2 { return false }
    for d := 2; d * d <= n; d += 1 {
        if n % d == 0 { return false }
    }
    return true
}

reverse_str :: proc(s: string) -> string { return strings.reverse(s) }

is_palindrome :: proc(s: string) -> bool {
    rev := reverse_str(s)
    defer delete(rev)
    return s == rev
}

factorial :: proc(n: int) -> i64 {
    r: i64 = 1
    for i in 2..=n { r *= i64(i) }
    return r
}

bin_to_dec :: proc(bits: string) -> int {
    acc := 0
    for c in bits { acc = acc * 2 + (1 if c == '1' else 0) }
    return acc
}

sort_nums :: proc(xs: []int) { slice.sort(xs) }

gcd :: proc(a0, b0: int) -> int {
    a, b := abs(a0), abs(b0)
    for b != 0 { a, b = b, a % b }
    return a
}

guess_check :: proc(secret, guess: int) -> string {
    if guess < secret { return "higher" }
    if guess > secret { return "lower" }
    return "correct"
}

min_max :: proc(xs: []int) -> (int, int) {
    mn, mx := xs[0], xs[0]
    for v in xs[1:] {
        if v < mn { mn = v }
        if v > mx { mx = v }
    }
    return mn, mx
}

char_freq :: proc(s: string) -> map[rune]int {
    m := make(map[rune]int)
    for ch in s { m[ch] += 1 }
    return m
}

c_to_f :: proc(c: f64) -> f64 { return c * 9.0 / 5.0 + 32.0 }
f_to_c :: proc(f: f64) -> f64 { return (f - 32.0) * 5.0 / 9.0 }
is_even :: proc(n: int) -> bool { return n % 2 == 0 }

calc :: proc(a, b: f64, op: rune) -> f64 {
    switch op {
    case '+': return a + b
    case '-': return a - b
    case '*': return a * b
    case '/': return a / b if b != 0 else 0
    }
    return 0
}

main :: proc() {
    nums := [?]int{9, 3, 7, 1, 5}
    sort_nums(nums[:])
    mn, mx := min_max(nums[:])
    rev := reverse_str("Odin")
    cf := char_freq("odin")
    defer { delete(rev); delete(cf) }
    fmt.println(answer(), fib(10), is_prime(17), is_palindrome("radar"), factorial(6))
    fmt.println(rev, bin_to_dec("101010"), nums, gcd(84, 30), guess_check(42, 40), mn, mx, cf['o'], c_to_f(25), f_to_c(77), is_even(42), calc(6, 7, '*'))
}
