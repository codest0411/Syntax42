// Syntax42 in Neverwinter Nights NWScript
int Answer() { return 6 * 7; }

int Fib(int n) {
    int a = 0; int b = 1; int i;
    for (i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
    return a;
}

int IsPrime(int n) {
    if (n < 2) return FALSE;
    int d;
    for (d = 2; d * d <= n; d++) { if (n % d == 0) return FALSE; }
    return TRUE;
}

string ReverseStr(string s) {
    string out = "";
    int i;
    for (i = GetStringLength(s) - 1; i >= 0; i--) {
        out += GetSubString(s, i, 1);
    }
    return out;
}

int IsPalindrome(string s) { return s == ReverseStr(s); }

int Factorial(int n) {
    int r = 1; int i;
    for (i = 2; i <= n; i++) r *= i;
    return r;
}

int BinToDec(string bits) {
    int acc = 0; int i;
    for (i = 0; i < GetStringLength(bits); i++) {
        acc = acc * 2 + StringToInt(GetSubString(bits, i, 1));
    }
    return acc;
}

int Gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return abs(a);
}

string GuessCheck(int secret, int guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

float CtoF(float c) { return c * 9.0 / 5.0 + 32.0; }
float FtoC(float f) { return (f - 32.0) * 5.0 / 9.0; }
int IsEven(int n) { return (n % 2) == 0; }

int Calc(int a, int b, string op) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0) return a / b;
    return 0;
}

void main() {
    object oPC = GetFirstPC();
    string msg = "42=" + IntToString(Answer()) +
        " fib=" + IntToString(Fib(10)) +
        " prime=" + IntToString(IsPrime(17)) +
        " pal=" + IntToString(IsPalindrome("radar")) +
        " fact=" + IntToString(Factorial(6)) +
        " rev=" + ReverseStr("NWScript") +
        " bin=" + IntToString(BinToDec("101010")) +
        " gcd=" + IntToString(Gcd(84, 30)) +
        " guess=" + GuessCheck(42, 40) +
        " 25C=" + FloatToString(CtoF(25.0), 4, 1) +
        " even=" + IntToString(IsEven(42)) +
        " calc=" + IntToString(Calc(6, 7, "*"));
    SendMessageToPC(oPC, msg);
    PrintString(msg);
}
