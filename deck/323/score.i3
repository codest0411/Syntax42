INTERFACE Score;

CONST
  Answer = 6 * 7;

TYPE
  IntArray = ARRAY OF INTEGER;
  CharFreqTable = ARRAY CHAR OF CARDINAL;
  CalcOp = {Add, Sub, Mul, Div};
  GuessOutcome = {Higher, Lower, Correct};
  MinMaxPair = RECORD min, max: INTEGER; END;

(* 1. Return 6 * 7 = 42 *)
PROCEDURE GetAnswer(): INTEGER;

(* 2. Compute the n-th Fibonacci number *)
PROCEDURE Fibonacci(n: CARDINAL): CARDINAL;

(* 3. Check whether n is prime *)
PROCEDURE IsPrime(n: CARDINAL): BOOLEAN;

(* 4. Check whether text is a palindrome *)
PROCEDURE IsPalindrome(text: TEXT): BOOLEAN;

(* 5. Compute n! *)
PROCEDURE Factorial(n: CARDINAL): CARDINAL;

(* 6. Reverse a string *)
PROCEDURE ReverseText(text: TEXT): TEXT;

(* 7. Convert a binary string to decimal *)
PROCEDURE BinToDec(bits: TEXT): CARDINAL;

(* 8. Sort an integer array in-place *)
PROCEDURE SortInts(VAR arr: IntArray);

(* 9. Compute greatest common divisor of a and b *)
PROCEDURE Gcd(a, b: CARDINAL): CARDINAL;

(* 10. Compare guess against secret *)
PROCEDURE GuessCheck(secret, guess: INTEGER): GuessOutcome;

(* 11. Find minimum and maximum of an integer array *)
PROCEDURE FindMinMax(READONLY arr: IntArray): MinMaxPair;

(* 12. Count character frequencies in text *)
PROCEDURE CountChars(text: TEXT; VAR counts: CharFreqTable);

(* 13. Convert Celsius <-> Fahrenheit *)
PROCEDURE CtoF(c: LONGREAL): LONGREAL;
PROCEDURE FtoC(f: LONGREAL): LONGREAL;

(* 14. Check whether n is even *)
PROCEDURE IsEven(n: INTEGER): BOOLEAN;

(* 15. Evaluate +, -, *, / *)
PROCEDURE Calc(a, b: LONGREAL; op: CalcOp): LONGREAL;

END Score.
