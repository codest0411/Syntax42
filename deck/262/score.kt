fun multiply(a: Int, b: Int): Int = a * b

fun fibonacci(n: Int): List<Int> = buildList {
    var a = 0
    var b = 1
    repeat(n) {
        add(a)
        val next = a + b
        a = b
        b = next
    }
}

fun isPrime(n: Int): Boolean {
    if (n < 2) return false
    var d = 2
    while (d * d <= n) {
        if (n % d == 0) return false
        d++
    }
    return true
}

fun reverseString(s: String): String = s.reversed()

fun isPalindrome(s: String): Boolean =
    s.lowercase().let { it == it.reversed() }

fun factorial(n: Int): Long =
    (2..n).fold(1L) { acc, i -> acc * i }

fun binToDec(bits: String): Int =
    bits.fold(0) { acc, ch -> acc * 2 + (ch - '0') }

fun sortNums(xs: List<Int>): List<Int> {
    val arr = xs.toMutableList()
    for (i in 1 until arr.size) {
        val key = arr[i]
        var j = i - 1
        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j]
            j--
        }
        arr[j + 1] = key
    }
    return arr
}

tailrec fun gcd(a: Int, b: Int): Int =
    if (b == 0) a else gcd(b, a % b)

fun guessCheck(target: Int, guess: Int): String = when {
    guess < target -> "higher"
    guess > target -> "lower"
    else -> "correct"
}

fun minMax(xs: List<Int>): Pair<Int, Int> = xs.min() to xs.max()

fun charFreq(s: String): Map<Char, Int> =
    s.groupingBy { it }.eachCount()

fun cToF(c: Double): Double = c * 9.0 / 5.0 + 32.0
fun fToC(f: Double): Double = (f - 32.0) * 5.0 / 9.0
fun evenOrOdd(n: Int): String = if (n % 2 == 0) "even" else "odd"

fun calc(a: Double, op: Char, b: Double): Double = when (op) {
    '+' -> a + b
    '-' -> a - b
    '*' -> a * b
    '/' -> require(b != 0.0) { "Division by zero" }.let { a / b }
    else -> error("Unknown op: $op")
}

fun main() {
    println("mul=${multiply(6, 7)} fib=${fibonacci(7)}")
    println("prime=${isPrime(17)} palin=${isPalindrome("racecar")} fact=${factorial(6)}")
    println("rev=${reverseString("syntax")} bin=${binToDec("101010")} sort=${sortNums(listOf(5, 1, 4, 2, 8))}")
    println("gcd=${gcd(42, 18)} guess=${guessCheck(42, 30)} minmax=${minMax(listOf(9, 2, 7, 4))}")
    println("freq=${charFreq("banana")} temp=${cToF(100.0)}/${fToC(212.0)} parity=${evenOrOdd(42)} calc=${calc(6.0, '*', 7.0)}")
}
