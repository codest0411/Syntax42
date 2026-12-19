let score = 6 * 7

func fibonacci(_ n: Int) -> [Int] {
    var seq: [Int] = []
    var (a, b) = (0, 1)
    for _ in 0..<n {
        seq.append(a)
        (a, b) = (b, a + b)
    }
    return seq
}

func isPrime(_ n: Int) -> Bool {
    if n < 2 { return false }
    var d = 2
    while d * d <= n {
        if n % d == 0 { return false }
        d += 1
    }
    return true
}

func reverseString(_ s: String) -> String { String(s.reversed()) }

func isPalindrome(_ s: String) -> Bool {
    let clean = s.lowercased()
    return clean == reverseString(clean)
}

func factorial(_ n: Int) -> Int {
    (1...max(1, n)).reduce(1, *)
}

func binToDec(_ bits: String) -> Int {
    bits.reduce(0) { $0 * 2 + ($1 == "1" ? 1 : 0) }
}

func sortNums(_ xs: [Int]) -> [Int] { xs.sorted() }

func gcd(_ a: Int, _ b: Int) -> Int {
    var (x, y) = (abs(a), abs(b))
    while y != 0 { (x, y) = (y, x % y) }
    return x
}

func guessCheck(_ guess: Int, secret: Int = score) -> String {
    guess < secret ? "higher" : (guess > secret ? "lower" : "correct")
}

func minMax(_ xs: [Int]) -> (Int, Int)? {
    guard let lo = xs.min(), let hi = xs.max() else { return nil }
    return (lo, hi)
}

func charFreq(_ s: String) -> [Character: Int] {
    s.reduce(into: [:]) { $0[$1, default: 0] += 1 }
}

func cToF(_ c: Double) -> Double { c * 9.0 / 5.0 + 32.0 }
func fToC(_ f: Double) -> Double { (f - 32.0) * 5.0 / 9.0 }
func evenOrOdd(_ n: Int) -> String { n.isMultiple(of: 2) ? "even" : "odd" }

func calc(_ a: Double, _ op: Character, _ b: Double) -> Double? {
    switch op {
    case "+": return a + b
    case "-": return a - b
    case "*": return a * b
    case "/" where b != 0: return a / b
    default: return nil
    }
}

let nums = [5, 1, 9, 3, 7, 2]
print("score=\(score) fib=\(fibonacci(8)) prime=\(isPrime(29)) pal=\(isPalindrome("RaceCar"))")
print("fact=\(factorial(6)) rev=\(reverseString("syntax42")) bin=\(binToDec("101010")) sort=\(sortNums(nums))")
print("gcd=\(gcd(42, 30)) guess=\(guessCheck(35)) minmax=\(minMax(nums)!) freq=\(charFreq("syntax42"))")
print("temp=(\(cToF(100)),\(fToC(212))) parity=\(evenOrOdd(42)) calc=\(calc(84, "/", 2)!)")
