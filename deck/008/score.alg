BEGIN
  PROC answer42 = INT: 6 * 7;

  PROC fibonacci = (INT n) INT:
  BEGIN
    INT a := 0, b := 1, next;
    FOR i TO n DO
      next := a + b;
      a := b;
      b := next
    OD;
    a
  END;

  PROC is prime = (INT n) BOOL:
  BEGIN
    BOOL ok := n >= 2;
    FOR d FROM 2 WHILE ok AND d * d <= n DO
      IF n MOD d = 0 THEN ok := FALSE FI
    OD;
    ok
  END;

  PROC reverse str = (STRING s) STRING:
  BEGIN
    STRING out := "";
    FOR i FROM UPB s BY -1 TO LWB s DO
      out +:= s[i]
    OD;
    out
  END;

  PROC is palindrome = (STRING s) BOOL:
    s = reverse str(s);

  PROC factorial = (INT n) INT:
  BEGIN
    INT acc := 1;
    FOR i FROM 2 TO n DO acc *:= i OD;
    acc
  END;

  PROC bin to dec = (STRING bits) INT:
  BEGIN
    INT val := 0;
    FOR i FROM LWB bits TO UPB bits DO
      val := val * 2 + (bits[i] = "1" | 1 | 0)
    OD;
    val
  END;

  PROC sort array = (REF[]INT arr) VOID:
  BEGIN
    INT n := UPB arr;
    FOR i FROM LWB arr TO n - 1 DO
      FOR j FROM LWB arr TO n - i DO
        IF arr[j] > arr[j + 1] THEN
          INT tmp := arr[j]; arr[j] := arr[j + 1]; arr[j + 1] := tmp
        FI
      OD
    OD
  END;

  PROC gcd = (INT x, y) INT:
  BEGIN
    INT a := x, b := y;
    WHILE b /= 0 DO
      INT t := a MOD b; a := b; b := t
    OD;
    a
  END;

  PROC guess check = (INT guess, target) STRING:
    IF guess < target THEN "higher"
    ELIF guess > target THEN "lower"
    ELSE "correct"
    FI;

  PROC min max = ([]INT arr, REF INT lo, hi) VOID:
  BEGIN
    lo := arr[LWB arr]; hi := lo;
    FOR i FROM LWB arr + 1 TO UPB arr DO
      IF arr[i] < lo THEN lo := arr[i] FI;
      IF arr[i] > hi THEN hi := arr[i] FI
    OD
  END;

  PROC char freq = (STRING s) []INT:
  BEGIN
    [0:255]INT counts;
    FOR i FROM 0 TO 255 DO counts[i] := 0 OD;
    FOR i FROM LWB s TO UPB s DO counts[ABS s[i]] +:= 1 OD;
    counts
  END;

  PROC c to f = (REAL c) REAL: (c * 9.0 / 5.0) + 32.0;

  PROC even or odd = (INT n) STRING:
    (n MOD 2 = 0 | "even" | "odd");

  PROC calc = (REAL a, b, CHAR op) REAL:
    IF op = "+" THEN a + b
    ELIF op = "-" THEN a - b
    ELIF op = "*" THEN a * b
    ELIF op = "/" AND b /= 0.0 THEN a / b
    ELSE 0.0
    FI;

  [5]INT nums := (42, 7, 19, 3, 25);
  sort array(nums);
  INT lo, hi;
  min max(nums, lo, hi);
  print((answer42, fibonacci(8), is prime(17), factorial(6), bin to dec("101010"), gcd(42, 30), lo, hi, newline))
END
