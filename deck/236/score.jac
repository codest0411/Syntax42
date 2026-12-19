"""Syntax42 - Jac."""

def multiply(a: int, b: int) -> int {
    return a * b;
}

def fibonacci(n: int) -> list[int] {
    out: list[int] = [];
    a = 0;
    b = 1;
    for i in range(n) {
        out.append(a);
        (a, b) = (b, a + b);
    }
    return out;
}

def is_prime(n: int) -> bool {
    if n < 2 {
        return False;
    }
    d = 2;
    while d * d <= n {
        if n % d == 0 {
            return False;
        }
        d += 1;
    }
    return True;
}

def rev_str(s: str) -> str {
    return s[::-1];
}

def is_palindrome(s: str) -> bool {
    lower = s.lower();
    return lower == lower[::-1];
}

def factorial(n: int) -> int {
    res = 1;
    for i in range(2, n + 1) {
        res *= i;
    }
    return res;
}

def bin_to_dec(bits: str) -> int {
    acc = 0;
    for ch in bits {
        acc = acc * 2 + (1 if ch == "1" else 0);
    }
    return acc;
}

def sort_nums(xs: list[int]) -> list[int] {
    arr = xs.copy();
    for i in range(1, len(arr)) {
        key = arr[i];
        j = i - 1;
        while j >= 0 and arr[j] > key {
            arr[j + 1] = arr[j];
            j -= 1;
        }
        arr[j + 1] = key;
    }
    return arr;
}

def gcd(a: int, b: int) -> int {
    while b != 0 {
        (a, b) = (b, a % b);
    }
    return a;
}

def guess_check(target: int, guess: int) -> str {
    if guess < target {
        return "higher";
    } elif guess > target {
        return "lower";
    }
    return "correct";
}

def min_max(xs: list[int]) -> tuple[int, int] {
    return (min(xs), max(xs));
}

def char_freq(s: str) -> dict[str, int] {
    counts: dict[str, int] = {};
    for ch in s {
        counts[ch] = counts.get(ch, 0) + 1;
    }
    return counts;
}

def c_to_f(c: float) -> float { return c * 9.0 / 5.0 + 32.0; }
def f_to_c(f: float) -> float { return (f - 32.0) * 5.0 / 9.0; }
def even_or_odd(n: int) -> str { return "even" if n % 2 == 0 else "odd"; }

def calc(a: float, op: str, b: float) -> float {
    if op == "+" { return a + b; }
    elif op == "-" { return a - b; }
    elif op == "*" { return a * b; }
    elif op == "/" and b != 0 { return a / b; }
    return 0.0;
}

with entry {
    print(multiply(6, 7));
    print(fibonacci(7));
    print(is_prime(17), is_palindrome("racecar"), factorial(6));
    print(rev_str("syntax"), bin_to_dec("101010"), sort_nums([5, 1, 4, 2, 8]));
    print(gcd(42, 18), guess_check(42, 30), min_max([9, 2, 7, 4]));
    print(char_freq("banana"), c_to_f(100.0), f_to_c(212.0), even_or_odd(42), calc(6.0, "*", 7.0));
}
