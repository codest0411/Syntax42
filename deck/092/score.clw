  PROGRAM
  MAP
    Answer(),LONG
    Fib(LONG n),LONG
    IsPrime(LONG n),BYTE
    IsPalindrome(STRING s),BYTE
    Factorial(LONG n),LONG
    ReverseStr(STRING s),STRING
    BinToDec(STRING bits),LONG
    Gcd(LONG a, LONG b),LONG
    GuessCheck(LONG target, LONG g),STRING
    CToF(REAL c),REAL
    FToC(REAL f),REAL
    EvenOrOdd(LONG n),STRING
    Calc(STRING op, REAL a, REAL b),REAL
  END

Nums    LONG,DIM(5)
Mn      LONG
Mx      LONG
I       LONG
J       LONG
Tmp     LONG

  CODE
  Nums[1] = 9; Nums[2] = 2; Nums[3] = 7; Nums[4] = 4; Nums[5] = 1
  Mn = Nums[1]; Mx = Nums[1]
  LOOP I = 2 TO 5
    IF Nums[I] < Mn THEN Mn = Nums[I].
    IF Nums[I] > Mx THEN Mx = Nums[I].
  END
  LOOP I = 1 TO 4
    LOOP J = 1 TO 5 - I
      IF Nums[J] > Nums[J + 1]
        Tmp = Nums[J]; Nums[J] = Nums[J + 1]; Nums[J + 1] = Tmp
      END
    END
  END
  MESSAGE('42=' & Answer() & ' Fib=' & Fib(10) & ' Prime=' & IsPrime(29) & ' Pal=' & IsPalindrome('radar'))
  MESSAGE('Fact=' & Factorial(6) & ' Rev=' & ReverseStr('hello') & ' Bin=' & BinToDec('101010'))
  MESSAGE('GCD=' & Gcd(84, 30) & ' Guess=' & GuessCheck(42, 42) & ' Min=' & Mn & ' Max=' & Mx)
  MESSAGE('F=' & CToF(100) & ' Parity=' & EvenOrOdd(42) & ' Calc=' & Calc('*', 6, 7))

Answer PROCEDURE()
  CODE
  RETURN 6 * 7

Fib PROCEDURE(LONG n)
A LONG(0)
B LONG(1)
T LONG
K LONG
  CODE
  LOOP K = 1 TO n
    T = A + B; A = B; B = T
  END
  RETURN A

IsPrime PROCEDURE(LONG n)
D LONG
  CODE
  IF n < 2 THEN RETURN FALSE.
  LOOP D = 2 TO n - 1
    IF D * D > n THEN BREAK.
    IF n % D = 0 THEN RETURN FALSE.
  END
  RETURN TRUE

ReverseStr PROCEDURE(STRING s)
Out STRING(64)
K   LONG
L   LONG
  CODE
  L = LEN(CLIP(s))
  Out = ''
  LOOP K = L TO 1 BY -1
    Out = CLIP(Out) & s[K]
  END
  RETURN Out

IsPalindrome PROCEDURE(STRING s)
  CODE
  RETURN CHOOSE(CLIP(s) = CLIP(ReverseStr(s)), TRUE, FALSE)

Factorial PROCEDURE(LONG n)
Acc LONG(1)
K   LONG
  CODE
  LOOP K = 2 TO n
    Acc *= K
  END
  RETURN Acc

BinToDec PROCEDURE(STRING bits)
Val LONG(0)
K   LONG
  CODE
  LOOP K = 1 TO LEN(CLIP(bits))
    Val = Val * 2 + CHOOSE(bits[K] = '1', 1, 0)
  END
  RETURN Val

Gcd PROCEDURE(LONG a, LONG b)
T LONG
  CODE
  LOOP WHILE b <> 0
    T = a % b; a = b; b = T
  END
  RETURN a

GuessCheck PROCEDURE(LONG target, LONG g)
  CODE
  IF g < target THEN RETURN 'higher'.
  IF g > target THEN RETURN 'lower'.
  RETURN 'correct'

CToF PROCEDURE(REAL c)
  CODE
  RETURN c * 9.0 / 5.0 + 32.0

FToC PROCEDURE(REAL f)
  CODE
  RETURN (f - 32.0) * 5.0 / 9.0

EvenOrOdd PROCEDURE(LONG n)
  CODE
  RETURN CHOOSE(n % 2 = 0, 'even', 'odd')

Calc PROCEDURE(STRING op, REAL a, REAL b)
  CODE
  CASE op
  OF '+'; RETURN a + b
  OF '-'; RETURN a - b
  OF '*'; RETURN a * b
  OF '/'; RETURN CHOOSE(b <> 0, a / b, 0)
  END
  RETURN 0
