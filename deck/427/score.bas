DECLARE FUNCTION Fib& (n AS INTEGER)
DECLARE FUNCTION IsPrime% (n AS INTEGER)
DECLARE FUNCTION ReverseStr$ (s AS STRING)
DECLARE FUNCTION IsPalindrome% (s AS STRING)
DECLARE FUNCTION Factorial& (n AS INTEGER)
DECLARE FUNCTION BinToDec& (b AS STRING)
DECLARE SUB SortArr (arr() AS INTEGER)
DECLARE FUNCTION Gcd% (a AS INTEGER, b AS INTEGER)
DECLARE FUNCTION GuessCheck$ (g AS INTEGER, target AS INTEGER)
DECLARE FUNCTION CtoF# (c AS DOUBLE)
DECLARE FUNCTION FtoC# (f AS DOUBLE)
DECLARE FUNCTION EvenOrOdd$ (n AS INTEGER)
DECLARE FUNCTION Calc# (a AS DOUBLE, b AS DOUBLE, op AS STRING)

DIM nums(4) AS INTEGER
nums(0) = 9: nums(1) = 2: nums(2) = 7: nums(3) = 4: nums(4) = 1
lo% = nums(0): hi% = nums(0)
FOR i% = 1 TO 4
  IF nums(i%) < lo% THEN lo% = nums(i%)
  IF nums(i%) > hi% THEN hi% = nums(i%)
NEXT i%
CALL SortArr(nums())

DIM freq(255) AS INTEGER
txt$ = "syntax42"
FOR i% = 1 TO LEN(txt$)
  code% = ASC(MID$(txt$, i%, 1))
  freq(code%) = freq(code%) + 1
NEXT i%

PRINT "score="; 6 * 7; " fib="; Fib&(10); " prime="; IsPrime%(29); " pal="; IsPalindrome%("radar")
PRINT "fact="; Factorial&(6); " rev="; ReverseStr$("qbasic"); " bin="; BinToDec&("101010")
PRINT "sorted0="; nums(0); " gcd="; Gcd%(48, 18); " guess="; GuessCheck$(40, 42)
PRINT "min="; lo%; " max="; hi%; " freq4="; freq(ASC("4")); " c2f="; CtoF#(100)
PRINT "f2c="; FtoC#(212); " parity="; EvenOrOdd$(42); " calc="; Calc#(21, 2, "*")
END

FUNCTION Fib& (n AS INTEGER)
  DIM a AS LONG, b AS LONG, t AS LONG, i AS INTEGER
  a = 0: b = 1
  FOR i = 1 TO n: t = a + b: a = b: b = t: NEXT i
  Fib& = a
END FUNCTION

FUNCTION IsPrime% (n AS INTEGER)
  DIM d AS INTEGER
  IF n < 2 THEN IsPrime% = 0: EXIT FUNCTION
  d = 2
  DO WHILE d * d <= n
    IF n MOD d = 0 THEN IsPrime% = 0: EXIT FUNCTION
    d = d + 1
  LOOP
  IsPrime% = -1
END FUNCTION

FUNCTION ReverseStr$ (s AS STRING)
  DIM r AS STRING, i AS INTEGER
  r = ""
  FOR i = LEN(s) TO 1 STEP -1: r = r + MID$(s, i, 1): NEXT i
  ReverseStr$ = r
END FUNCTION

FUNCTION IsPalindrome% (s AS STRING)
  IsPalindrome% = (s = ReverseStr$(s))
END FUNCTION

FUNCTION Factorial& (n AS INTEGER)
  DIM r AS LONG, i AS INTEGER
  r = 1
  FOR i = 2 TO n: r = r * i: NEXT i
  Factorial& = r
END FUNCTION

FUNCTION BinToDec& (b AS STRING)
  DIM v AS LONG, i AS INTEGER
  v = 0
  FOR i = 1 TO LEN(b)
    v = v * 2 + ABS(MID$(b, i, 1) = "1")
  NEXT i
  BinToDec& = v
END FUNCTION

SUB SortArr (arr() AS INTEGER)
  DIM i AS INTEGER, j AS INTEGER, t AS INTEGER
  FOR i = LBOUND(arr) TO UBOUND(arr) - 1
    FOR j = i + 1 TO UBOUND(arr)
      IF arr(j) < arr(i) THEN t = arr(i): arr(i) = arr(j): arr(j) = t
    NEXT j
  NEXT i
END SUB

FUNCTION Gcd% (a AS INTEGER, b AS INTEGER)
  DIM t AS INTEGER
  DO WHILE b <> 0: t = a MOD b: a = b: b = t: LOOP
  Gcd% = a
END FUNCTION

FUNCTION GuessCheck$ (g AS INTEGER, target AS INTEGER)
  IF g < target THEN
    GuessCheck$ = "higher"
  ELSEIF g > target THEN
    GuessCheck$ = "lower"
  ELSE
    GuessCheck$ = "correct"
  END IF
END FUNCTION

FUNCTION CtoF# (c AS DOUBLE): CtoF# = c * 9# / 5# + 32#: END FUNCTION
FUNCTION FtoC# (f AS DOUBLE): FtoC# = (f - 32#) * 5# / 9#: END FUNCTION
FUNCTION EvenOrOdd$ (n AS INTEGER): IF n MOD 2 = 0 THEN EvenOrOdd$ = "even" ELSE EvenOrOdd$ = "odd" END FUNCTION

FUNCTION Calc# (a AS DOUBLE, b AS DOUBLE, op AS STRING)
  SELECT CASE op
    CASE "+": Calc# = a + b
    CASE "-": Calc# = a - b
    CASE "*": Calc# = a * b
    CASE "/": IF b <> 0 THEN Calc# = a / b ELSE Calc# = 0
  END SELECT
END FUNCTION
