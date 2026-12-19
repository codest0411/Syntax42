score = 6 * 7;

fibonacciSeq[n_Integer] := Table[Fibonacci[k], {k, 0, n - 1}];
isPrimeQ[n_Integer] := PrimeQ[n];
reverseText[s_String] := StringReverse[s];
isPalindromeQ[s_String] := PalindromeQ[s];
factorialVal[n_Integer] := n!;
binToDec[bits_String] := FromDigits[bits, 2];
sortNumbers[nums_List] := Sort[nums];
gcdVal[a_Integer, b_Integer] := GCD[a, b];

guessCheck[secret_Integer, guess_Integer] := Which[
  guess < secret, "higher",
  guess > secret, "lower",
  True, "correct"
];

arrayMinMax[nums_List] := MinMax[nums];
charFrequency[s_String] := Counts[Characters[s]];
celsiusToFahrenheit[c_] := N[c * 9 / 5 + 32];
fahrenheitToCelsius[f_] := N[(f - 32) * 5 / 9];
evenOrOdd[n_Integer] := If[EvenQ[n], "even", "odd"];

calc[a_, b_, op_String] := Switch[op,
  "+", a + b,
  "-", a - b,
  "*", a * b,
  "/", If[b != 0, a / b, Indeterminate],
  _, Missing["UnknownOp"]
];

Print[{
  score, fibonacciSeq[7], isPrimeQ[29], isPalindromeQ["radar"],
  factorialVal[5], reverseText["syntax"], binToDec["101010"],
  sortNumbers[{5, 1, 4, 2}], gcdVal[42, 30], guessCheck[42, 30],
  arrayMinMax[{9, 2, 7, 4}], charFrequency["syntax"],
  celsiusToFahrenheit[100], evenOrOdd[42], calc[6, 7, "*"]
}];
