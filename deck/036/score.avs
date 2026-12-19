function Answer42() {
    return 6 * 7
}

function Fib(int n, int "a", int "b") {
    a = Default(a, 0)
    b = Default(b, 1)
    return (n <= 0) ? a : Fib(n - 1, b, a + b)
}

function IsPrimeLoop(int n, int d) {
    return (d * d > n) ? true : ((n % d == 0) ? false : IsPrimeLoop(n, d + 1))
}

function IsPrime(int n) {
    return (n < 2) ? false : IsPrimeLoop(n, 2)
}

function ReverseStr(string s) {
    return (StrLen(s) <= 1) ? s : ReverseStr(MidStr(s, 2)) + LeftStr(s, 1)
}

function IsPalindrome(string s) {
    low = LCase(s)
    return low == ReverseStr(low)
}

function Factorial(int n) {
    return (n <= 1) ? 1 : n * Factorial(n - 1)
}

function BinToDec(string bits, int "acc") {
    acc = Default(acc, 0)
    return (StrLen(bits) == 0) ? acc : BinToDec(MidStr(bits, 2), acc * 2 + (LeftStr(bits, 1) == "1" ? 1 : 0))
}

function Gcd(int a, int b) {
    return (b == 0) ? a : Gcd(b, a % b)
}

function GuessCheck(int guess, int target) {
    return (guess < target) ? "higher" : ((guess > target) ? "lower" : "correct")
}

function CToF(float c) {
    return (c * 9.0 / 5.0) + 32.0
}

function EvenOrOdd(int n) {
    return (n % 2 == 0) ? "even" : "odd"
}

function Calc(float a, float b, string op) {
    return (op == "+") ? (a + b) : \
           (op == "-") ? (a - b) : \
           (op == "*") ? (a * b) : \
           (op == "/" && b != 0) ? (a / b) : 0.0
}

clip = BlankClip(length=24, width=640, height=360, fps=24, color=$101820)
summary = "42=" + String(Answer42()) + " | Fib(8)=" + String(Fib(8)) + " | Prime(17)=" + String(IsPrime(17))
details = "Fact(6)=" + String(Factorial(6)) + " | Bin=" + String(BinToDec("101010")) + " | GCD=" + String(Gcd(42, 30))
extra = "Pal=" + String(IsPalindrome("Racecar")) + " | 25C=" + String(CToF(25.0)) + "F | " + EvenOrOdd(42)

clip.Subtitle(summary, y=80, size=24, text_color=$FFFFFF)
Subtitle(details, y=140, size=22, text_color=$88DDFF)
Subtitle(extra + " | Calc=" + String(Calc(6.0, 7.0, "*")), y=200, size=22, text_color=$AAFFAA)
