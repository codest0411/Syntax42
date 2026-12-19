def answer(): Int32 = 6 * 7

def fibonacci(n: Int32): List[Int32] =
    def loop(i: Int32, a: Int32, b: Int32, acc: List[Int32]): List[Int32] =
        if (i >= n) List.reverse(acc)
        else loop(i + 1, b, a + b, a :: acc);
    loop(0, 0, 1, Nil)

def isPrime(n: Int32): Bool =
    if (n < 2) false
    else
        def check(d: Int32): Bool =
            if (d * d > n) true
            else if (Int32.modulo(n, d) == 0) false
            else check(d + 1);
        check(2)

def reverseStr(s: String): String =
    String.reverse(s)

def isPalindrome(s: String): Bool =
    s == String.reverse(s)

def factorial(n: Int32): Int32 =
    List.range(1, n + 1) |> List.foldLeft((acc, x) -> acc * x, 1)

def binToDec(bits: String): Int32 =
    String.toList(bits)
        |> List.foldLeft((acc, c) -> acc * 2 + (if (c == '1') 1 else 0), 0)

def sortNums(xs: List[Int32]): List[Int32] =
    List.sort(xs)

def gcd(a: Int32, b: Int32): Int32 =
    if (b == 0) a else gcd(b, Int32.modulo(a, b))

def guessCheck(secret: Int32, guess: Int32): String =
    if (guess < secret) "higher"
    else if (guess > secret) "lower"
    else "correct"

def minMax(xs: List[Int32]): Option[(Int32, Int32)] =
    match xs {
        case Nil => None
        case x :: rest =>
            Some(List.foldLeft((pair, v) -> match pair {
                case (lo, hi) => (Int32.min(lo, v), Int32.max(hi, v))
            }, (x, x), rest))
    }

def charFreq(s: String): Map[Char, Int32] =
    String.toList(s)
        |> List.foldLeft((m, c) -> Map.insertWith((a, b) -> a + b, c, 1, m), Map.empty())

def cToF(c: Float64): Float64 = c * 9.0 / 5.0 + 32.0
def fToC(f: Float64): Float64 = (f - 32.0) * 5.0 / 9.0
def evenOrOdd(n: Int32): String = if (Int32.modulo(n, 2) == 0) "even" else "odd"

def calc(op: Char, a: Float64, b: Float64): Option[Float64] =
    match op {
        case '+' => Some(a + b)
        case '-' => Some(a - b)
        case '*' => Some(a * b)
        case '/' => if (b == 0.0) None else Some(a / b)
        case _   => None
    }

def main(): Unit  IO =
    println("Answer: ${answer()}, Fib(8): ${fibonacci(8)}, Parity: ${evenOrOdd(42)}")
