extends Node

const ANSWER: int = 6 * 7

func fibonacci(n: int) -> Array[int]:
	var seq: Array[int] = []
	var a: int = 0
	var b: int = 1
	for i in range(n):
		seq.append(a)
		var nxt := a + b
		a = b
		b = nxt
	return seq

func is_prime(n: int) -> bool:
	if n < 2:
		return false
	var d: int = 2
	while d * d <= n:
		if n % d == 0:
			return false
		d += 1
	return true

func reverse_str(s: String) -> String:
	var out := ""
	for i in range(s.length() - 1, -1, -1):
		out += s[i]
	return out

func is_palindrome(s: String) -> bool:
	return s == reverse_str(s)

func factorial(n: int) -> int:
	var acc: int = 1
	for i in range(2, n + 1):
		acc *= i
	return acc

func bin_to_dec(bits: String) -> int:
	var acc: int = 0
	for i in range(bits.length()):
		acc = acc * 2 + (1 if bits[i] == "1" else 0)
	return acc

func sort_nums(arr: Array[int]) -> Array[int]:
	var copy := arr.duplicate()
	copy.sort()
	return copy

func gcd(a: int, b: int) -> int:
	while b != 0:
		var t := a % b
		a = b
		b = t
	return a

func guess_check(secret: int, guess: int) -> String:
	if guess < secret:
		return "higher"
	elif guess > secret:
		return "lower"
	return "correct"

func min_max(arr: Array[int]) -> Vector2i:
	return Vector2i(arr.min(), arr.max())

func char_freq(s: String) -> Dictionary:
	var counts: Dictionary = {}
	for i in range(s.length()):
		var ch := s[i]
		counts[ch] = counts.get(ch, 0) + 1
	return counts

func c_to_f(c: float) -> float: return c * 9.0 / 5.0 + 32.0
func f_to_c(f: float) -> float: return (f - 32.0) * 5.0 / 9.0
func even_or_odd(n: int) -> String: return "even" if n % 2 == 0 else "odd"

func calc(op: String, a: float, b: float) -> float:
	match op:
		"+": return a + b
		"-": return a - b
		"*": return a * b
		"/": return a / b if b != 0.0 else 0.0
		_: return 0.0

func _ready() -> void:
	print("Answer=", ANSWER, " Fib=", fibonacci(8), " Even=", even_or_odd(ANSWER))
