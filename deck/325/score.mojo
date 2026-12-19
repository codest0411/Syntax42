from collections import Dict

fn answer() -> Int:
    return 6 * 7

fn fibonacci(n: Int) -> Int:
    var a = 0
    var b = 1
    for _ in range(n):
        var nxt = a + b
        a = b
        b = nxt
    return a

fn is_prime(n: Int) -> Bool:
    if n < 2:
        return False
    var d = 2
    while d * d <= n:
        if n % d == 0:
            return False
        d += 1
    return True

fn reverse_str(s: String) -> String:
    var out = String("")
    for i in range(len(s) - 1, -1, -1):
        out += s[i]
    return out

fn is_palindrome(s: String) -> Bool:
    return s == reverse_str(s)

fn factorial(n: Int) -> Int:
    var acc = 1
    for i in range(2, n + 1):
        acc *= i
    return acc

fn bin_to_dec(bits: String) -> Int:
    var acc = 0
    for i in range(len(bits)):
        acc = acc * 2 + (1 if bits[i] == "1" else 0)
    return acc

fn sort_list(mut xs: List[Int]):
    for i in range(len(xs)):
        for j in range(0, len(xs) - 1 - i):
            if xs[j] > xs[j + 1]:
                var tmp = xs[j]
                xs[j] = xs[j + 1]
                xs[j + 1] = tmp

fn gcd(a0: Int, b0: Int) -> Int:
    var a = abs(a0)
    var b = abs(b0)
    while b != 0:
        var t = a % b
        a = b
        b = t
    return a

fn guess_check(secret: Int, guess: Int) -> String:
    if guess < secret:
        return "higher"
    if guess > secret:
        return "lower"
    return "correct"

fn min_max(xs: List[Int]) -> Tuple[Int, Int]:
    var mn = xs[0]
    var mx = xs[0]
    for i in range(1, len(xs)):
        if xs[i] < mn: mn = xs[i]
        if xs[i] > mx: mx = xs[i]
    return (mn, mx)

fn char_freq(s: String) -> Dict[String, Int]:
    var freq = Dict[String, Int]()
    for i in range(len(s)):
        var ch = String(s[i])
        freq[ch] = freq.get(ch, 0) + 1
    return freq

fn c_to_f(c: Float64) -> Float64: return c * 9.0 / 5.0 + 32.0
fn f_to_c(f: Float64) -> Float64: return (f - 32.0) * 5.0 / 9.0
fn is_even(n: Int) -> Bool: return n % 2 == 0

fn calc(a: Float64, b: Float64, op: String) -> Float64:
    if op == "+": return a + b
    if op == "-": return a - b
    if op == "*": return a * b
    return a / b if (op == "/" and b != 0.0) else 0.0

def main():
    var xs = List[Int](9, 3, 7, 1, 5)
    sort_list(xs)
    var mm = min_max(xs)
    var cf = char_freq("mojo")
    print(answer(), fibonacci(10), is_prime(17), is_palindrome("radar"), factorial(6))
    print(reverse_str("Mojo"), bin_to_dec("101010"), gcd(84, 30), guess_check(42, 40))
    print(mm[0], mm[1], cf.get("o", 0), c_to_f(25.0), f_to_c(77.0), is_even(42), calc(6.0, 7.0, "*"))
