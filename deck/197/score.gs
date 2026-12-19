package syntax42

uses java.util.HashMap

class Syntax42 {
  static function answer() : int { return 6 * 7 }

  static function fibonacci(n : int) : List<Integer> {
    var seq = new ArrayList<Integer>()
    var a = 0; var b = 1
    for (i in 0..|n) {
      seq.add(a); var nxt = a + b; a = b; b = nxt
    }
    return seq
  }

  static function isPrime(n : int) : boolean {
    if (n < 2) return false
    var d = 2
    while (d * d <= n) { if (n % d == 0) return false; d++ }
    return true
  }

  static function reverseStr(s : String) : String {
    return new StringBuilder(s).reverse().toString()
  }

  static function isPalindrome(s : String) : boolean { return s == reverseStr(s) }

  static function factorial(n : int) : long {
    var acc = 1L
    for (i in 2..n) acc *= i
    return acc
  }

  static function binToDec(bits : String) : int { return Integer.parseInt(bits, 2) }

  static function sortNums(xs : List<Integer>) : List<Integer> {
    return xs.orderBy(\x -> x)
  }

  static function gcd(a : int, b : int) : int {
    while (b != 0) { var t = a % b; a = b; b = t }
    return a
  }

  static function guessCheck(secret : int, guess : int) : String {
    if (guess < secret) return "higher"
    if (guess > secret) return "lower"
    return "correct"
  }

  static function minMax(xs : List<Integer>) : List<Integer> {
    return {xs.min(), xs.max()}
  }

  static function charFreq(s : String) : Map<String, Integer> {
    var counts = new HashMap<String, Integer>()
    for (i in 0..|s.length()) {
      var ch = s.substring(i, i + 1)
      counts.put(ch, (counts.get(ch) ?: 0) + 1)
    }
    return counts
  }

  static function cToF(c : double) : double { return c * 9.0 / 5.0 + 32.0 }
  static function fToC(f : double) : double { return (f - 32.0) * 5.0 / 9.0 }
  static function evenOrOdd(n : int) : String { return n % 2 == 0 ? "even" : "odd" }

  static function calc(op : String, a : double, b : double) : double {
    switch (op) {
      case "+": return a + b
      case "-": return a - b
      case "*": return a * b
      case "/": return b != 0 ? a / b : 0.0
      default: return 0.0
    }
  }
}

print("Answer=${Syntax42.answer()} GCD=${Syntax42.gcd(84, 30)}")
