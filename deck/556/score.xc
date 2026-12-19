#include <stdio.h>
#include <string.h>

int answer(void) { return 6 * 7; }

void fibonacci(int n, int seq[]) {
    for (int i = 0; i < n; i++)
        seq[i] = i < 2 ? i : seq[i - 1] + seq[i - 2];
}

int is_prime(int n) {
    if (n < 2) return 0;
    for (int d = 2; d * d <= n; d++)
        if (n % d == 0) return 0;
    return 1;
}

void reverse_str(const char src[], char dst[]) {
    int len = strlen(src);
    for (int i = 0; i < len; i++) dst[i] = src[len - 1 - i];
    dst[len] = '\0';
}

int is_palindrome(const char s[]) {
    int l = 0, r = strlen(s) - 1;
    while (l < r) {
        if (s[l] != s[r]) return 0;
        l++; r--;
    }
    return 1;
}

long long factorial(int n) {
    long long acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

int bin_to_dec(const char bits[]) {
    int val = 0;
    for (int i = 0; bits[i] != '\0'; i++)
        val = val * 2 + (bits[i] == '1' ? 1 : 0);
    return val;
}

void sort_array(int arr[], int n) {
    for (int i = 0; i < n; i++)
        for (int j = i + 1; j < n; j++)
            if (arr[j] < arr[i]) { int t = arr[i]; arr[i] = arr[j]; arr[j] = t; }
}

int gcd(int a, int b) {
    if (a < 0) a = -a;
    if (b < 0) b = -b;
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

const char *guess_check(int secret, int guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

void min_max(const int arr[], int n, int &lo, int &hi) {
    lo = arr[0]; hi = arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i] < lo) lo = arr[i];
        if (arr[i] > hi) hi = arr[i];
    }
}

void char_freq(const char s[], int counts[256]) {
    for (int i = 0; i < 256; i++) counts[i] = 0;
    for (int i = 0; s[i] != '\0'; i++) counts[(unsigned char)s[i]]++;
}

double c_to_f(double c) { return c * 9.0 / 5.0 + 32.0; }
double f_to_c(double f) { return (f - 32.0) * 5.0 / 9.0; }
const char *even_or_odd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

double calc(double a, double b, char op) {
    switch (op) {
        case '+': return a + b;
        case '-': return a - b;
        case '*': return a * b;
        case '/': return b != 0.0 ? a / b : 0.0;
        default: return 0.0;
    }
}

int main(void) {
    int fib[7], lo, hi, nums[] = {9, 2, 7, 4};
    fibonacci(7, fib);
    min_max(nums, 4, lo, hi);
    sort_array(nums, 4);
    printf("%d prime=%d pal=%d fact=%lld bin=%d gcd=%d %s [%d,%d] c2f=%.1f %s calc=%.0f\n",
        answer(), is_prime(29), is_palindrome("radar"), factorial(5),
        bin_to_dec("101010"), gcd(42, 30), guess_check(42, 30),
        lo, hi, c_to_f(100.0), even_or_odd(42), calc(6.0, 7.0, '*'));
    return 0;
}
