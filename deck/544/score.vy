# pragma version ^0.4.0

SCORE: constant(uint256) = 6 * 7

@external
@pure
def fibonacci(n: uint256) -> uint256:
    a: uint256 = 0
    b: uint256 = 1
    if n == 0:
        return 0
    for i: uint256 in range(1, 64):
        if i >= n:
            break
        nxt: uint256 = a + b
        a = b
        b = nxt
    return b

@external
@pure
def is_prime(n: uint256) -> bool:
    if n < 2:
        return False
    for d: uint256 in range(2, 1000):
        if d * d > n:
            break
        if n % d == 0:
            return False
    return True

@external
@pure
def factorial(n: uint256) -> uint256:
    acc: uint256 = 1
    for i: uint256 in range(2, 21):
        if i > n:
            break
        acc *= i
    return acc

@external
@pure
def gcd(a: uint256, b: uint256) -> uint256:
    x: uint256 = a
    y: uint256 = b
    for _: uint256 in range(64):
        if y == 0:
            break
        t: uint256 = x % y
        x = y
        y = t
    return x

@external
@pure
def guess_check(secret: uint256, guess: uint256) -> String[16]:
    if guess < secret:
        return "higher"
    if guess > secret:
        return "lower"
    return "correct"

@external
@pure
def min_max(nums: uint256[5]) -> (uint256, uint256):
    lo: uint256 = nums[0]
    hi: uint256 = nums[0]
    for v: uint256 in nums:
        if v < lo:
            lo = v
        if v > hi:
            hi = v
    return lo, hi

@external
@pure
def c_to_f(c: int256) -> int256:
    return (c * 9) // 5 + 32

@external
@pure
def even_or_odd(n: uint256) -> String[8]:
    return "even" if n % 2 == 0 else "odd"

@external
@pure
def calc(a: uint256, b: uint256, op: String[1]) -> uint256:
    if op == "+":
        return a + b
    if op == "-":
        return a - b
    if op == "*":
        return a * b
    if op == "/" and b != 0:
        return a // b
    return 0
