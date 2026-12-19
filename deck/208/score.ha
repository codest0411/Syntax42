use fmt;
use sort;
use strings;

fn answer() int = 6 * 7;

fn fibonacci(n: size) []int = {
	let seq: []int = alloc([], n);
	let a = 0, b = 1;
	for (let i = 0z; i < n; i += 1) {
		append(seq, a);
		let nxt = a + b;
		a = b;
		b = nxt;
	};
	return seq;
};

fn is_prime(n: int) bool = {
	if (n < 2) return false;
	for (let d = 2; d * d <= n; d += 1) {
		if (n % d == 0) return false;
	};
	return true;
};

fn reverse_str(s: str) str = {
	let bytes = strings::toutf8(s);
	let out: []u8 = alloc([], len(bytes));
	for (let i = len(bytes); i > 0; i -= 1) append(out, bytes[i - 1]);
	return strings::fromutf8(out)!;
};

fn is_palindrome(s: str) bool = {
	let r = reverse_str(s);
	defer free(r);
	return s == r;
};

fn factorial(n: int) int = {
	let acc = 1;
	for (let i = 2; i <= n; i += 1) acc *= i;
	return acc;
};

fn bin_to_dec(bits: str) int = {
	let acc = 0;
	for (let b .. strings::toutf8(bits)) acc = acc * 2 + (if (b == '1') 1 else 0);
	return acc;
};

fn sort_nums(xs: []int) void = {
	sort::sort(xs, size(int), &fn(a: const *opaque, b: const *opaque) int = {
		const x = *(a: *int), y = *(b: *int);
		return if (x < y) -1 else if (x > y) 1 else 0;
	});
};

fn gcd(a_in: int, b_in: int) int = {
	let a = a_in, b = b_in;
	for (b != 0) { let t = a % b; a = b; b = t; };
	return a;
};

fn guess_check(secret: int, guess: int) str =
	if (guess < secret) "higher" else if (guess > secret) "lower" else "correct";

fn min_max(xs: []int) (int, int) = {
	let lo = xs[0], hi = xs[0];
	for (let v .. xs[1..]) { if (v < lo) lo = v; if (v > hi) hi = v; };
	return (lo, hi);
};

fn char_freq(s: str) [256]int = {
	let counts: [256]int = [0...];
	for (let b .. strings::toutf8(s)) counts[b] += 1;
	return counts;
};

fn c_to_f(c: f64) f64 = c * 9.0 / 5.0 + 32.0;
fn f_to_c(f: f64) f64 = (f - 32.0) * 5.0 / 9.0;
fn even_or_odd(n: int) str = if (n % 2 == 0) "even" else "odd";

fn calc(op: rune, a: f64, b: f64) f64 = match (op) {
	case '+' => yield a + b;
	case '-' => yield a - b;
	case '*' => yield a * b;
	case '/' => yield if (b != 0.0) a / b else 0.0;
	case => yield 0.0;
};

export fn main() void = {
	let arr = [42, 7, 19, 3, 25];
	sort_nums(arr);
	const (lo, hi) = min_max(arr);
	fmt::printfln("Answer={} Min={} Max={} GCD={}", answer(), lo, hi, gcd(84, 30))!;
};
