# cython: language_level=3

cpdef int answer():
    return 6 * 7

cpdef list fib(int n):
    cdef list seq = []
    cdef int a = 0, b = 1, i, t
    for i in range(n):
        seq.append(a)
        t = a + b
        a = b
        b = t
    return seq

cpdef bint is_prime(int n):
    cdef int d = 2
    if n < 2:
        return False
    while d * d <= n:
        if n % d == 0:
            return False
        d += 1
    return True

cpdef str reverse_str(str s):
    return s[::-1]

cpdef bint is_palindrome(str s):
    return s == s[::-1]

cpdef long long factorial(int n):
    cdef long long acc = 1
    cdef int i
    for i in range(2, n + 1):
        acc *= i
    return acc

cpdef int bin_to_dec(str bits):
    cdef int val = 0
    cdef str ch
    for ch in bits:
        val = val * 2 + (1 if ch == "1" else 0)
    return val

cpdef list sort_nums(list arr):
    return sorted(arr)

cpdef int gcd(int a, int b):
    cdef int t
    while b != 0:
        t = a % b
        a = b
        b = t
    return a

cpdef str guess_check(int target, int g):
    if g < target:
        return "higher"
    elif g > target:
        return "lower"
    return "correct"

cpdef tuple min_max(list arr):
    return (min(arr), max(arr))

cpdef dict char_freq(str s):
    cdef dict freq = {}
    cdef str ch
    for ch in s:
        freq[ch] = freq.get(ch, 0) + 1
    return freq

cpdef double c_to_f(double c): return c * 9.0 / 5.0 + 32.0
cpdef double f_to_c(double f): return (f - 32.0) * 5.0 / 9.0
cpdef str even_or_odd(int n): return "even" if n % 2 == 0 else "odd"

cpdef double calc(str op, double a, double b):
    if op == "+": return a + b
    if op == "-": return a - b
    if op == "*": return a * b
    if op == "/" and b != 0.0: return a / b
    return 0.0
