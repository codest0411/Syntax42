score = Integer(6) * Integer(7)

def fib_seq(n):
    return [fibonacci(i) for i in range(n)]

def check_prime(n):
    return is_prime(Integer(n))

def reverse_str(s):
    return s[::-1]

def is_pal(s):
    clean = s.lower()
    return clean == clean[::-1]

def fact_val(n):
    return factorial(Integer(n))

def bin_to_dec(bits):
    return ZZ(bits, 2)

def sort_nums(xs):
    return sorted(xs)

def gcd_val(a, b):
    return gcd(Integer(a), Integer(b))

def guess_check(guess, secret=42):
    if guess < secret:
        return "higher"
    if guess > secret:
        return "lower"
    return "correct"

def min_max(xs):
    return (min(xs), max(xs))

def char_freq(s):
    freq = {}
    for ch in s:
        freq[ch] = freq.get(ch, 0) + 1
    return freq

def c_to_f(c):
    return QQ(c) * 9 / 5 + 32

def f_to_c(f):
    return (QQ(f) - 32) * 5 / 9

def even_or_odd(n):
    return "even" if n % 2 == 0 else "odd"

def calc(a, op, b):
    if op == "+": return a + b
    if op == "-": return a - b
    if op == "*": return a * b
    if op == "/": return None if b == 0 else QQ(a) / QQ(b)
    return None

nums = [5, 1, 9, 3, 7, 2]
print(score, fib_seq(8), check_prime(29), is_pal("RaceCar"), fact_val(6))
print(reverse_str("syntax42"), bin_to_dec("101010"), sort_nums(nums), gcd_val(42, 30))
print(guess_check(35), min_max(nums), char_freq("syntax42"))
print(c_to_f(100), f_to_c(212), even_or_odd(42), calc(84, "/", 2))
