options gen2

def answer(): int { return 6 * 7; }

def fib(n: int): array<int> {
    var seq: array<int>;
    var a = 0; var b = 1;
    for (_ in range(n)) {
        seq |> push(a);
        let next = a + b; a = b; b = next;
    }
    return <- seq;
}

def is_prime(n: int): bool {
    if (n < 2) { return false; }
    var d = 2;
    while (d * d <= n) {
        if (n % d == 0) { return false; }
        d++;
    }
    return true;
}

def reverse_str(s: string): string {
    var out = "";
    var i = length(s) - 1;
    while (i >= 0) { out += slice(s, i, i + 1); i--; }
    return out;
}

def is_palindrome(s: string): bool { return s == reverse_str(s); }

def factorial(n: int): int {
    var acc = 1;
    for (i in range(2, n + 1)) { acc *= i; }
    return acc;
}

def bin_to_dec(bits: string): int {
    var v = 0;
    for (i in range(length(bits))) {
        v = v * 2 + (slice(bits, i, i + 1) == "1" ? 1 : 0);
    }
    return v;
}

def sort_nums(var arr: array<int>): array<int> {
    sort(arr);
    return <- arr;
}

def gcd(var a: int; var b: int): int {
    while (b != 0) { let t = a % b; a = b; b = t; }
    return a;
}

def guess_check(target, g: int): string {
    if (g < target) { return "higher"; }
    if (g > target) { return "lower"; }
    return "correct";
}

def min_max(arr: array<int>): tuple<int; int> {
    var mn = arr[0]; var mx = arr[0];
    for (v in arr) {
        if (v < mn) { mn = v; }
        if (v > mx) { mx = v; }
    }
    return (mn, mx);
}

def char_freq(s: string): table<string; int> {
    var freq: table<string; int>;
    for (i in range(length(s))) {
        let ch = slice(s, i, i + 1);
        freq[ch] = (freq?[ch] ?? 0) + 1;
    }
    return <- freq;
}

def c_to_f(c: double): double { return c * 9.0lf / 5.0lf + 32.0lf; }
def f_to_c(f: double): double { return (f - 32.0lf) * 5.0lf / 9.0lf; }
def even_or_odd(n: int): string { return (n % 2 == 0) ? "even" : "odd"; }

def calc(op: string; a, b: double): double {
    if (op == "+") { return a + b; }
    if (op == "-") { return a - b; }
    if (op == "*") { return a * b; }
    if (op == "/" && b != 0.0lf) { return a / b; }
    return 0.0lf;
}

[export]
def main() {
    var nums <- array<int>(9, 2, 7, 4, 1);
    let mm = min_max(nums);
    print("42={answer()} prime={is_prime(29)} pal={is_palindrome("radar")} fact={factorial(6)}\n");
    print("rev={reverse_str("hello")} bin={bin_to_dec("101010")} gcd={gcd(84, 30)} min={mm._0} max={mm._1}\n");
    print("guess={guess_check(42, 42)} f={c_to_f(100.0lf)} parity={even_or_odd(42)} calc={calc("*", 6.0lf, 7.0lf)}\n");
}
