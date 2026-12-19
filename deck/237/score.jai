#import "Basic";

multiply :: (a: int, b: int) -> int {
    return a * b;
}

fibonacci :: (n: int) -> [..] int {
    out: [..] int;
    a, b := 0, 1;
    for 0..n-1 {
        array_add(*out, a);
        next := a + b;
        a = b;
        b = next;
    }
    return out;
}

is_prime :: (n: int) -> bool {
    if n < 2 return false;
    d := 2;
    while d * d <= n {
        if n % d == 0 return false;
        d += 1;
    }
    return true;
}

reverse_str :: (s: string) -> string {
    buf := NewArray(s.count, u8);
    for i: 0..s.count-1 {
        buf[i] = s[s.count - 1 - i];
    }
    return cast(string) buf;
}

is_palindrome :: (s: string) -> bool {
    for i: 0..(s.count / 2)-1 {
        if s[i] != s[s.count - 1 - i] return false;
    }
    return true;
}

factorial :: (n: int) -> s64 {
    res: s64 = 1;
    for i: 2..n res *= i;
    return res;
}

bin_to_dec :: (bits: string) -> int {
    acc := 0;
    for i: 0..bits.count-1 {
        acc = acc * 2 + (bits[i] - #char "0");
    }
    return acc;
}

sort_slice :: (arr: [] int) {
    for i: 1..arr.count-1 {
        key := arr[i];
        j := i - 1;
        while j >= 0 && arr[j] > key {
            arr[j + 1] = arr[j];
            j -= 1;
        }
        arr[j + 1] = key;
    }
}

gcd :: (a: int, b: int) -> int {
    x, y := a, b;
    while y != 0 {
        t := x % y;
        x = y;
        y = t;
    }
    return x;
}

guess_check :: (target: int, guess: int) -> string {
    if guess < target return "higher";
    if guess > target return "lower";
    return "correct";
}

min_max :: (arr: [] int) -> (int, int) {
    mn, mx := arr[0], arr[0];
    for i: 1..arr.count-1 {
        if arr[i] < mn mn = arr[i];
        if arr[i] > mx mx = arr[i];
    }
    return mn, mx;
}

char_freq :: (s: string) -> [256] int {
    counts: [256] int;
    for i: 0..s.count-1 counts[s[i]] += 1;
    return counts;
}

c_to_f :: (c: float64) -> float64 { return c * 9.0 / 5.0 + 32.0; }
f_to_c :: (f: float64) -> float64 { return (f - 32.0) * 5.0 / 9.0; }
even_or_odd :: (n: int) -> string { return ifx n % 2 == 0 then "even" else "odd"; }

calc :: (a: float64, op: u8, b: float64) -> float64 {
    if op == #char "+" return a + b;
    if op == #char "-" return a - b;
    if op == #char "*" return a * b;
    if op == #char "/" && b != 0.0 return a / b;
    return 0.0;
}

main :: () {
    nums := int.[5, 1, 4, 2, 8];
    sort_slice(nums);
    mn, mx := min_max(nums);
    print("mul=% prime=% pal=% fact=%\n", multiply(6, 7), is_prime(17), is_palindrome("racecar"), factorial(6));
    print("rev=% bin=% gcd=% guess=%\n", reverse_str("syntax"), bin_to_dec("101010"), gcd(42, 18), guess_check(42, 30));
    print("min=% max=% temp=% parity=% calc=%\n", mn, mx, c_to_f(100), even_or_odd(42), calc(6, #char "*", 7));
}
