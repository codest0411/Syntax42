import structs/[ArrayList, HashMap]

Syntax42: class {
    score: static func -> Int { 6 * 7 }

    fibonacci: static func (n: Int) -> ArrayList<Int> {
        seq := ArrayList<Int> new()
        for (i in 0 .. n) {
            seq add(i < 2 ? i : seq[i - 1] + seq[i - 2])
        }
        seq
    }

    isPrime: static func (n: Int) -> Bool {
        if (n < 2) return false
        d := 2
        while (d * d <= n) {
            if (n % d == 0) return false
            d += 1
        }
        true
    }

    reverseStr: static func (s: String) -> String { s reverse() }
    isPalindrome: static func (s: String) -> Bool { s toLower() == s reverse() toLower() }

    factorial: static func (n: Int) -> LLong {
        acc: LLong = 1
        for (i in 2 .. n + 1) acc *= i
        acc
    }

    binToDec: static func (bits: String) -> Int {
        val := 0
        for (ch in bits) val = val * 2 + (ch == '1' ? 1 : 0)
        val
    }

    sortList: static func (nums: ArrayList<Int>) -> ArrayList<Int> {
        arr := nums clone()
        arr sort(|a, b| a < b)
        arr
    }

    gcd: static func (a, b: Int) -> Int { b == 0 ? a abs() : gcd(b, a % b) }

    guessCheck: static func (secret, guess: Int) -> String {
        if (guess < secret) return "higher"
        if (guess > secret) return "lower"
        "correct"
    }

    minMax: static func (nums: ArrayList<Int>) -> (Int, Int) {
        lo := nums[0]; hi := nums[0]
        for (v in nums) { if (v < lo) lo = v; if (v > hi) hi = v }
        (lo, hi)
    }

    charFreq: static func (s: String) -> HashMap<Char, Int> {
        freq := HashMap<Char, Int> new()
        for (ch in s) freq[ch] = freq contains?(ch) ? freq[ch] + 1 : 1
        freq
    }

    cToF: static func (c: Double) -> Double { c * 9.0 / 5.0 + 32.0 }
    fToC: static func (f: Double) -> Double { (f - 32.0) * 5.0 / 9.0 }
    evenOrOdd: static func (n: Int) -> String { n % 2 == 0 ? "even" : "odd" }

    calc: static func (a, b: Double, op: Char) -> Double {
        match op {
            case '+' => a + b
            case '-' => a - b
            case '*' => a * b
            case '/' => b != 0.0 ? a / b : 0.0
            case => 0.0
        }
    }
}

main: func {
    "%d prime=%s pal=%s bin=%d gcd=%d %s calc=%.0f" printfln(
        Syntax42 score(), Syntax42 isPrime(29) toString(),
        Syntax42 isPalindrome("radar") toString(), Syntax42 binToDec("101010"),
        Syntax42 gcd(42, 30), Syntax42 guessCheck(42, 30), Syntax42 calc(6.0, 7.0, '*'))
}
