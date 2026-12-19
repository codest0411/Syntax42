module score

fun answer: Int do return 6 * 7

fun fib(n: Int): Int do
	var a = 0; var b = 1
	for i in [0..n[ do
		var t = a + b; a = b; b = t
	end
	return a
end

fun is_prime(n: Int): Bool do
	if n < 2 then return false
	var d = 2
	while d * d <= n do
		if n % d == 0 then return false
		d += 1
	end
	return true
end

fun reverse_str(s: String): String do return s.reversed
fun is_palindrome(s: String): Bool do return s == s.reversed

fun factorial(n: Int): Int do
	var r = 1
	for i in [2..n] do r *= i
	return r
end

fun bin_to_dec(bits: String): Int do return bits.to_b

fun sort_nums(xs: Array[Int]): Array[Int] do
	var copy = xs.clone
	default_comparator.sort(copy)
	return copy
end

fun gcd(a0, b0: Int): Int do
	var a = a0.abs; var b = b0.abs
	while b != 0 do
		var t = a % b; a = b; b = t
	end
	return a
end

fun guess_check(secret, guess: Int): String do
	if guess < secret then return "higher"
	if guess > secret then return "lower"
	return "correct"
end

fun min_max(xs: Array[Int]): Pair[Int, Int] do
	var mn = xs.first; var mx = xs.first
	for v in xs do
		if v < mn then mn = v
		if v > mx then mx = v
	end
	return new Pair[Int, Int](mn, mx)
end

fun char_freq(s: String): HashMap[Char, Int] do
	var m = new HashMap[Char, Int]
	for ch in s.chars do m[ch] = m.get_or_default(ch, 0) + 1
	return m
end

fun c_to_f(c: Float): Float do return c * 9.0 / 5.0 + 32.0
fun f_to_c(f: Float): Float do return (f - 32.0) * 5.0 / 9.0
fun is_even(n: Int): Bool do return n % 2 == 0

fun calc(a, b: Float, op: String): Float do
	if op == "+" then return a + b
	if op == "-" then return a - b
	if op == "*" then return a * b
	if op == "/" and b != 0.0 then return a / b
	return 0.0
end

var nums = [9, 3, 7, 1, 5]
var mm = min_max(nums)
print "{answer} {fib(10)} {is_prime(17)} {is_palindrome("radar")} {factorial(6)}"
print "{reverse_str("Nit")} {bin_to_dec("101010")} {sort_nums(nums)} {gcd(84, 30)}"
print "{guess_check(42, 40)} {mm.first}/{mm.second} {char_freq("nit")["i"]} {c_to_f(25.0)} {is_even(42)} {calc(6.0, 7.0, "*")}"
