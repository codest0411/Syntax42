class Syntax42 {
  static Int answer() { 6 * 7 }

  static Int[] fibonacci(Int n) {
    seq := Int[,]
    a := 0; b := 1
    n.times { seq.add(a); next := a + b; a = b; b = next }
    return seq
  }

  static Bool isPrime(Int n) {
    if (n < 2) return false
    for (d := 2; d * d <= n; d++) {
      if (n % d == 0) return false
    }
    return true
  }

  static Bool isPalindrome(Str s) { s == s.reverse }

  static Int factorial(Int n) {
    acc := 1
    for (i := 2; i <= n; i++) acc *= i
    return acc
  }

  static Str reverseStr(Str s) { s.reverse }

  static Int binToDec(Str bits) { Int.fromStr(bits, 2) }

  static Int[] sortNums(Int[] xs) { xs.dup.sort }

  static Int gcd(Int a, Int b) { b == 0 ? a : gcd(b, a % b) }

  static Str guessCheck(Int secret, Int guess) {
    if (guess < secret) return "higher"
    if (guess > secret) return "lower"
    return "correct"
  }

  static Int[] minMax(Int[] xs) {
    lo := xs[0]; hi := xs[0]
    xs.each |v| { if (v < lo) lo = v; if (v > hi) hi = v }
    return [lo, hi]
  }

  static Str:Int charFreq(Str s) {
    freq := Str:Int[:]
    s.chars.each |c| { k := c.toChar; freq[k] = freq.get(k, 0) + 1 }
    return freq
  }

  static Float cToF(Float c) { c * 9.0f / 5.0f + 32.0f }
  static Float fToC(Float f) { (f - 32.0f) * 5.0f / 9.0f }
  static Str evenOrOdd(Int n) { n % 2 == 0 ? "even" : "odd" }

  static Float calc(Float a, Str op, Float b) {
    switch (op) {
      case "+": return a + b
      case "-": return a - b
      case "*": return a * b
      case "/": return a / b
      default: throw Err("Unknown op: $op")
    }
  }

  static Void main() {
    echo("answer=${answer()} fib=${fibonacci(8)} prime29=${isPrime(29)}")
  }
}
