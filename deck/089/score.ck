fun int answer() { return 6 * 7; }

fun int[] fib(int n) {
    int seq[n];
    0 => int a; 1 => int b;
    for (0 => int i; i < n; i++) {
        a => seq[i];
        a + b => int next; b => a; next => b;
    }
    return seq;
}

fun int isPrime(int n) {
    if (n < 2) return 0;
    for (2 => int d; d * d <= n; d++) if (n % d == 0) return 0;
    return 1;
}

fun string reverseStr(string s) {
    "" => string out;
    for (s.length() - 1 => int i; i >= 0; i--) {
        out + s.substring(i, 1) => out;
    }
    return out;
}

fun int isPalindrome(string s) { return s == reverseStr(s); }

fun int factorial(int n) {
    1 => int acc;
    for (2 => int i; i <= n; i++) i *=> acc;
    return acc;
}

fun int binToDec(string bits) {
    0 => int val;
    for (0 => int i; i < bits.length(); i++) {
        val * 2 + (bits.substring(i, 1) == "1" ? 1 : 0) => val;
    }
    return val;
}

fun void sortArr(int a[]) {
    for (1 => int i; i < a.size(); i++) {
        a[i] => int key; i - 1 => int j;
        while (j >= 0 && a[j] > key) { a[j] => a[j + 1]; j--; }
        key => a[j + 1];
    }
}

fun int gcd(int a, int b) {
    while (b != 0) { a % b => int t; b => a; t => b; }
    return a;
}

fun string guessCheck(int target, int g) {
    if (g < target) return "higher";
    if (g > target) return "lower";
    return "correct";
}

fun int[] minMax(int a[]) {
    a[0] => int mn; a[0] => int mx;
    for (1 => int i; i < a.size(); i++) {
        if (a[i] < mn) a[i] => mn;
        if (a[i] > mx) a[i] => mx;
    }
    return [mn, mx];
}

fun float cToF(float c) { return c * 9.0 / 5.0 + 32.0; }
fun float fToC(float f) { return (f - 32.0) * 5.0 / 9.0; }
fun string evenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

fun float calc(string op, float a, float b) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0.0) return a / b;
    return 0.0;
}

<<< answer(), isPrime(29), isPalindrome("radar"), factorial(6), reverseStr("hello") >>>;
<<< binToDec("101010"), gcd(84, 30), guessCheck(42, 42), cToF(100.0), evenOrOdd(42), calc("*", 6, 7) >>>;

SinOsc osc => dac;
0.2 => osc.gain;
fib(7) @=> int notes[];
for (0 => int i; i < notes.size(); i++) {
    Std.mtof(60 + notes[i]) => osc.freq;
    120::ms => now;
}
