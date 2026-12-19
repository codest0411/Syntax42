module Syntax42 {
  fun answer : Number { 6 * 7 }

  fun fib (n : Number) : Number {
    if n < 2 { n } else { fib(n - 1) + fib(n - 2) }
  }

  fun hasDivisor (n : Number, d : Number) : Bool {
    if d * d > n {
      false
    } else if n % d == 0 {
      true
    } else {
      hasDivisor(n, d + 1)
    }
  }

  fun isPrime (n : Number) : Bool {
    n > 1 && !hasDivisor(n, 2)
  }

  fun reverseStr (s : String) : String {
    s |> String.split("") |> Array.reverse() |> String.join("")
  }

  fun isPalindrome (s : String) : Bool { s == reverseStr(s) }

  fun factorial (n : Number) : Number {
    if n <= 1 { 1 } else { n * factorial(n - 1) }
  }

  fun binToDec (bits : String) : Number {
    bits
    |> String.split("")
    |> Array.reduce(0, (acc : Number, c : String) : Number => acc * 2 + (if c == "1" { 1 } else { 0 }))
  }

  fun sortNums (xs : Array(Number)) : Array(Number) {
    Array.sort(xs, (a : Number, b : Number) : Number => a - b)
  }

  fun gcd (a : Number, b : Number) : Number {
    if b == 0 { Math.abs(a) } else { gcd(b, a % b) }
  }

  fun guessCheck (secret : Number, guess : Number) : String {
    if guess < secret { "higher" } else if guess > secret { "lower" } else { "correct" }
  }

  fun minMax (xs : Array(Number)) : Tuple(Number, Number) {
    let sorted = sortNums(xs)
    {Array.firstWithDefault(sorted, 0), Array.lastWithDefault(sorted, 0)}
  }

  fun charFreq (s : String) : Map(String, Number) {
    s
    |> String.split("")
    |> Array.reduce(Map.empty(), (m : Map(String, Number), c : String) : Map(String, Number) =>
      Map.set(m, c, Maybe.withDefault(Map.get(m, c), 0) + 1))
  }

  fun cToF (c : Number) : Number { c * 9 / 5 + 32 }
  fun fToC (f : Number) : Number { (f - 32) * 5 / 9 }
  fun isEven (n : Number) : Bool { n % 2 == 0 }

  fun calc (a : Number, b : Number, op : String) : Number {
    case op {
      "+" => a + b
      "-" => a - b
      "*" => a * b
      "/" => if b != 0 { a / b } else { 0 }
      => 0
    }
  }
}

component Main {
  fun render : Html {
    <div>
      <{ Number.toString(Syntax42.answer()) }>
      <{ Number.toString(Syntax42.fib(10)) }>
      <{ Syntax42.guessCheck(42, 40) }>
    </div>
  }
}
