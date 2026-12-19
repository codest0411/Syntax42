module Syntax42

import IO;
import List;
import String;
import Map;
import util::Math;

int fib(int n) {
    int a = 0; int b = 1;
    for (int _ <- [0..n]) { int t = a + b; a = b; b = t; }
    return a;
}

bool isPrime(int n) {
    if (n < 2) return false;
    int d = 2;
    while (d * d <= n) { if (n % d == 0) return false; d += 1; }
    return true;
}

bool isPalindrome(str s) = s == reverse(s);
int factorial(int n) = (1 | it * i | int i <- [1..n + 1]);

int binToDec(str b) {
    int v = 0;
    for (int i <- [0..size(b)]) v = v * 2 + (b[i] == "1" ? 1 : 0);
    return v;
}

int gcd(int a, int b) = b == 0 ? a : gcd(b, a % b);
str guessCheck(int g, int tgt) = g < tgt ? "higher" : (g > tgt ? "lower" : "correct");
tuple[int, int] minMax(list[int] xs) = <min(xs), max(xs)>;

map[str, int] charFreq(str s) {
    map[str, int] m = ();
    for (int i <- [0..size(s)]) {
        str ch = s[i];
        m[ch] = (ch in m ? m[ch] : 0) + 1;
    }
    return m;
}

real cToF(real c) = c * 9.0 / 5.0 + 32.0;
real fToC(real f) = (f - 32.0) * 5.0 / 9.0;
str evenOrOdd(int n) = n % 2 == 0 ? "even" : "odd";

real calc(real a, real b, str op) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b != 0.0 ? a / b : 0.0;
    }
    return 0.0;
}

void main() {
    list[int] nums = [9, 2, 7, 4, 1];
    <lo, hi> = minMax(nums);
    println("score=<6 * 7> fib=<fib(10)> prime=<isPrime(29)> pal=<isPalindrome("radar")>");
    println("fact=<factorial(6)> rev=<reverse("rascal")> bin=<binToDec("101010")> sorted=<sort(nums)>");
    println("gcd=<gcd(48, 18)> guess=<guessCheck(40, 42)> min=<lo> max=<hi> freq=<charFreq("syntax42")>");
    println("c2f=<cToF(100.0)> f2c=<fToC(212.0)> parity=<evenOrOdd(42)> calc=<calc(21.0, 2.0, "*")>");
}
