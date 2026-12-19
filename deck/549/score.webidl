enum GuessOutcome {
  "higher",
  "lower",
  "correct"
};

enum Parity {
  "even",
  "odd"
};

enum CalcOperator {
  "+",
  "-",
  "*",
  "/"
};

dictionary MinMaxResult {
  required long min;
  required long max;
};

typedef record<DOMString, unsigned long> CharFrequencyMap;

[Exposed=Window]
interface Syntax42 {
  const long SCORE = 42;
  readonly attribute long answer;

  sequence<unsigned long> fibonacci(unsigned long count);
  boolean isPrime(long value);
  boolean isPalindrome(DOMString text);
  unsigned long long factorial(unsigned long n);
  DOMString reverseString(DOMString text);
  unsigned long binaryToDecimal(DOMString bits);
  sequence<long> sortNumbers(sequence<long> numbers);
  unsigned long gcd(long a, long b);
  GuessOutcome checkGuess(long secret, long guess);
  MinMaxResult minMax(sequence<long> numbers);
  CharFrequencyMap charFrequency(DOMString text);
  double celsiusToFahrenheit(double celsius);
  double fahrenheitToCelsius(double fahrenheit);
  Parity evenOrOdd(long value);
  double calculate(double a, double b, CalcOperator op);
};
