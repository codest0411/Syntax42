from collections import Counter


def fib(n: int) -> int:
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    d = 2
    while d * d <= n:
        if n % d == 0:
            return False
        d += 1
    return True


def reverse_str(s: str) -> str:
    return s[::-1]


def is_palindrome(s: str) -> bool:
    return s == s[::-1]


def factorial(n: int) -> int:
    res = 1
    for i in range(2, n + 1):
        res *= i
    return res


def bin_to_dec(bits: str) -> int:
    return int(bits, 2)


def sort_nums(xs: list[int]) -> list[int]:
    return sorted(xs)


def gcd(a: int, b: int) -> int:
    while b:
        a, b = b, a % b
    return a


def guess_check(guess: int, target: int) -> str:
    return "higher" if guess < target else ("lower" if guess > target else "correct")


def min_max(xs: list[int]) -> tuple[int, int]:
    return min(xs), max(xs)


def char_freq(s: str) -> dict[str, int]:
    return dict(Counter(s))


def c_to_f(c: float) -> float:
    return c * 9 / 5 + 32


def f_to_c(f: float) -> float:
    return (f - 32) * 5 / 9


def even_or_odd(n: int) -> str:
    return "even" if n % 2 == 0 else "odd"


def calc(a: float, b: float, op: str) -> float:
    match op:
        case "+": return a + b
        case "-": return a - b
        case "*": return a * b
        case "/": return a / b
    raise ValueError(f"Unknown operator: {op}")


if __name__ == "__main__":
    nums = [9, 2, 7, 4, 1]
    print(f"score={6 * 7} fib={fib(10)} prime={is_prime(29)} pal={is_palindrome('radar')}")
    print(f"fact={factorial(6)} rev={reverse_str('python')} bin={bin_to_dec('101010')} sorted={sort_nums(nums)}")
    print(f"gcd={gcd(48, 18)} guess={guess_check(40, 42)} minmax={min_max(nums)}")
    print(f"freq={char_freq('syntax42')} c2f={c_to_f(100)} f2c={f_to_c(212)} parity={even_or_odd(42)} calc={calc(21, 2, '*')}")
