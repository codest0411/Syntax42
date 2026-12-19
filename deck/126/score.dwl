%dw 2.0
output application/json

fun answer() = 6 * 7

fun fib(n: Number) =
  if (n <= 0) []
  else if (n == 1) [0]
  else (2 to n - 1) reduce ((_, acc = [0, 1]) -> acc ++ [acc[-1] + acc[-2]])

fun isPrime(n: Number) =
  if (n < 2) false
  else if (n == 2) true
  else !((2 to floor(sqrt(n))) some ((n mod $) == 0))

fun reverseStr(s: String) = (s splitBy "")[-1 to 0] joinBy ""
fun isPalindrome(s: String) = s == reverseStr(s)
fun factorial(n: Number) = if (n <= 1) 1 else (2 to n) reduce ((i, acc = 1) -> acc * i)

fun binToDec(bits: String) =
  (bits splitBy "") reduce ((b, acc = 0) -> acc * 2 + (if (b == "1") 1 else 0))

fun sortNums(arr: Array<Number>) = arr orderBy $

fun gcd(a: Number, b: Number) =
  if (b == 0) a else gcd(b, a mod b)

fun guessCheck(target: Number, g: Number) =
  if (g < target) "higher" else if (g > target) "lower" else "correct"

fun minMax(arr: Array<Number>) = { min: min(arr), max: max(arr) }

fun charFreq(s: String) =
  (s splitBy "") groupBy $ mapObject ((v, k) -> { (k): sizeOf(v) })

fun cToF(c: Number) = c * 9 / 5 + 32
fun fToC(f: Number) = (f - 32) * 5 / 9
fun evenOrOdd(n: Number) = if ((n mod 2) == 0) "even" else "odd"

fun calc(op: String, a: Number, b: Number) =
  op match {
    case "+" -> a + b
    case "-" -> a - b
    case "*" -> a * b
    case "/" -> if (b != 0) a / b else null
    else -> null
  }

var nums = [9, 2, 7, 4, 1]
---
{
  answer: answer(),
  fib8: fib(8),
  prime29: isPrime(29),
  palindrome: isPalindrome("radar"),
  factorial6: factorial(6),
  reversed: reverseStr("hello"),
  bin101010: binToDec("101010"),
  sorted: sortNums(nums),
  gcd84_30: gcd(84, 30),
  guess: guessCheck(42, 42),
  minMax: minMax(nums),
  charFreq: charFreq("syntax42"),
  tempF: cToF(100),
  tempC: fToC(212),
  parity: evenOrOdd(42),
  calcMul: calc("*", 6, 7)
}
