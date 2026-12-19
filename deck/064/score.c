#include <ctype.h>
#include <stdbool.h>
#include <stdio.h>
#include <string.h>

int answer42(void) { return 6 * 7; }

int fibonacci(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) {
        int nxt = a + b;
        a = b;
        b = nxt;
    }
    return a;
}

bool is_prime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

void reverse_str(const char *src, char *dst) {
    size_t n = strlen(src);
    for (size_t i = 0; i < n; i++) dst[i] = src[n - 1 - i];
    dst[n] = '\0';
}

bool is_palindrome(const char *s) {
    size_t l = 0, r = strlen(s);
    if (r == 0) return true;
    r--;
    while (l < r) {
        if (tolower((unsigned char)s[l]) != tolower((unsigned char)s[r])) return false;
        l++;
        r--;
    }
    return true;
}

long long factorial(int n) {
    long long acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

int bin_to_dec(const char *bits) {
    int val = 0;
    for (; *bits; bits++) val = val * 2 + (*bits == '1');
    return val;
}

void sort_array(int *arr, size_t n) {
    for (size_t i = 0; i < n; i++) {
        for (size_t j = 0; j + 1 < n - i; j++) {
            if (arr[j] > arr[j + 1]) {
                int tmp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = tmp;
            }
        }
    }
}

int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

const char *guess_check(int guess, int target) {
    return guess < target ? "higher" : (guess > target ? "lower" : "correct");
}

void array_minmax(const int *arr, size_t n, int *lo, int *hi) {
    *lo = arr[0];
    *hi = arr[0];
    for (size_t i = 1; i < n; i++) {
        if (arr[i] < *lo) *lo = arr[i];
        if (arr[i] > *hi) *hi = arr[i];
    }
}

void char_freq(const char *s, int counts[256]) {
    memset(counts, 0, sizeof(int) * 256);
    for (; *s; s++) counts[(unsigned char)*s]++;
}

double c_to_f(double c) { return (c * 9.0 / 5.0) + 32.0; }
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
    int nums[] = {42, 7, 19, 3, 25};
    int lo, hi, counts[256];
    char rev[32];
    array_minmax(nums, 5, &lo, &hi);
    sort_array(nums, 5);
    reverse_str("syntax", rev);
    char_freq("banana", counts);
    printf("42=%d fib=%d prime=%d pal=%d fact=%lld rev=%s bin=%d\n",
        answer42(), fibonacci(8), is_prime(17), is_palindrome("Racecar"),
        factorial(6), rev, bin_to_dec("101010"));
    printf("sorted=%d,%d gcd=%d guess=%s min=%d max=%d a=%d temp=%.1f %s calc=%.1f\n",
        nums[0], nums[4], gcd(42, 30), guess_check(30, 42), lo, hi,
        counts['a'], c_to_f(25.0), even_or_odd(42), calc(6.0, 7.0, '*'));
    return 0;
}
