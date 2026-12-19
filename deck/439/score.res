let fib = n => {
  let rec loop = (k, a, b) => k == 0 ? a : loop(k - 1, b, a + b)
  loop(n, 0, 1)
}

let isPrime = n => {
  let rec check = d => d * d > n ? true : mod(n, d) == 0 ? false : check(d + 1)
  n >= 2 && check(2)
}

let reverseStr = s => s->Js.String2.split("")->Belt.Array.reverse->Js.Array2.joinWith("")
let isPalindrome = s => s == reverseStr(s)
let rec factorial = n => n <= 1 ? 1 : n * factorial(n - 1)

let binToDec = b =>
  b->Js.String2.split("")->Belt.Array.reduce(0, (acc, ch) => acc * 2 + (ch == "1" ? 1 : 0))

let sortNums = arr => Belt.SortArray.Int.stableSort(arr)
let rec gcd = (a, b) => b == 0 ? a : gcd(b, mod(a, b))

let guessCheck = (g, target) => g < target ? "higher" : g > target ? "lower" : "correct"

let minMax = arr => {
  let s = sortNums(arr)
  (s[0], s[Belt.Array.length(s) - 1])
}

let charFreq = s =>
  s->Js.String2.split("")->Belt.Array.reduce(Belt.Map.String.empty, (m, ch) =>
    Belt.Map.String.set(m, ch, Belt.Map.String.getWithDefault(m, ch, 0) + 1)
  )

let cToF = c => c *. 9.0 /. 5.0 +. 32.0
let fToC = f => (f -. 32.0) *. 5.0 /. 9.0
let evenOrOdd = n => mod(n, 2) == 0 ? "even" : "odd"

let calc = (a, b, op) =>
  switch op {
  | "+" => a +. b
  | "-" => a -. b
  | "*" => a *. b
  | "/" => a /. b
  | _ => 0.0
  }

let nums = [9, 2, 7, 4, 1]
let (lo, hi) = minMax(nums)
let freq = charFreq("syntax42")
Js.log4("score=", 6 * 7, "fib=", fib(10))
Js.log4("prime=", isPrime(29), "pal=", isPalindrome("radar"))
Js.log4("fact=", factorial(6), "rev=", reverseStr("rescript"))
Js.log4("bin=", binToDec("101010"), "sorted=", sortNums(nums))
Js.log4("gcd=", gcd(48, 18), "guess=", guessCheck(40, 42))
Js.log4("min=", lo, "max=", hi)
Js.log4("freq4=", Belt.Map.String.get(freq, "4"), "c2f=", cToF(100.0))
Js.log4("parity=", evenOrOdd(42), "calc=", calc(21.0, 2.0, "*"))
