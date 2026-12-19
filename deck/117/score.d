import std.stdio, std.algorithm, std.array, std.conv, std.range, std.typecons;

int answer() pure { return 6 * 7; }

long[] fib(int n) pure {
    long[] seq;
    long a = 0, b = 1;
    foreach (_; 0 .. n) { seq ~= a; auto t = a + b; a = b; b = t; }
    return seq;
}

bool isPrime(int n) pure {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return false;
    return true;
}

string reverseStr(string s) { return s.retro.to!string; }
bool isPalindrome(string s) { return s == reverseStr(s); }

long factorial(int n) pure {
    long acc = 1;
    foreach (i; 2 .. n + 1) acc *= i;
    return acc;
}

int binToDec(string bits) pure { return bits.to!int(2); }
int[] sortNums(const int[] arr) { auto c = arr.dup; c.sort(); return c; }

int gcd(int a, int b) pure {
    while (b != 0) { auto t = a % b; a = b; b = t; }
    return a;
}

string guessCheck(int target, int g) pure {
    return g < target ? "higher" : (g > target ? "lower" : "correct");
}

Tuple!(int, int) minMax(const int[] arr) pure {
    return tuple(arr.minElement, arr.maxElement);
}

int[dchar] charFreq(string s) pure {
    int[dchar] freq;
    foreach (dchar c; s) freq[c]++;
    return freq;
}

double cToF(double c) pure { return c * 9.0 / 5.0 + 32.0; }
double fToC(double f) pure { return (f - 32.0) * 5.0 / 9.0; }
string evenOrOdd(int n) pure { return n % 2 == 0 ? "even" : "odd"; }

double calc(char op, double a, double b) pure {
    final switch (op) {
        case '+': return a + b; case '-': return a - b;
        case '*': return a * b; case '/': return b != 0 ? a / b : 0.0;
    }
}

void main() {
    auto nums = [9, 2, 7, 4, 1];
    writeln("ans=", answer(), " fib=", fib(8), " prime=", isPrime(29), " pal=", isPalindrome("radar"));
    writeln("fact=", factorial(6), " rev=", reverseStr("hello"), " bin=", binToDec("101010"));
    writeln("sort=", sortNums(nums), " gcd=", gcd(84, 30), " guess=", guessCheck(42, 42));
    writeln("minmax=", minMax(nums), " freq=", charFreq("syntax42"), " f=", cToF(100), " parity=", evenOrOdd(42), " calc=", calc('*', 6, 7));
}
