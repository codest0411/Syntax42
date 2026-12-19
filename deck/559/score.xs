#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"
#include <string.h>

static int s42_is_prime(int n) {
    int d;
    if (n < 2) return 0;
    for (d = 2; d * d <= n; d++)
        if (n % d == 0) return 0;
    return 1;
}

static int s42_gcd(int a, int b) {
    if (a < 0) a = -a;
    if (b < 0) b = -b;
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}

MODULE = Syntax42  PACKAGE = Syntax42

int
score()
  CODE:
    RETVAL = 6 * 7;
  OUTPUT:
    RETVAL

int
fibonacci(int n)
  CODE:
    int a = 0, b = 1, i, t;
    if (n <= 0) RETVAL = 0;
    else {
        for (i = 2; i <= n; i++) { t = a + b; a = b; b = t; }
        RETVAL = b;
    }
  OUTPUT:
    RETVAL

int
is_prime(int n)
  CODE:
    RETVAL = s42_is_prime(n);
  OUTPUT:
    RETVAL

int
is_palindrome(const char *s)
  CODE:
    size_t l = 0, r = strlen(s);
    RETVAL = 1;
    if (r > 0) {
        r--;
        while (l < r) {
            if (s[l++] != s[r--]) { RETVAL = 0; break; }
        }
    }
  OUTPUT:
    RETVAL

double
factorial(int n)
  CODE:
    double acc = 1.0;
    int i;
    for (i = 2; i <= n; i++) acc *= i;
    RETVAL = acc;
  OUTPUT:
    RETVAL

int
bin_to_dec(const char *bits)
  CODE:
    int val = 0;
    const char *p;
    for (p = bits; *p; p++) val = val * 2 + (*p == '1' ? 1 : 0);
    RETVAL = val;
  OUTPUT:
    RETVAL

int
gcd(int a, int b)
  CODE:
    RETVAL = s42_gcd(a, b);
  OUTPUT:
    RETVAL

const char *
guess_check(int secret, int guess)
  CODE:
    RETVAL = (guess < secret) ? "higher" : ((guess > secret) ? "lower" : "correct");
  OUTPUT:
    RETVAL

double
c_to_f(double c)
  CODE:
    RETVAL = c * 9.0 / 5.0 + 32.0;
  OUTPUT:
    RETVAL

const char *
even_or_odd(int n)
  CODE:
    RETVAL = (n % 2 == 0) ? "even" : "odd";
  OUTPUT:
    RETVAL

double
calc(double a, double b, const char *op)
  CODE:
    if (op[0] == '+') RETVAL = a + b;
    else if (op[0] == '-') RETVAL = a - b;
    else if (op[0] == '*') RETVAL = a * b;
    else if (op[0] == '/' && b != 0.0) RETVAL = a / b;
    else RETVAL = 0.0;
  OUTPUT:
    RETVAL
