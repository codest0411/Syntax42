import System
import System.Collections.Generic

def Answer42() as int:
    return 6 * 7

def Fibonacci(count as int) as List[of int]:
    seq = List[of int]()
    a = 0
    b = 1
    for i in range(count):
        seq.Add(a)
        nxt = a + b
        a = b
        b = nxt
    return seq

def IsPrime(n as int) as bool:
    if n < 2:
        return false
    d = 2
    while d * d <= n:
        if n % d == 0:
            return false
        d += 1
    return true

def ReverseStr(text as string) as string:
    chars = text.ToCharArray()
    Array.Reverse(chars)
    return string(chars)

def IsPalindrome(text as string) as bool:
    low = text.ToLowerInvariant()
    return low == ReverseStr(low)

def Factorial(n as int) as long:
    acc as long = 1
    for i in range(2, n + 1):
        acc *= i
    return acc

def BinToDec(bits as string) as int:
    return Convert.ToInt32(bits, 2)

def SortArray(items as (int)) as (int):
    copy = items.Clone() as (int)
    Array.Sort(copy)
    return copy

def Gcd(a as int, b as int) as int:
    while b != 0:
        t = a % b
        a = b
        b = t
    return a

def GuessCheck(guess as int, target as int) as string:
    return "higher" if guess < target else ("lower" if guess > target else "correct")

def MinMax(items as (int)) as (int):
    lo = items[0]
    hi = items[0]
    for x in items:
        lo = x if x < lo else lo
        hi = x if x > hi else hi
    return (lo, hi)

def CharFrequency(text as string) as Dictionary[of char, int]:
    counts = Dictionary[of char, int]()
    for ch in text:
        counts[ch] = (counts[ch] + 1) if counts.ContainsKey(ch) else 1
    return counts

def CToF(c as double) as double:
    return (c * 9.0 / 5.0) + 32.0

def EvenOrOdd(n as int) as string:
    return "even" if n % 2 == 0 else "odd"

def Calculate(a as double, b as double, op as string) as double:
    if op == "+": return a + b
    if op == "-": return a - b
    if op == "*": return a * b
    if op == "/" and b != 0.0: return a / b
    raise ArgumentException("Invalid op")

nums = (42, 7, 19, 3, 25)
mm = MinMax(nums)
print "42=${Answer42()} prime=${IsPrime(17)} fact=${Factorial(6)} min=${mm[0]} max=${mm[1]}"
