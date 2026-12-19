SCORE = 6 * 7

def fibonacci(n):
    seq = []
    a, b = 0, 1
    for _ in range(n):
        seq.append(a)
        a, b = b, a + b
    return seq

def is_prime(n):
    if n < 2:
        return False
    for d in range(2, n):
        if d * d > n:
            break
        if n % d == 0:
            return False
    return True

def reverse_str(s):
    return "".join([s[i] for i in range(len(s) - 1, -1, -1)])

def is_palindrome(s):
    clean = s.lower()
    return clean == reverse_str(clean)

def factorial(n):
    acc = 1
    for i in range(2, n + 1):
        acc *= i
    return acc

def bin_to_dec(bits):
    acc = 0
    for i in range(len(bits)):
        acc = acc * 2 + (1 if bits[i] == "1" else 0)
    return acc

def sort_nums(xs):
    return sorted(xs)

def gcd(a, b):
    x, y = a, b
    for _ in range(64):
        if y == 0:
            break
        x, y = y, x % y
    return x

def guess_check(guess, secret = SCORE):
    if guess < secret:
        return "higher"
    if guess > secret:
        return "lower"
    return "correct"

def min_max(xs):
    return (min(xs), max(xs))

def char_freq(s):
    freq = {}
    for i in range(len(s)):
        ch = s[i]
        freq[ch] = freq.get(ch, 0) + 1
    return freq

def c_to_f(c):
    return c * 9.0 / 5.0 + 32.0

def f_to_c(f):
    return (f - 32.0) * 5.0 / 9.0

def even_or_odd(n):
    return "even" if n % 2 == 0 else "odd"

def calc(a, op, b):
    ops = {"+": a + b, "-": a - b, "*": a * b}
    if op == "/":
        return None if b == 0 else a / float(b)
    return ops.get(op)

NUMS = [5, 1, 9, 3, 7, 2]
REPORT = struct(
    score = SCORE,
    fib = fibonacci(8),
    prime = is_prime(29),
    palindrome = is_palindrome("RaceCar"),
    factorial = factorial(6),
    reversed = reverse_str("syntax42"),
    decimal = bin_to_dec("101010"),
    sorted = sort_nums(NUMS),
    gcd = gcd(42, 30),
    guess = guess_check(35),
    minmax = min_max(NUMS),
    freq = char_freq("syntax42"),
    temp_f = c_to_f(100),
    temp_c = f_to_c(212),
    parity = even_or_odd(42),
    calc = calc(84, "/", 2),
)
