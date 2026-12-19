package syntax42

import rego.v1

answer := 6 * 7

fib(n) := res if {
	res := _fib_list(n)[n]
}

_fib_list(0) := [0]
_fib_list(1) := [0, 1]
_fib_list(n) := arr if {
	n > 1
	prev := _fib_list(n - 1)
	arr := array.concat(prev, [prev[n - 1] + prev[n - 2]])
}

is_prime(n) if {
	n >= 2
	every d in numbers.range(2, n - 1) {
		n % d != 0
	}
}

reverse_str(s) := concat("", [c |
	some i
	chars := split(s, "")
	c := chars[(count(chars) - 1) - i]
	i in numbers.range(0, count(chars) - 1)
])

is_palindrome(s) if s == reverse_str(s)

factorial(0) := 1
factorial(n) := n * factorial(n - 1) if n > 0

bin_to_dec(bits) := sum([bit * (2 ^ ((count(chars) - 1) - i)) |
	chars := split(bits, "")
	some i, ch in chars
	bit := to_number(ch)
])

sort_nums(xs) := sort(xs)

gcd(a, 0) := abs(a)
gcd(a, b) := gcd(b, a % b) if b != 0

guess_check(secret, guess) := "higher" if guess < secret
guess_check(secret, guess) := "lower" if guess > secret
guess_check(secret, guess) := "correct" if guess == secret

min_max(xs) := {"min": min(xs), "max": max(xs)}

char_freq(s) := {ch: count([c | some c in split(s, ""); c == ch]) | some ch in split(s, "")}

c_to_f(c) := (c * 9.0) / 5.0 + 32.0
f_to_c(f) := ((f - 32.0) * 5.0) / 9.0
is_even(n) if n % 2 == 0

calc(a, b, "+") := a + b
calc(a, b, "-") := a - b
calc(a, b, "*") := a * b
calc(a, b, "/") := a / b if b != 0

default allow := false

allow if {
	answer == 42
	is_prime(17)
	is_even(42)
	guess_check(42, 42) == "correct"
}
