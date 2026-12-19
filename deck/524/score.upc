#include <upc.h>
#include <stdio.h>
#include <ctype.h>
#include <string.h>

shared int thread_scores[THREADS];

static int is_prime(int n) {
    if (n < 2) return 0;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return 0;
    }
    return 1;
}

static long factorial(int n) {
    long acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

static int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

static int bin_to_dec(const char *bits) {
    int acc = 0;
    for (; *bits; bits++) acc = acc * 2 + (*bits == '1');
    return acc;
}

static void reverse_str(const char *src, char *dst) {
    size_t n = strlen(src);
    for (size_t i = 0; i < n; i++) dst[i] = src[n - 1 - i];
    dst[n] = '\0';
}

static double calc(double a, char op, double b) {
    if (op == '+') return a + b;
    if (op == '-') return a - b;
    if (op == '*') return a * b;
    return (op == '/' && b != 0.0) ? a / b : 0.0;
}

int main(void) {
    thread_scores[MYTHREAD] = 6 * 7;
    int nums[6] = {5, 1, 9, 3, 7, 2};
    upc_forall(int i = 0; i < 6; i++; i) {
        nums[i] = nums[i];
    }
    upc_barrier;

    if (MYTHREAD == 0) {
        int a = 0, b = 1;
        for (int i = 0; i < 7; i++) { int t = a + b; a = b; b = t; }
        char rev[16];
        reverse_str("syntax42", rev);
        printf("score=%d fib7=%d prime29=%d fact6=%ld rev=%s bin=%d gcd=%d tempF=%.1f even=%d calc=%.1f\n",
               thread_scores[0], a, is_prime(29), factorial(6), rev, bin_to_dec("101010"),
               gcd(42, 30), 100.0 * 9.0 / 5.0 + 32.0, (thread_scores[0] % 2 == 0), calc(84.0, '/', 2.0));
    }
    return 0;
}
