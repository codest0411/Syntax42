module main

fn fibonacci(n int) []int {
	mut seq := []int{cap: n}
	for i in 0 .. n {
		seq << if i < 2 { i } else { seq[i - 1] + seq[i - 2] }
	}
	return seq
}

fn is_prime(n int) bool {
	if n < 2 { return false }
	for d := 2; d * d <= n; d++ {
		if n % d == 0 { return false }
	}
	return true
}

fn reverse_str(s string) string {
	return s.reverse()
}

fn is_palindrome(s string) bool {
	return s == s.reverse()
}

fn factorial(n int) i64 {
	mut res := i64(1)
	for i in 2 .. n + 1 { res *= i }
	return res
}

fn bin_to_dec(bits string) int {
	mut val := 0
	for ch in bits { val = val * 2 + if ch == `1` { 1 } else { 0 } }
	return val
}

fn sort_ints(nums []int) []int {
	mut arr := nums.clone()
	arr.sort()
	return arr
}

fn gcd(a int, b int) int {
	mut x := if a < 0 { -a } else { a }
	mut y := if b < 0 { -b } else { b }
	for y != 0 { x, y = y, x % y }
	return x
}

fn guess_check(secret int, guess int) string {
	return if guess < secret { 'higher' } else if guess > secret { 'lower' } else { 'correct' }
}

fn min_max(nums []int) (int, int) {
	mut lo, mut hi := nums[0], nums[0]
	for v in nums[1..] {
		if v < lo { lo = v }
		if v > hi { hi = v }
	}
	return lo, hi
}

fn char_freq(s string) map[string]int {
	mut counts := map[string]int{}
	for ch in s.split('') { counts[ch]++ }
	return counts
}

fn c_to_f(c f64) f64 { return c * 9.0 / 5.0 + 32.0 }
fn f_to_c(f f64) f64 { return (f - 32.0) * 5.0 / 9.0 }
fn even_or_odd(n int) string { return if n % 2 == 0 { 'even' } else { 'odd' } }

fn calc(a f64, b f64, op string) f64 {
	return match op {
		'+' { a + b }
		'-' { a - b }
		'*' { a * b }
		'/' { if b != 0.0 { a / b } else { 0.0 } }
		else { 0.0 }
	}
}

fn main() {
	println(6 * 7)
	println(fibonacci(7))
	println('${is_prime(29)} ${is_palindrome("radar")} ${factorial(5)} ${bin_to_dec("101010")}')
	lo, hi := min_max([9, 2, 7, 4])
	println('${sort_ints([5, 1, 4, 2])} gcd=${gcd(42, 30)} ${guess_check(42, 30)} min=${lo} max=${hi}')
	println('${char_freq("syntax")} C->F=${c_to_f(100)} ${even_or_odd(42)} calc=${calc(6, 7, "*")}')
}
