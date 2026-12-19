#include <stdio.h>
#include <string.h>

module Syntax42C {
    uses interface Boot;
}
implementation {
    enum { SCORE = 6 * 7 };

    void fibonacci(int n, int *seq) {
        int i;
        for (i = 0; i < n; i++)
            seq[i] = (i < 2) ? i : seq[i - 1] + seq[i - 2];
    }

    bool isPrime(int n) {
        int d;
        if (n < 2) return FALSE;
        for (d = 2; d * d <= n; d++)
            if (n % d == 0) return FALSE;
        return TRUE;
    }

    void reverseStr(const char *src, char *dst) {
        int len = strlen(src), i;
        for (i = 0; i < len; i++) dst[i] = src[len - 1 - i];
        dst[len] = '\0';
    }

    bool isPalindrome(const char *s) {
        int l = 0, r = strlen(s) - 1;
        while (l < r) { if (s[l++] != s[r--]) return FALSE; }
        return TRUE;
    }

    uint32_t factorial(int n) {
        uint32_t acc = 1;
        int i;
        for (i = 2; i <= n; i++) acc *= i;
        return acc;
    }

    int binToDec(const char *bits) {
        int val = 0, i;
        for (i = 0; bits[i] != '\0'; i++) val = val * 2 + (bits[i] == '1');
        return val;
    }

    void sortArray(int *arr, int n) {
        int i, j, t;
        for (i = 0; i < n; i++)
            for (j = i + 1; j < n; j++)
                if (arr[j] < arr[i]) { t = arr[i]; arr[i] = arr[j]; arr[j] = t; }
    }

    int gcd(int a, int b) {
        while (b != 0) { int t = a % b; a = b; b = t; }
        return a < 0 ? -a : a;
    }

    const char *guessCheck(int secret, int guess) {
        return (guess < secret) ? "higher" : ((guess > secret) ? "lower" : "correct");
    }

    void minMax(const int *arr, int n, int *lo, int *hi) {
        int i;
        *lo = arr[0]; *hi = arr[0];
        for (i = 1; i < n; i++) {
            if (arr[i] < *lo) *lo = arr[i];
            if (arr[i] > *hi) *hi = arr[i];
        }
    }

    double cToF(double c) { return c * 9.0 / 5.0 + 32.0; }
    const char *evenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

    double calc(double a, double b, char op) {
        switch (op) {
            case '+': return a + b;
            case '-': return a - b;
            case '*': return a * b;
            case '/': return (b != 0.0) ? a / b : 0.0;
            default: return 0.0;
        }
    }

    event void Boot.booted() {
        int fib[7], nums[] = {9, 2, 7, 4}, lo, hi;
        char rev[16];
        fibonacci(7, fib);
        minMax(nums, 4, &lo, &hi);
        sortArray(nums, 4);
        reverseStr("syntax", rev);
        printf("%d prime=%d pal=%d fact=%lu rev=%s bin=%d gcd=%d %s [%d,%d] c2f=%.1f %s calc=%.0f\n",
            SCORE, isPrime(29), isPalindrome("radar"), (unsigned long)factorial(5), rev,
            binToDec("101010"), gcd(42, 30), guessCheck(42, 30), lo, hi, cToF(100), evenOrOdd(42), calc(6, 7, '*'));
    }
}
