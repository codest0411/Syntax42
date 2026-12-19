import std/[algorithm, strutils, tables]

proc answer(): int = 6 * 7

proc fib(n: int): int =
  var (a, b) = (0, 1)
  for _ in 0 ..< n: (a, b) = (b, a + b)
  a

proc isPrime(n: int): bool =
  if n < 2: return false
  var d = 2
  while d * d <= n:
    if n mod d == 0: return false
    inc d
  true

proc reverseStr(s: string): string =
  result = newString(s.len)
  for i, ch in s: result[s.len - 1 - i] = ch

proc isPalindrome(s: string): bool = s == reverseStr(s)

proc factorial(n: int): int =
  result = 1
  for i in 2 .. n: result *= i

proc binToDec(bits: string): int = parseBinInt(bits)
proc sortNums(xs: seq[int]): seq[int] = xs.sorted()

proc gcd(a0, b0: int): int =
  var (a, b) = (abs(a0), abs(b0))
  while b != 0: (a, b) = (b, a mod b)
  a

proc guessCheck(secret, guess: int): string =
  if guess < secret: "higher"
  elif guess > secret: "lower"
  else: "correct"

proc minMax(xs: seq[int]): (int, int) = (min(xs), max(xs))
proc charFreq(s: string): CountTable[char] = toCountTable(s)
proc cToF(c: float): float = c * 9.0 / 5.0 + 32.0
proc fToC(f: float): float = (f - 32.0) * 5.0 / 9.0
proc isEven(n: int): bool = (n and 1) == 0

proc calc(a, b: float, op: char): float =
  case op
  of '+': a + b
  of '-': a - b
  of '*': a * b
  of '/': (if b != 0.0: a / b else: 0.0)
  else: 0.0

let nums = @[9, 3, 7, 1, 5]
echo answer(), " ", fib(10), " ", isPrime(17), " ", isPalindrome("radar"), " ", factorial(6)
echo reverseStr("Nim"), " ", binToDec("101010"), " ", sortNums(nums), " ", gcd(84, 30)
echo guessCheck(42, 40), " ", minMax(nums), " ", charFreq("nimlang"), " ", cToF(25.0), " ", fToC(77.0), " ", isEven(42), " ", calc(6.0, 7.0, '*')
