import numpy as np

def answer():
    return int(np.multiply(6, 7))

def fibonacci(n):
    mat = np.array([[1, 1], [1, 0]], dtype=np.int64)
    return int(np.linalg.matrix_power(mat, n)[0, 1])

def is_prime(n):
    if n < 2:
        return False
    divisors = np.arange(2, int(np.sqrt(n)) + 1)
    return bool(np.all(n % divisors != 0)) if divisors.size else True

def reverse_str(s):
    arr = np.array(list(s))
    return "".join(arr[::-1].tolist())

def is_palindrome(s):
    arr = np.array(list(s))
    return bool(np.array_equal(arr, arr[::-1]))

def factorial(n):
    return int(np.prod(np.arange(1, n + 1, dtype=np.int64))) if n > 0 else 1

def bin_to_dec(bits):
    digits = np.fromiter((int(c) for c in bits), dtype=np.int64)
    weights = 2 ** np.arange(digits.size - 1, -1, -1, dtype=np.int64)
    return int(np.dot(digits, weights))

def sort_array(arr):
    return np.sort(np.asarray(arr))

def gcd_val(a, b):
    return int(np.gcd(a, b))

def guess_check(secret, guess):
    return str(np.where(guess < secret, "higher", np.where(guess > secret, "lower", "correct")))

def min_max(arr):
    a = np.asarray(arr)
    return int(np.min(a)), int(np.max(a))

def char_freq(s):
    chars, counts = np.unique(np.array(list(s)), return_counts=True)
    return dict(zip(chars.tolist(), counts.tolist()))

def c_to_f(c): return np.asarray(c) * 9.0 / 5.0 + 32.0
def f_to_c(f): return (np.asarray(f) - 32.0) * 5.0 / 9.0
def is_even(n): return bool(np.mod(n, 2) == 0)

def calc(a, b, op):
    ops = {"+": np.add, "-": np.subtract, "*": np.multiply, "/": np.divide}
    return float(ops[op](a, b))

if __name__ == "__main__":
    nums = np.array([9, 3, 7, 1, 5])
    assert answer() == 42
    assert fibonacci(10) == 55
    assert is_prime(17) and not is_prime(18)
    assert is_palindrome("radar") and reverse_str("NumPy") == "yPmuN"
    assert factorial(6) == 720
    assert bin_to_dec("101010") == 42
    assert np.array_equal(sort_array(nums), np.array([1, 3, 5, 7, 9]))
    assert gcd_val(84, 30) == 6
    assert guess_check(42, 40) == "higher"
    assert min_max(nums) == (1, 9)
    assert char_freq("numpy")["n"] == 1
    assert np.isclose(c_to_f(25.0), 77.0) and np.isclose(f_to_c(77.0), 25.0)
    assert is_even(42) and calc(6, 7, "*") == 42.0
