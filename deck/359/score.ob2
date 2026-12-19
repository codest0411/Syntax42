MODULE Score;
IMPORT Out;

PROCEDURE Answer(): INTEGER;
BEGIN RETURN 6 * 7 END Answer;

PROCEDURE Fib(n: INTEGER): INTEGER;
VAR a, b, t, i: INTEGER;
BEGIN
  a := 0; b := 1;
  FOR i := 1 TO n DO t := a + b; a := b; b := t END;
  RETURN a
END Fib;

PROCEDURE IsPrime(n: INTEGER): BOOLEAN;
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

PROCEDURE ReverseStr(s: ARRAY OF CHAR; VAR out: ARRAY OF CHAR);
VAR i, len: INTEGER;
BEGIN
  len := 0; WHILE s[len] # 0X DO INC(len) END;
  FOR i := 0 TO len - 1 DO out[i] := s[len - 1 - i] END;
  out[len] := 0X
END ReverseStr;

PROCEDURE IsPalindrome(s: ARRAY OF CHAR): BOOLEAN;
VAR i, len: INTEGER;
BEGIN
  len := 0; WHILE s[len] # 0X DO INC(len) END;
  FOR i := 0 TO len DIV 2 - 1 DO IF s[i] # s[len - 1 - i] THEN RETURN FALSE END END;
  RETURN TRUE
END IsPalindrome;

PROCEDURE Factorial(n: INTEGER): LONGINT;
VAR i: INTEGER; r: LONGINT;
BEGIN
  r := 1; FOR i := 2 TO n DO r := r * i END; RETURN r
END Factorial;

PROCEDURE BinToDec(s: ARRAY OF CHAR): INTEGER;
VAR i, acc: INTEGER;
BEGIN
  i := 0; acc := 0;
  WHILE s[i] # 0X DO acc := acc * 2 + (ORD(s[i]) - ORD('0')); INC(i) END;
  RETURN acc
END BinToDec;

PROCEDURE SortArray(VAR a: ARRAY OF INTEGER);
VAR i, j, t: INTEGER;
BEGIN
  FOR i := 0 TO LEN(a) - 2 DO
    FOR j := 0 TO LEN(a) - 2 - i DO
      IF a[j] > a[j + 1] THEN t := a[j]; a[j] := a[j + 1]; a[j + 1] := t END
    END
  END
END SortArray;

PROCEDURE Gcd(a, b: INTEGER): INTEGER;
VAR t: INTEGER;
BEGIN
  WHILE b # 0 DO t := a MOD b; a := b; b := t END;
  RETURN ABS(a)
END Gcd;

PROCEDURE GuessCheck(secret, guess: INTEGER);
BEGIN
  IF guess < secret THEN Out.String("higher")
  ELSIF guess > secret THEN Out.String("lower")
  ELSE Out.String("correct") END
END GuessCheck;

PROCEDURE MinMax(a: ARRAY OF INTEGER; VAR mn, mx: INTEGER);
VAR i: INTEGER;
BEGIN
  mn := a[0]; mx := a[0];
  FOR i := 1 TO LEN(a) - 1 DO
    IF a[i] < mn THEN mn := a[i] END; IF a[i] > mx THEN mx := a[i] END
  END
END MinMax;

PROCEDURE CharFreq(s: ARRAY OF CHAR; VAR freq: ARRAY OF INTEGER);
VAR i: INTEGER;
BEGIN
  FOR i := 0 TO LEN(freq) - 1 DO freq[i] := 0 END;
  i := 0; WHILE s[i] # 0X DO INC(freq[ORD(s[i])]); INC(i) END
END CharFreq;

PROCEDURE CtoF(c: REAL): REAL; BEGIN RETURN c * 9.0 / 5.0 + 32.0 END CtoF;
PROCEDURE FtoC(f: REAL): REAL; BEGIN RETURN (f - 32.0) * 5.0 / 9.0 END FtoC;
PROCEDURE IsEven(n: INTEGER): BOOLEAN; BEGIN RETURN (n MOD 2) = 0 END IsEven;

PROCEDURE Calc(a, b: INTEGER; op: CHAR): INTEGER;
BEGIN
  CASE op OF '+': RETURN a + b | '-': RETURN a - b | '*': RETURN a * b
  | '/': IF b # 0 THEN RETURN a DIV b END ELSE RETURN 0 END
END Calc;

VAR nums: ARRAY 5 OF INTEGER; freq: ARRAY 256 OF INTEGER; rev: ARRAY 32 OF CHAR; mn, mx: INTEGER;
BEGIN
  nums[0] := 9; nums[1] := 3; nums[2] := 7; nums[3] := 1; nums[4] := 5;
  SortArray(nums); MinMax(nums, mn, mx); ReverseStr("Oberon", rev); CharFreq("oberon", freq);
  Out.Int(Answer(), 0); Out.Char(' '); Out.Int(Fib(10), 0); Out.Char(' ');
  Out.Int(BinToDec("101010"), 0); Out.Char(' '); Out.Int(Gcd(84, 30), 0); Out.Char(' ');
  GuessCheck(42, 40); Out.Char(' '); Out.Int(Calc(6, 7, '*'), 0); Out.Ln
END Score.
