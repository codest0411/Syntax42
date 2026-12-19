fib (n) =
  a = 0
  b = 1
  for (i = 0, i < n, ++i)
    t = a + b
    a = b
    b = t
  a

isPrime (n) =
  if (n < 2)
    false
  else
    ok = true
    for (d = 2, d * d <= n, ++d)
      if ((n % d) == 0)
        ok = false
    ok

reverseStr (s) = s.split("").reverse().join("")
isPalindrome (s) = s == reverseStr (s)
factorial (n) = if (n <= 1) @{ 1 } else @{ n * factorial (n - 1) }
binToDec (b) = parseInt (b, 2)
sortNums (xs) = xs.slice().sort @(a, b) @{ a - b }
gcd (a, b) = if (b == 0) @{ a } else @{ gcd (b, a % b) }

guessCheck (g, target) =
  if (g < target) "higher"
  else if (g > target) "lower"
  else "correct"

minMax (xs) = [Math.min.apply (null, xs), Math.max.apply (null, xs)]

charFreq (s) =
  counts = {}
  for each @(ch) in (s.split(""))
    counts.(ch) = (counts.(ch) || 0) + 1
  counts

cToF (c) = c * 9 / 5 + 32
fToC (f) = (f - 32) * 5 / 9
evenOrOdd (n) = if ((n % 2) == 0) "even" else "odd"

calc (a, b, op) =
  if (op == "+") a + b
  else if (op == "-") a - b
  else if (op == "*") a * b
  else a / b

nums = [9, 2, 7, 4, 1]
console.log ("score=", 6 * 7, "fib=", fib 10, "prime=", isPrime 29)
console.log ("pal=", isPalindrome "radar", "fact=", factorial 6, "rev=", reverseStr "pogo42")
console.log ("bin=", binToDec "101010", "sorted=", sortNums (nums), "gcd=", gcd (48, 18))
console.log ("guess=", guessCheck (40, 42), "minmax=", minMax (nums), "freq=", charFreq "syntax42")
console.log ("c2f=", cToF 100, "f2c=", fToC 212, "parity=", evenOrOdd 42, "calc=", calc (21, 2, "*"))
