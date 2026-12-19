MODULE Score;
IMPORT StdLog;

PROCEDURE Answer*(): INTEGER;
BEGIN RETURN 6 * 7
END Answer;

PROCEDURE Fib*(n: INTEGER): INTEGER;
VAR a, b, t, i: INTEGER;
BEGIN
  a := 0; b := 1;
  FOR i := 1 TO n DO t := a + b; a := b; b := t END;
  RETURN a
END Fib;

PROCEDURE IsPrime*(n: INTEGER): BOOLEAN;
VAR d: INTEGER;
BEGIN
  IF n < 2 THEN RETURN FALSE END;
  d := 2;
  WHILE d * d <= n DO
    IF n MOD d = 0 THEN RETURN FALSE END;
    INC(d)
  END;
  RETURN TRUE
END IsPrime;

PROCEDURE ReverseStr*(IN s: ARRAY OF CHAR; OUT out: ARRAY OF CHAR);
VAR i, n: INTEGER;
BEGIN
  n := LEN(s$);
  FOR i := 0 TO n - 1 DO out[i] := s[n - 1 - i] END;
  out[n] := 0X
END ReverseStr;

PROCEDURE IsPalindrome*(IN s: ARRAY OF CHAR): BOOLEAN;
VAR i, j: INTEGER;
BEGIN
  i := 0; j := LEN(s$) - 1;
  WHILE i < j DO
    IF s[i] # s[j] THEN RETURN FALSE END;
    INC(i); DEC(j)
  END;
  RETURN TRUE
END IsPalindrome;

PROCEDURE Factorial*(n: INTEGER): INTEGER;
VAR acc, i: INTEGER;
BEGIN
  acc := 1;
  FOR i := 2 TO n DO acc := acc * i END;
  RETURN acc
END Factorial;

PROCEDURE BinToDec*(IN bits: ARRAY OF CHAR): INTEGER;
VAR v, i: INTEGER;
BEGIN
  v := 0;
  FOR i := 0 TO LEN(bits$) - 1 DO
    v := v * 2 + (ORD(bits[i]) - ORD("0"))
  END;
  RETURN v
END BinToDec;

PROCEDURE Sort*(VAR a: ARRAY OF INTEGER);
VAR i, j, key: INTEGER;
BEGIN
  FOR i := 1 TO LEN(a) - 1 DO
    key := a[i]; j := i - 1;
    WHILE (j >= 0) & (a[j] > key) DO a[j + 1] := a[j]; DEC(j) END;
    a[j + 1] := key
  END
END Sort;

PROCEDURE Gcd*(a, b: INTEGER): INTEGER;
VAR t: INTEGER;
BEGIN
  WHILE b # 0 DO t := a MOD b; a := b; b := t END;
  RETURN a
END Gcd;

PROCEDURE GuessCheck*(target, g: INTEGER; OUT msg: ARRAY OF CHAR);
BEGIN
  IF g < target THEN msg := "higher"
  ELSIF g > target THEN msg := "lower"
  ELSE msg := "correct" END
END GuessCheck;

PROCEDURE MinMax*(IN a: ARRAY OF INTEGER; OUT mn, mx: INTEGER);
VAR i: INTEGER;
BEGIN
  mn := a[0]; mx := a[0];
  FOR i := 1 TO LEN(a) - 1 DO
    IF a[i] < mn THEN mn := a[i] END;
    IF a[i] > mx THEN mx := a[i] END
  END
END MinMax;

PROCEDURE CToF*(c: REAL): REAL; BEGIN RETURN c * 9.0 / 5.0 + 32.0 END CToF;
PROCEDURE FToC*(f: REAL): REAL; BEGIN RETURN (f - 32.0) * 5.0 / 9.0 END FToC;
PROCEDURE EvenOrOdd*(n: INTEGER): BOOLEAN; BEGIN RETURN n MOD 2 = 0 END EvenOrOdd;

PROCEDURE Calc*(op: CHAR; a, b: REAL): REAL;
BEGIN
  CASE op OF
  | "+": RETURN a + b
  | "-": RETURN a - b
  | "*": RETURN a * b
  | "/": IF b # 0.0 THEN RETURN a / b ELSE RETURN 0.0 END
  END
END Calc;

PROCEDURE Run*;
VAR nums: ARRAY 5 OF INTEGER; mn, mx: INTEGER; rev, msg: ARRAY 32 OF CHAR;
BEGIN
  nums[0] := 9; nums[1] := 2; nums[2] := 7; nums[3] := 4; nums[4] := 1;
  MinMax(nums, mn, mx); Sort(nums); ReverseStr("hello", rev); GuessCheck(42, 42, msg);
  StdLog.Int(Answer()); StdLog.Int(Fib(10)); StdLog.Int(Factorial(6));
  StdLog.Int(BinToDec("101010")); StdLog.Int(Gcd(84, 30)); StdLog.String(rev); StdLog.Ln
END Run;

END Score.
