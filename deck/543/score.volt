module score;

import watt.io;

fn answer() i32 { return 6 * 7; }

fn fibonacci(n: i32) i32[] {
	seq := new i32[](cast(size_t)n);
	for (i: i32 = 0; i < n; i++) {
		seq[i] = i < 2 ? i : seq[i - 1] + seq[i - 2];
	}
	return seq;
}

fn isPrime(n: i32) bool {
	if (n < 2) { return false; }
	for (d: i32 = 2; d * d <= n; d++) {
		if (n % d == 0) { return false; }
	}
	return true;
}

fn reverseStr(s: string) string {
	buf := new char[](s.length);
	for (i: size_t = 0; i < s.length; i++) {
		buf[i] = s[s.length - 1 - i];
	}
	return cast(string)buf;
}

fn isPalindrome(s: string) bool { return s == reverseStr(s); }

fn factorial(n: i32) i64 {
	acc: i64 = 1;
	for (i: i32 = 2; i <= n; i++) { acc *= i; }
	return acc;
}

fn binToDec(bits: string) i32 {
	val: i32 = 0;
	foreach (ch; bits) { val = val * 2 + (ch == '1' ? 1 : 0); }
	return val;
}

fn sortArray(nums: i32[]) i32[] {
	arr := new i32[](nums.length);
	arr[] = nums[];
	for (i: size_t = 0; i < arr.length; i++) {
		for (j: size_t = i + 1; j < arr.length; j++) {
			if (arr[j] < arr[i]) { t := arr[i]; arr[i] = arr[j]; arr[j] = t; }
		}
	}
	return arr;
}

fn gcd(a: i32, b: i32) i32 {
	x := a < 0 ? -a : a;
	y := b < 0 ? -b : b;
	while (y != 0) { t := x % y; x = y; y = t; }
	return x;
}

fn guessCheck(secret: i32, guess: i32) string {
	if (guess < secret) { return "higher"; }
	if (guess > secret) { return "lower"; }
	return "correct";
}

fn minMax(nums: i32[], out lo: i32, out hi: i32) {
	lo = nums[0]; hi = nums[0];
	foreach (v; nums) {
		if (v < lo) { lo = v; }
		if (v > hi) { hi = v; }
	}
}

fn charFreq(s: string) i32[char] {
	freq: i32[char];
	foreach (ch; s) { freq[ch] = (ch in freq) ? freq[ch] + 1 : 1; }
	return freq;
}

fn cToF(c: f64) f64 { return c * 9.0 / 5.0 + 32.0; }
fn fToC(f: f64) f64 { return (f - 32.0) * 5.0 / 9.0; }
fn evenOrOdd(n: i32) string { return n % 2 == 0 ? "even" : "odd"; }

fn calc(a: f64, b: f64, op: char) f64 {
	switch (op) {
	case '+': return a + b;
	case '-': return a - b;
	case '*': return a * b;
	case '/': return b != 0.0 ? a / b : 0.0;
	default: return 0.0;
	}
}

fn main() i32 {
	writefln("%d", answer());
	return 0;
}
