@* Syntax42 in CWEB.
This literate program implements all 15 Syntax42 challenges in ANSI C.

@c
#include <stdio.h>
#include <string.h>
#include <ctype.h>

@<Helper functions@>@;

int main(void) {
    @<Run all 15 challenges@>@;
    return 0;
}

@ @<Helper functions@>=
int fib(int n) {
    int a = 0, b = 1, i, t;
    for (i = 0; i < n; i++) { t = a + b; a = b; b = t; }
    return a;
}
int is_prime(int n) {
    int d;
    if (n < 2) return 0;
    for (d = 2; d * d <= n; d++) if (n % d == 0) return 0;
    return 1;
}
void reverse_str(const char *s, char *out) {
    int n = (int)strlen(s), i;
    for (i = 0; i < n; i++) out[i] = s[n - 1 - i];
    out[n] = '\0';
}
int is_palindrome(const char *s) {
    int i = 0, j = (int)strlen(s) - 1;
    while (i < j) if (s[i++] != s[j--]) return 0;
    return 1;
}
long factorial(int n) {
    long r = 1; int i;
    for (i = 2; i <= n; i++) r *= i;
    return r;
}
int bin_to_dec(const char *b) {
    int v = 0;
    for (; *b; b++) v = v * 2 + (*b - '0');
    return v;
}
void sort_arr(int *a, int n) {
    int i, j, k;
    for (i = 1; i < n; i++) {
        k = a[i]; j = i - 1;
        while (j >= 0 && a[j] > k) { a[j + 1] = a[j]; j--; }
        a[j + 1] = k;
    }
}
int gcd(int a, int b) {
    while (b) { int t = a % b; a = b; b = t; }
    return a;
}
const char *guess_check(int target, int g) {
    return g < target ? "higher" : (g > target ? "lower" : "correct");
}
void min_max(const int *a, int n, int *mn, int *mx) {
    int i; *mn = *mx = a[0];
    for (i = 1; i < n; i++) {
        if (a[i] < *mn) *mn = a[i];
        if (a[i] > *mx) *mx = a[i];
    }
}
double c_to_f(double c) { return c * 9.0 / 5.0 + 32.0; }
double f_to_c(double f) { return (f - 32.0) * 5.0 / 9.0; }
double calc(char op, double a, double b) {
    switch (op) {
        case '+': return a + b; case '-': return a - b;
        case '*': return a * b; case '/': return b != 0 ? a / b : 0.0;
        default: return 0.0;
    }
}

@ @<Run all 15 challenges@>=
    char buf[64];
    int arr[] = {9, 2, 7, 4, 1}, freq[256] = {0}, mn, mx, i;
    const char *word = "syntax42";
    for (i = 0; word[i]; i++) freq[(unsigned char)word[i]]++;
    reverse_str("hello", buf);
    min_max(arr, 5, &mn, &mx);
    sort_arr(arr, 5);
    printf("42=%d fib=%d prime=%d pal=%d fact=%ld rev=%s bin=%d\n",
        6 * 7, fib(10), is_prime(29), is_palindrome("radar"),
        factorial(6), buf, bin_to_dec("101010"));
    printf("sort0=%d gcd=%d guess=%s min=%d max=%d t_freq=%d\n",
        arr[0], gcd(84, 30), guess_check(42, 40), mn, mx, freq[(unsigned char)'t']);
    printf("f=%.1f c=%.1f parity=%s calc=%.1f\n",
        c_to_f(100.0), f_to_c(212.0), (42 % 2 == 0) ? "even" : "odd", calc('*', 6, 7));
