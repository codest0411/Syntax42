class Syntax42 {
  static score() { 6 * 7 }

  static fibonacci(n) {
    var seq = []
    for (i in 0...n) {
      seq.add(i < 2 ? i : seq[i - 1] + seq[i - 2])
    }
    return seq
  }

  static isPrime(n) {
    if (n < 2) return false
    var d = 2
    while (d * d <= n) {
      if (n % d == 0) return false
      d = d + 1
    }
    return true
  }

  static reverseStr(s) {
    var out = ""
    for (i in (s.count - 1)..0) out = out + s[i]
    return out
  }

  static isPalindrome(s) { s == reverseStr(s) }
  static factorial(n) { n <= 1 ? 1 : n * factorial(n - 1) }

  static binToDec(bits) {
    var val = 0
    for (ch in bits) val = val * 2 + (ch == "1" ? 1 : 0)
    return val
  }

  static sortList(nums) {
    var arr = nums.toList
    arr.sort()
    return arr
  }

  static gcd(a, b) { b == 0 ? a.abs : gcd(b, a % b) }

  static guessCheck(secret, guess) {
    if (guess < secret) return "higher"
    if (guess > secret) return "lower"
    return "correct"
  }

  static minMax(nums) {
    var lo = nums[0]
    var hi = nums[0]
    for (v in nums) {
      if (v < lo) lo = v
      if (v > hi) hi = v
    }
    return [lo, hi]
  }

  static charFreq(s) {
    var freq = {}
    for (ch in s) freq[ch] = (freq[ch] || 0) + 1
    return freq
  }

  static cToF(c) { c * 9 / 5 + 32 }
  static fToC(f) { (f - 32) * 5 / 9 }
  static evenOrOdd(n) { n % 2 == 0 ? "even" : "odd" }

  static calc(a, b, op) {
    if (op == "+") return a + b
    if (op == "-") return a - b
    if (op == "*") return a * b
    if (op == "/" && b != 0) return a / b
    return 0
  }
}

System.print("%(Syntax42.score()) %(Syntax42.fibonacci(7)) %(Syntax42.isPrime(29)) %(Syntax42.isPalindrome("radar"))")
System.print("%(Syntax42.binToDec("101010")) %(Syntax42.gcd(42, 30)) %(Syntax42.guessCheck(42, 30)) %(Syntax42.calc(6, 7, "*"))")
