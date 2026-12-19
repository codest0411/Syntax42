// Syntax42 - Lobster

def multiply(a:int, b:int) -> int:
    return a * b

def fibonacci(n:int) -> [int]:
    let out = []
    var a = 0
    var b = 1
    for(n):
        out.push(a)
        let nxt = a + b
        a = b
        b = nxt
    return out

def is_prime(n:int) -> bool:
    if n < 2: return false
    var d = 2
    while d * d <= n:
        if n % d == 0: return false
        d++
    return true

def rev_str(s:string) -> string:
    var out = ""
    for(s.length) i:
        out += unicode_to_string([s[s.length - 1 - i]])
    return out

def is_palindrome(s:string) -> bool:
    let lower = lowercase(s)
    return lower == rev_str(lower)

def factorial(n:int) -> int:
    var res = 1
    for_range_incl(2, n) i:
        res *= i
    return res

def bin_to_dec(bits:string) -> int:
    var acc = 0
    for(bits.length) i:
        acc = acc * 2 + (bits[i] - '0')
    return acc

def sort_nums(xs:[int]) -> [int]:
    let arr = copy(xs)
    for_range(1, arr.length) i:
        let key = arr[i]
        var j = i - 1
        while j >= 0 and arr[j] > key:
            arr[j + 1] = arr[j]
            j--
        arr[j + 1] = key
    return arr

def gcd(a0:int, b0:int) -> int:
    var a = a0
    var b = b0
    while b != 0:
        let t = a % b
        a = b
        b = t
    return a

def guess_check(target:int, guess:int) -> string:
    if guess < target: return "higher"
    if guess > target: return "lower"
    return "correct"

def min_max(xs:[int]) -> int, int:
    var mn = xs[0]
    var mx = xs[0]
    for(xs) x:
        if x < mn: mn = x
        if x > mx: mx = x
    return mn, mx

def char_freq(s:string):
    let counts = []::string
    var freq = []::int
    for(s.length) i:
        let ch = unicode_to_string([s[i]])
        let idx = find(counts): _ == ch
        if idx < 0:
            counts.push(ch)
            freq.push(1)
        else:
            freq[idx]++
    return counts, freq

def c_to_f(c:float) -> float: return c * 9.0 / 5.0 + 32.0
def f_to_c(f:float) -> float: return (f - 32.0) * 5.0 / 9.0
def even_or_odd(n:int) -> string: return if n % 2 == 0: "even" else: "odd"

def calc(a:float, op:string, b:float) -> float:
    switch op:
        case "+": return a + b
        case "-": return a - b
        case "*": return a * b
        case "/": return if b == 0.0: 0.0 else: a / b
        default: return 0.0

let mn, mx = min_max([9, 2, 7, 4])
print "mul={multiply(6, 7)} fib={fibonacci(7)} prime={is_prime(17)} pal={is_palindrome(\"racecar\")}"
print "fact={factorial(6)} rev={rev_str(\"syntax\")} bin={bin_to_dec(\"101010\")} sort={sort_nums([5, 1, 4, 2, 8])}"
print "gcd={gcd(42, 18)} guess={guess_check(42, 30)} min={mn} max={mx} temp={c_to_f(100.0)} parity={even_or_odd(42)} calc={calc(6.0, \"*\", 7.0)}"
