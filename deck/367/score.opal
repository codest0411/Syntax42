IMPLEMENTATION Score
IMPORT Nat COMPLETELY
       Int COMPLETELY
       Real COMPLETELY
       Char COMPLETELY
       Denotation COMPLETELY
       Seq COMPLETELY
       SeqSort COMPLETELY
       Map COMPLETELY

FUN answer : nat
DEF answer == ("6" ! :nat) * ("7" !)

FUN fib : nat -> nat
DEF fib(n) == fibLoop(n, 0, 1)
FUN fibLoop : nat ** nat ** nat -> nat
DEF fibLoop(0, a, _) == a
DEF fibLoop(succ(k), a, b) == fibLoop(k, b, a + b)

FUN isPrime : nat -> bool
DEF isPrime(n) == IF n < 2 THEN false ELSE checkDiv(n, 2) FI
FUN checkDiv : nat ** nat -> bool
DEF checkDiv(n, d) ==
  IF (d * d) > n THEN true
  IF (n % d) = 0 THEN false
  ELSE checkDiv(n, succ(d)) FI

FUN revSeq : seq[char] -> seq[char]
DEF revSeq(s) == revert(s)

FUN isPalindrome : seq[char] -> bool
DEF isPalindrome(s) == =(='(char))(s, revSeq(s))

FUN factorial : nat -> nat
DEF factorial(0) == 1
DEF factorial(succ(n)) == succ(n) * factorial(n)

FUN binToDec : seq[char] -> nat
DEF binToDec(bits) == (\\c, acc. acc * 2 + (IF c = !("1") THEN 1 ELSE 0 FI)) / (0, bits)

FUN sortNats : seq[nat] -> seq[nat]
DEF sortNats(xs) == msort(<)(xs)

FUN gcd : nat ** nat -> nat
DEF gcd(a, 0) == a
DEF gcd(a, b) == gcd(b, a % b)

FUN guessCheck : nat ** nat -> denotation
DEF guessCheck(secret, guess) ==
  IF guess < secret THEN "higher"
  IF guess > secret THEN "lower"
  ELSE "correct" FI

FUN minMax : seq[nat] -> nat ** nat
DEF minMax(xs) == LET s == sortNats(xs) IN (ft(s), lt(s))

FUN charFreq : seq[char] -> map[char, <, nat]
DEF charFreq(s) ==
  (\\c, m. def(c, IF c def? m THEN succ(m ! c) ELSE 1 FI, m)) / ({}, s)

FUN cToF : real -> real
DEF cToF(c) == (c * ("9.0" !)) / ("5.0" !) + ("32.0" !)
FUN fToC : real -> real
DEF fToC(f) == ((f - ("32.0" !)) * ("5.0" !)) / ("9.0" !)
FUN isEven : nat -> bool
DEF isEven(n) == (n % 2) = 0

FUN calc : real ** real ** denotation -> real
DEF calc(a, b, op) ==
  IF op = "+" THEN a + b
  IF op = "-" THEN a - b
  IF op = "*" THEN a * b
  IF op = "/" THEN a / b
  ELSE "0.0" ! FI
