EXPORT Syntax42 := MODULE
  EXPORT INTEGER Answer() := 6 * 7;

  EXPORT BOOLEAN IsPrime(INTEGER n) := FUNCTION
    DivRec := RECORD INTEGER d; END;
    divs := DATASET(IF(n > 3, SQRT(n) - 1, 0), TRANSFORM(DivRec, SELF.d := COUNTER + 1));
    RETURN n >= 2 AND NOT EXISTS(divs(n % d = 0));
  END;

  EXPORT STRING ReverseStr(STRING s) := FUNCTION
    len := LENGTH(s);
    CharRec := RECORD STRING1 ch; END;
    chars := DATASET(len, TRANSFORM(CharRec, SELF.ch := s[len - COUNTER + 1]));
    RETURN AGGREGATE(chars, STRING, TRANSFORM(STRING, SELF := LEFT + RIGHT.ch), '');
  END;

  EXPORT BOOLEAN IsPalindrome(STRING s) := s = ReverseStr(s);

  EXPORT INTEGER Factorial(INTEGER n) := FUNCTION
    NumRec := RECORD INTEGER v; END;
    ds := DATASET(n, TRANSFORM(NumRec, SELF.v := COUNTER));
    RETURN AGGREGATE(ds, INTEGER, TRANSFORM(INTEGER, SELF := LEFT * RIGHT.v), 1);
  END;

  EXPORT INTEGER BinToDec(STRING bits) := FUNCTION
    BitRec := RECORD INTEGER b; END;
    ds := DATASET(LENGTH(bits), TRANSFORM(BitRec, SELF.b := (INTEGER)bits[COUNTER]));
    RETURN AGGREGATE(ds, INTEGER, TRANSFORM(INTEGER, SELF := LEFT * 2 + RIGHT.b), 0);
  END;

  EXPORT STRING GuessCheck(INTEGER target, INTEGER g) :=
    IF(g < target, 'higher', IF(g > target, 'lower', 'correct'));

  EXPORT REAL8 CToF(REAL8 c) := c * 9.0 / 5.0 + 32.0;
  EXPORT REAL8 FToC(REAL8 f) := (f - 32.0) * 5.0 / 9.0;
  EXPORT STRING EvenOrOdd(INTEGER n) := IF(n % 2 = 0, 'even', 'odd');

  EXPORT REAL8 Calc(STRING1 op, REAL8 a, REAL8 b) := CASE(op,
    '+' => a + b,
    '-' => a - b,
    '*' => a * b,
    '/' => IF(b != 0.0, a / b, 0.0),
    0.0);
END;

NumRec := RECORD INTEGER val; END;
nums := DATASET([{9}, {2}, {7}, {4}, {1}], NumRec);

OUTPUT(Syntax42.Answer(), NAMED('Answer42'));
OUTPUT(Syntax42.IsPrime(29), NAMED('IsPrime29'));
OUTPUT(Syntax42.IsPalindrome('radar'), NAMED('Palindrome'));
OUTPUT(Syntax42.Factorial(6), NAMED('Factorial6'));
OUTPUT(Syntax42.ReverseStr('hello'), NAMED('Reversed'));
OUTPUT(Syntax42.BinToDec('101010'), NAMED('BinToDec'));
OUTPUT(SORT(nums, val), NAMED('Sorted'));
OUTPUT(MIN(nums, val), NAMED('MinVal'));
OUTPUT(MAX(nums, val), NAMED('MaxVal'));
OUTPUT(Syntax42.CToF(100.0), NAMED('TempF'));
OUTPUT(Syntax42.EvenOrOdd(42), NAMED('Parity'));
OUTPUT(Syntax42.Calc('*', 6.0, 7.0), NAMED('Calc'));
