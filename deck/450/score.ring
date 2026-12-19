func main
    nums = [9, 2, 7, 4, 1]
    freq = charFreq("syntax42")
    see "score=" + (6 * 7) + " fib=" + fib(10) + " prime=" + isPrime(29) + " pal=" + isPalindrome("radar") + nl
    see "fact=" + factorial(6) + " rev=" + reverseStr("ring42") + " bin=" + binToDec("101010") + nl
    see "min=" + min(nums) + " max=" + max(nums) + " sorted1=" + sort(nums)[1] + " gcd=" + gcd(48, 18) + nl
    see "guess=" + guessCheck(40, 42) + " freq4=" + freq["4"] + " c2f=" + cToF(100) + nl
    see "f2c=" + fToC(212) + " parity=" + evenOrOdd(42) + " calc=" + calc(21, 2, "*") + nl

func fib n
    a = 0 b = 1
    for i = 1 to n t = a + b a = b b = t next
    return a

func isPrime n
    if n < 2 return false ok
    d = 2
    while d * d <= n
        if n % d = 0 return false ok
        d++
    end
    return true

func reverseStr s
    r = ""
    for i = len(s) to 1 step -1 r += s[i] next
    return r

func isPalindrome s return s = reverseStr(s)
func factorial n r = 1 for i = 2 to n r *= i next return r

func binToDec b
    v = 0
    for i = 1 to len(b) v = v * 2 + number(b[i]) next
    return v

func gcd a, b
    while b != 0 t = a % b a = b b = t end
    return a

func guessCheck g, target
    if g < target return "higher" ok
    if g > target return "lower" ok
    return "correct"

func charFreq s
    m = []
    for i = 1 to len(s)
        ch = s[i]
        m[ch] = 0 + m[ch] + 1
    next
    return m

func cToF c return c * 9 / 5 + 32
func fToC f return (f - 32) * 5 / 9
func evenOrOdd n if n % 2 = 0 return "even" else return "odd" ok

func calc a, b, op
    switch op
        on "+" return a + b
        on "-" return a - b
        on "*" return a * b
        on "/" return a / b
    off
