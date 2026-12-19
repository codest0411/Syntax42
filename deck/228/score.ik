; Syntax42 - Ioke

multiply = fn(a, b, a * b)

fibonacci = method(n,
  a = 0
  b = 1
  out = list()
  for(i <- 0...(n),
    out << a
    nxt = a + b
    a = b
    b = nxt
  )
  out
)

isPrime = method(n,
  if(n < 2, return(false))
  d = 2
  while(d * d <= n,
    if(n % d == 0, return(false))
    d += 1
  )
  true
)

revStr = fn(s, s chars reverse join(""))

isPalindrome = fn(s,
  lower = s lower
  lower == revStr(lower)
)

factorial = method(n,
  res = 1
  for(i <- 2..n, res *= i)
  res
)

binToDec = method(bits,
  bits chars inject(0, acc, ch, acc * 2 + (if(ch == "1", 1, 0)))
)

sortList = method(xs,
  arr = xs clone
  for(i <- 1...(arr length),
    key = arr[i]
    j = i - 1
    while(j >= 0 && arr[j] > key,
      arr[j + 1] = arr[j]
      j -= 1
    )
    arr[j + 1] = key
  )
  arr
)

gcd = method(a, b,
  while(b != 0,
    t = a % b
    a = b
    b = t
  )
  a
)

guessCheck = fn(target, guess,
  if(guess < target, "higher",
    if(guess > target, "lower", "correct"))
)

minMax = fn(xs, list(xs min, xs max))

charFreq = method(s,
  counts = dict()
  s chars each(ch,
    counts[ch] = (counts[ch] || 0) + 1
  )
  counts
)

cToF = fn(c, c * 9.0 / 5.0 + 32.0)
fToC = fn(f, (f - 32.0) * 5.0 / 9.0)

evenOrOdd = fn(n, if(n % 2 == 0, "even", "odd"))

calc = fn(a, op, b,
  cond(
    op == "+", a + b,
    op == "-", a - b,
    op == "*", a * b,
    op == "/", if(b == 0, nil, a / b),
    nil
  )
)

"1) 6*7 = #{multiply(6, 7)}" println
"2) fib(7) = #{fibonacci(7)}" println
"3) prime(17) = #{isPrime(17)}" println
"4) palin = #{isPalindrome(\"racecar\")}" println
"5) fact(6) = #{factorial(6)}" println
"6) rev = #{revStr(\"syntax\")}" println
"7) bin = #{binToDec(\"101010\")}" println
"8) sort = #{sortList(list(5, 1, 4, 2, 8))}" println
"9) gcd = #{gcd(42, 18)}" println
"10) guess = #{guessCheck(42, 30)}" println
"11) minmax = #{minMax(list(9, 2, 7, 4))}" println
"12) freq = #{charFreq(\"banana\")}" println
"13) temp = #{cToF(100)} / #{fToC(212)}" println
"14) parity = #{evenOrOdd(42)}" println
"15) calc = #{calc(6, \"*\", 7)}" println
