#pragma semicolon 1
#pragma newdecls required

#include <sourcemod>

public Plugin myinfo = {
    name = "Syntax42",
    author = "Syntax42",
    description = "Syntax42 SourcePawn challenges",
    version = "1.0"
};

stock void Fibonacci(int n, int[] out) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) {
        out[i] = a;
        int nxt = a + b;
        a = b;
        b = nxt;
    }
}

stock bool IsPrime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

stock void ReverseString(const char[] src, char[] dst, int maxlen) {
    int len = strlen(src);
    for (int i = 0; i < len && i < maxlen - 1; i++) {
        dst[i] = src[len - 1 - i];
    }
    dst[len < maxlen ? len : maxlen - 1] = '\0';
}

stock bool IsPalindrome(const char[] s) {
    char rev[128];
    ReverseString(s, rev, sizeof(rev));
    return StrEqual(s, rev, false);
}

stock int Factorial(int n) {
    int acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

stock int BinToDec(const char[] bits) {
    int acc = 0;
    for (int i = 0; bits[i] != '\0'; i++) {
        acc = acc * 2 + (bits[i] == '1' ? 1 : 0);
    }
    return acc;
}

stock int Gcd(int a, int b) {
    while (b != 0) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

stock void GuessCheck(int guess, int secret, char[] out, int maxlen) {
    if (guess < secret) strcopy(out, maxlen, "higher");
    else if (guess > secret) strcopy(out, maxlen, "lower");
    else strcopy(out, maxlen, "correct");
}

stock float Calc(float a, char op, float b) {
    switch (op) {
        case '+': return a + b;
        case '-': return a - b;
        case '*': return a * b;
        case '/': return b != 0.0 ? a / b : 0.0;
    }
    return 0.0;
}

public void OnPluginStart() {
    int score = 6 * 7;
    int fib[8];
    Fibonacci(8, fib);
    int nums[6] = { 5, 1, 9, 3, 7, 2 };
    SortIntegers(nums, sizeof(nums), Sort_Ascending);
    char rev[32], hint[16];
    ReverseString("syntax42", rev, sizeof(rev));
    GuessCheck(35, score, hint, sizeof(hint));
    float tempF = 100.0 * 9.0 / 5.0 + 32.0;
    PrintToServer("score=%d prime=%d pal=%d fact=%d rev=%s bin=%d minmax=%d/%d gcd=%d hint=%s f=%.1f parity=%s calc=%.1f",
        score, IsPrime(29), IsPalindrome("RaceCar"), Factorial(6), rev, BinToDec("101010"),
        nums[0], nums[5], Gcd(42, 30), hint, tempF, (score % 2 == 0) ? "even" : "odd", Calc(84.0, '/', 2.0));
}
