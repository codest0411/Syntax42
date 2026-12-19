/* REXX - Syntax42 all 15 challenges */
nums.1 = 9; nums.2 = 2; nums.3 = 7; nums.4 = 4; nums.5 = 1; nums.0 = 5
lo = nums.1; hi = nums.1
do i = 2 to nums.0
  if nums.i < lo then lo = nums.i
  if nums.i > hi then hi = nums.i
end
do i = 1 to nums.0 - 1
  do j = i + 1 to nums.0
    if nums.j < nums.i then do
      t = nums.i; nums.i = nums.j; nums.j = t
    end
  end
end

freq. = 0
txt = "syntax42"
do i = 1 to length(txt)
  ch = substr(txt, i, 1)
  freq.ch = freq.ch + 1
end

say "score=" || (6 * 7) "fib=" || fib(10) "prime=" || isPrime(29) "pal=" || (reverse("radar") = "radar")
say "fact=" || fact(6) "rev=" || reverse("rexx42") "bin=" || binToDec("101010") "sorted0=" || nums.1
say "gcd=" || gcd(48, 18) "guess=" || guessCheck(40, 42) "min=" || lo "max=" || hi "freq4=" || freq.4
say "c2f=" || cToF(100) "f2c=" || fToC(212) "parity=" || evenOrOdd(42) "calc=" || calc(21, 2, "*")
exit 0

fib: procedure
  parse arg n; a = 0; b = 1
  do i = 1 to n; t = a + b; a = b; b = t; end
  return a

isPrime: procedure
  parse arg n
  if n < 2 then return 0
  do d = 2 while d * d <= n
    if n // d = 0 then return 0
  end
  return 1

fact: procedure
  parse arg n; r = 1
  do i = 2 to n; r = r * i; end
  return r

binToDec: procedure
  parse arg b; v = 0
  do i = 1 to length(b); v = v * 2 + substr(b, i, 1); end
  return v

gcd: procedure
  parse arg a, b
  do while b \= 0; t = a // b; a = b; b = t; end
  return a

guessCheck: procedure
  parse arg g, tgt
  if g < tgt then return "higher"
  if g > tgt then return "lower"
  return "correct"

cToF: procedure; parse arg c; return c * 9 / 5 + 32
fToC: procedure; parse arg f; return (f - 32) * 5 / 9
evenOrOdd: procedure; parse arg n; if n // 2 = 0 then return "even"; return "odd"

calc: procedure
  parse arg a, b, op
  select
    when op = "+" then return a + b
    when op = "-" then return a - b
    when op = "*" then return a * b
    when op = "/" then return a / b
  end
