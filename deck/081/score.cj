import std.collection.*

func answer(): Int64 { 6 * 7 }

func fib(n: Int64): ArrayList<Int64> {
    let seq = ArrayList<Int64>()
    var (a, b) = (0, 1)
    for (_ in 0..n) {
        seq.append(a)
        (a, b) = (b, a + b)
    }
    return seq
}

func isPrime(n: Int64): Bool {
    if (n < 2) { return false }
    var d = 2
    while (d * d <= n) {
        if (n % d == 0) { return false }
        d += 1
    }
    return true
}

func reverseStr(s: String): String {
    let runes = s.toRuneArray()
    var out = ""
    var i = runes.size - 1
    while (i >= 0) {
        out += runes[i].toString()
        i -= 1
    }
    return out
}

func isPalindrome(s: String): Bool { s == reverseStr(s) }

func factorial(n: Int64): Int64 {
    var acc = 1
    for (i in 2..=n) { acc *= i }
    return acc
}

func binToDec(bits: String): Int64 {
    var val = 0
    for (r in bits.toRuneArray()) {
        val = val * 2 + if (r == r'1') { 1 } else { 0 }
    }
    return val
}

func sortInts(arr: Array<Int64>): Array<Int64> {
    let copy = arr.clone()
    for (i in 1..copy.size) {
        let key = copy[i]
        var j = i - 1
        while (j >= 0 && copy[j] > key) {
            copy[j + 1] = copy[j]
            j -= 1
        }
        copy[j + 1] = key
    }
    return copy
}

func gcd(x: Int64, y: Int64): Int64 {
    var (a, b) = (x, y)
    while (b != 0) { (a, b) = (b, a % b) }
    return a
}

func guessCheck(target: Int64, g: Int64): String {
    if (g < target) { "higher" } else if (g > target) { "lower" } else { "correct" }
}

func minMax(arr: Array<Int64>): (Int64, Int64) {
    var (mn, mx) = (arr[0], arr[0])
    for (v in arr) {
        if (v < mn) { mn = v }
        if (v > mx) { mx = v }
    }
    return (mn, mx)
}

func charFreq(s: String): HashMap<Rune, Int64> {
    let freq = HashMap<Rune, Int64>()
    for (r in s.toRuneArray()) {
        freq.put(r, (freq.get(r) ?? 0) + 1)
    }
    return freq
}

func cToF(c: Float64): Float64 { c * 9.0 / 5.0 + 32.0 }
func fToC(f: Float64): Float64 { (f - 32.0) * 5.0 / 9.0 }
func evenOrOdd(n: Int64): String { if (n % 2 == 0) { "even" } else { "odd" } }

func calc(op: String, a: Float64, b: Float64): Float64 {
    match (op) {
        case "+" => a + b
        case "-" => a - b
        case "*" => a * b
        case "/" => if (b != 0.0) { a / b } else { 0.0 }
        case _ => 0.0
    }
}

main(): Int64 {
    let nums: Array<Int64> = [9, 2, 7, 4, 1]
    let (mn, mx) = minMax(nums)
    println("ans=${answer()} prime=${isPrime(29)} pal=${isPalindrome("radar")}")
    println("fact=${factorial(6)} rev=${reverseStr("hello")} bin=${binToDec("101010")}")
    println("gcd=${gcd(84, 30)} guess=${guessCheck(42, 42)} min=${mn} max=${mx}")
    println("f=${cToF(100.0)} parity=${evenOrOdd(42)} calc=${calc("*", 6.0, 7.0)}")
    return 0
}
