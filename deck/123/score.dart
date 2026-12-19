int answer() => 6 * 7;

List<int> fib(int n) {
  final seq = <int>[];
  var (a, b) = (0, 1);
  for (var i = 0; i < n; i++) {
    seq.add(a);
    (a, b) = (b, a + b);
  }
  return seq;
}

bool isPrime(int n) {
  if (n < 2) return false;
  for (var d = 2; d * d <= n; d++) {
    if (n % d == 0) return false;
  }
  return true;
}

String reverseStr(String s) => s.split('').reversed.join();
bool isPalindrome(String s) => s == reverseStr(s);

int factorial(int n) {
  var acc = 1;
  for (var i = 2; i <= n; i++) acc *= i;
  return acc;
}

int binToDec(String bits) => int.parse(bits, radix: 2);
List<int> sortNums(List<int> arr) => [...arr]..sort();

int gcd(int a, int b) {
  while (b != 0) (a, b) = (b, a % b);
  return a;
}

String guessCheck(int target, int g) =>
    g < target ? 'higher' : (g > target ? 'lower' : 'correct');

(int, int) minMax(List<int> arr) {
  var mn = arr.first, mx = arr.first;
  for (final v in arr.skip(1)) {
    if (v < mn) mn = v;
    if (v > mx) mx = v;
  }
  return (mn, mx);
}

Map<String, int> charFreq(String s) {
  final freq = <String, int>{};
  for (var i = 0; i < s.length; i++) {
    freq.update(s[i], (v) => v + 1, ifAbsent: () => 1);
  }
  return freq;
}

double cToF(double c) => c * 9 / 5 + 32;
double fToC(double f) => (f - 32) * 5 / 9;
String evenOrOdd(int n) => n.isEven ? 'even' : 'odd';

double? calc(String op, double a, double b) => switch (op) {
  '+' => a + b,
  '-' => a - b,
  '*' => a * b,
  '/' => b == 0 ? null : a / b,
  _ => null,
};

void main() {
  final nums = [9, 2, 7, 4, 1];
  final (mn, mx) = minMax(nums);
  print('42=${answer()} fib=${fib(8)} prime=${isPrime(29)} pal=${isPalindrome("radar")}');
  print('fact=${factorial(6)} rev=${reverseStr("hello")} bin=${binToDec("101010")}');
  print('sort=${sortNums(nums)} gcd=${gcd(84, 30)} guess=${guessCheck(42, 42)}');
  print('min=$mn max=$mx freq=${charFreq("syntax42")} f=${cToF(100)} c=${fToC(212)} parity=${evenOrOdd(42)} calc=${calc("*", 6, 7)}');
}
