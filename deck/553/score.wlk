object syntax42 {
  method score() = 6 * 7

  method fibonacci(n) {
    const seq = []
    n.times({ i =>
      if (i < 3) seq.add(i - 1) else seq.add(seq.get(i - 2) + seq.get(i - 3))
    })
    return seq
  }

  method isPrime(n) {
    if (n < 2) return false
    var d = 2
    while (d * d <= n) {
      if (n % d == 0) return false
      d += 1
    }
    return true
  }

  method reverseStr(s) {
    var out = ""
    (0 .. s.length() - 1).forEach({ i => out = s.charAt(i) + out })
    return out
  }

  method isPalindrome(s) = s.toLowerCase() == self.reverseStr(s).toLowerCase()

  method factorial(n) = if (n <= 1) 1 else n * self.factorial(n - 1)

  method binToDec(bits) {
    var val = 0
    (0 .. bits.length() - 1).forEach({ i =>
      val = val * 2 + if (bits.charAt(i) == "1") 1 else 0
    })
    return val
  }

  method sortList(nums) = nums.sortedBy({ a, b => a < b })

  method gcd(a, b) = if (b == 0) a.abs() else self.gcd(b, a % b)

  method guessCheck(secret, guess) {
    if (guess < secret) return "higher"
    if (guess > secret) return "lower"
    return "correct"
  }

  method minMax(nums) = [nums.min(), nums.max()]

  method charFreq(s) {
    const freq = new Dictionary()
    (0 .. s.length() - 1).forEach({ i =>
      const ch = s.charAt(i)
      freq.put(ch, freq.getOrElse(ch, { 0 }) + 1)
    })
    return freq
  }

  method cToF(c) = c * 9 / 5 + 32
  method fToC(f) = (f - 32) * 5 / 9
  method evenOrOdd(n) = if (n.even()) "even" else "odd"

  method calc(a, b, op) {
    if (op == "+") return a + b
    if (op == "-") return a - b
    if (op == "*") return a * b
    if (op == "/" && b != 0) return a / b
    return 0
  }
}
