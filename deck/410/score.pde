import java.util.Arrays;
import java.util.HashMap;

int fib(int n) {
  int a = 0, b = 1;
  for (int i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
  return a;
}

boolean isPrime(int n) {
  if (n < 2) return false;
  for (int d = 2; d * d <= n; d++) if (n % d == 0) return false;
  return true;
}

String reverseStr(String s) { return new StringBuilder(s).reverse().toString(); }
boolean isPalindrome(String s) { return s.equals(reverseStr(s)); }
long factorial(int n) { long r = 1; for (int i = 2; i <= n; i++) r *= i; return r; }
int binToDec(String b) { return Integer.parseInt(b, 2); }
int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
String guessCheck(int g, int t) { return g < t ? "higher" : (g > t ? "lower" : "correct"); }
float cToF(float c) { return c * 9.0 / 5.0 + 32.0; }
float fToC(float f) { return (f - 32.0) * 5.0 / 9.0; }
String evenOrOdd(int n) { return n % 2 == 0 ? "even" : "odd"; }

float calc(float a, float b, char op) {
  if (op == '+') return a + b;
  if (op == '-') return a - b;
  if (op == '*') return a * b;
  return b != 0 ? a / b : 0;
}

void setup() {
  size(420, 180);
  int[] nums = {9, 2, 7, 4, 1};
  int lo = min(nums), hi = max(nums);
  int[] sorted = sort(nums);
  HashMap<Character, Integer> freq = new HashMap<Character, Integer>();
  for (char c : "syntax42".toCharArray()) freq.put(c, freq.getOrDefault(c, 0) + 1);

  println("score=" + (6 * 7), "fib=" + fib(10), "prime=" + isPrime(29), "pal=" + isPalindrome("radar"));
  println("fact=" + factorial(6), "rev=" + reverseStr("processing"), "bin=" + binToDec("101010"), "sorted0=" + sorted[0]);
  println("gcd=" + gcd(48, 18), "guess=" + guessCheck(40, 42), "min=" + lo, "max=" + hi, "freq=" + freq);
  println("c2f=" + cToF(100), "f2c=" + fToC(212), "parity=" + evenOrOdd(42), "calc=" + calc(21, 2, '*'));

  background(20);
  fill(255, 204, 0);
  textSize(24);
  text("Syntax42: " + (6 * 7), 24, 48);
  for (int i = 0; i < sorted.length; i++) rect(24 + i * 36, 150 - sorted[i] * 10, 24, sorted[i] * 10);
  noLoop();
}
