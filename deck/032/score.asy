size(260, 140);

int answer42() { return 6 * 7; }

int[] fibonacci(int count) {
  int[] seq;
  int a = 0, b = 1;
  for (int i = 0; i < count; ++i) {
    seq.push(a);
    int nxt = a + b;
    a = b;
    b = nxt;
  }
  return seq;
}

bool isPrime(int n) {
  if (n < 2) return false;
  for (int d = 2; d * d <= n; ++d) {
    if (n % d == 0) return false;
  }
  return true;
}

string reverseStr(string s) {
  string out = "";
  for (int i = length(s) - 1; i >= 0; --i) {
    out += substr(s, i, 1);
  }
  return out;
}

bool isPalindrome(string s) {
  string low = downcase(s);
  return low == reverseStr(low);
}

int factorial(int n) {
  int acc = 1;
  for (int i = 2; i <= n; ++i) acc *= i;
  return acc;
}

int binToDec(string bits) {
  int val = 0;
  for (int i = 0; i < length(bits); ++i) {
    val = val * 2 + (substr(bits, i, 1) == "1" ? 1 : 0);
  }
  return val;
}

int gcd(int a, int b) {
  while (b != 0) {
    int t = a % b;
    a = b;
    b = t;
  }
  return a;
}

string guessCheck(int guess, int target) {
  if (guess < target) return "higher";
  if (guess > target) return "lower";
  return "correct";
}

pair minMax(int[] xs) {
  int lo = xs[0], hi = xs[0];
  for (int v : xs) {
    if (v < lo) lo = v;
    if (v > hi) hi = v;
  }
  return (lo, hi);
}

int[string] charFreq(string s) {
  int[string] counts;
  for (int i = 0; i < length(s); ++i) {
    string ch = substr(s, i, 1);
    counts[ch] = counts.initialized(ch) ? counts[ch] + 1 : 1;
  }
  return counts;
}

real cToF(real c) { return (c * 9.0 / 5.0) + 32.0; }
string evenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

real calc(real a, real b, string op) {
  if (op == "+") return a + b;
  if (op == "-") return a - b;
  if (op == "*") return a * b;
  if (op == "/" && b != 0) return a / b;
  return 0.0;
}

int[] fibs = fibonacci(8);
int[] sorted = sort(new int[] {42, 7, 19, 3, 25});
for (int i = 0; i < fibs.length; ++i) {
  filldraw(box((i, 0), (i + 0.7, fibs[i])), paleblue, blue);
}
label("42=" + string(answer42()) + " fact=" + string(factorial(6)), (3.5, 16));
write(answer42(), isPrime(17), isPalindrome("Racecar"), binToDec("101010"), gcd(42, 30), sorted);
