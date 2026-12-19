-- Syntax42 & Commutative Algebra in Macaulay2
R = QQ[x, y, z]
I = ideal(x^2 - y, x*y - z, z^2 - 42)
G = gens gb I

answer = () -> 6 * 7
fib = n -> (a := 0; b := 1; for i from 1 to n do (a, b) = (b, a + b); a)
isPrimeNum = n -> n > 1 and all(2..floor(sqrt n), d -> n % d != 0)
isPalindrome = s -> s == concatenate reverse characters s
fact = n -> product(1..n)
revStr = s -> concatenate reverse characters s
binToDec = s -> fold((acc, c) -> acc * 2 + value c, 0, characters s)
sortNums = xs -> sort xs
gcdVal = (a, b) -> gcd(a, b)
guessCheck = (secret, guess) -> if guess < secret then "higher" else if guess > secret then "lower" else "correct"
minMax = xs -> (min xs, max xs)
charFreq = s -> tally characters s
cToF = c -> c * 9.0 / 5.0 + 32.0
fToC = f -> (f - 32.0) * 5.0 / 9.0
isEvenNum = n -> even n
calc = (a, b, op) -> (
  if op == "+" then a + b
  else if op == "-" then a - b
  else if op == "*" then a * b
  else if b != 0 then a / b else 0
)

print(answer(), fib(10), isPrimeNum(17), isPalindrome("radar"), fact(6))
print(revStr("M2"), binToDec("101010"), sortNums({9, 2, 7, 1}), gcdVal(84, 30))
print(guessCheck(42, 40), minMax({9, 2, 7, 1}), charFreq("syntax42"))
print(cToF(25), fToC(77), isEvenNum(42), calc(6, 7, "*"), hilbertFunction(2, R/I))
