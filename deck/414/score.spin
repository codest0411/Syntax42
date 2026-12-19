CON
  _clkmode = xtal1 + pll16x
  _xinfreq = 5_000_000
  TARGET_SCORE = 6 * 7

OBJ
  pst : "Parallax Serial Terminal"

VAR
  long nums[5]

PUB Main | lo, hi, i
  pst.Start(115200)
  nums[0] := 9
  nums[1] := 2
  nums[2] := 7
  nums[3] := 4
  nums[4] := 1
  MinMax(@nums, 5, @lo, @hi)
  pst.Str(string("score="))
  pst.Dec(TARGET_SCORE)
  pst.Str(string(" fib="))
  pst.Dec(Fib(10))
  pst.Str(string(" prime="))
  pst.Dec(IsPrime(29))
  pst.Str(string(" fact="))
  pst.Dec(Factorial(6))
  pst.Str(string(" gcd="))
  pst.Dec(Gcd(48, 18))
  pst.Str(string(" bin="))
  pst.Dec(BinToDec(string("101010")))
  pst.Str(string(" min="))
  pst.Dec(lo)
  pst.Str(string(" max="))
  pst.Dec(hi)
  pst.Str(string(" c2f="))
  pst.Dec(CtoF(100))
  pst.NewLine

PUB Fib(n) | a, b, i, t
  a := 0
  b := 1
  repeat n
    t := a + b
    a := b
    b := t
  return a

PUB IsPrime(n) | d
  if n < 2
    return 0
  d := 2
  repeat while d * d =< n
    if (n // d) == 0
      return 0
    d++
  return 1

PUB Factorial(n) | r, i
  r := 1
  repeat i from 2 to n
    r *= i
  return r

PUB BinToDec(strPtr) | v, ch
  v := 0
  repeat while (ch := byte[strPtr++]) <> 0
    v := (v << 1) + (ch == "1" ? 1 : 0)
  return v

PUB Gcd(a, b) | t
  repeat while b <> 0
    t := a // b
    a := b
    b := t
  return a

PUB MinMax(arrPtr, len, minPtr, maxPtr) | i, v
  long[minPtr] := long[arrPtr][0]
  long[maxPtr] := long[arrPtr][0]
  repeat i from 1 to len - 1
    v := long[arrPtr][i]
    if v < long[minPtr]
      long[minPtr] := v
    if v > long[maxPtr]
      long[maxPtr] := v

PUB CtoF(c)
  return (c * 9) / 5 + 32
