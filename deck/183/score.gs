[indent=4]

def answer(): int
    return 6 * 7

def fibonacci(n: int): array of int
    var seq = new array of int[n]
    var a = 0
    var b = 1
    for var i = 0; i < n; i++
        seq[i] = a
        var nxt = a + b
        a = b
        b = nxt
    return seq

def is_prime(n: int): bool
    if n < 2
        return false
    var d = 2
    while d * d <= n
        if n % d == 0
            return false
        d++
    return true

def reverse_str(s: string): string
    var out = ""
    for var i = s.length - 1; i >= 0; i--
        out += s[i].to_string()
    return out

def is_palindrome(s: string): bool
    return s == reverse_str(s)

def factorial(n: int): int
    var acc = 1
    for var i = 2; i <= n; i++
        acc *= i
    return acc

def bin_to_dec(bits: string): int
    var acc = 0
    for var i = 0; i < bits.length; i++
        acc = acc * 2 + (bits[i] == '1' ? 1 : 0)
    return acc

def sort_nums(arr: array of int)
    for var i = 0; i < arr.length - 1; i++
        for var j = i + 1; j < arr.length; j++
            if arr[j] < arr[i]
                var t = arr[i]
                arr[i] = arr[j]
                arr[j] = t

def gcd(a: int, b: int): int
    while b != 0
        var t = a % b
        a = b
        b = t
    return a

def guess_check(secret: int, g: int): string
    if g < secret
        return "higher"
    else if g > secret
        return "lower"
    return "correct"

def char_freq(s: string): dict of string, int
    var counts = new dict of string, int
    for var i = 0; i < s.length; i++
        var ch = s[i].to_string()
        counts[ch] = counts.has_key(ch) ? counts[ch] + 1 : 1
    return counts

def c_to_f(c: double): double
    return c * 9.0 / 5.0 + 32.0

def f_to_c(f: double): double
    return (f - 32.0) * 5.0 / 9.0

def even_or_odd(n: int): string
    return (n % 2 == 0) ? "even" : "odd"

def calc(op: string, a: double, b: double): double
    case op
        when "+"
            return a + b
        when "-"
            return a - b
        when "*"
            return a * b
        when "/"
            return b != 0.0 ? a / b : 0.0
    return 0.0

init
    var nums = new array of int[5] = {42, 7, 19, 3, 25}
    sort_nums(nums)
    print "Answer=%d Min=%d Max=%d GCD=%d", answer(), nums[0], nums[nums.length - 1], gcd(84, 30)
