%{
#include <stdio.h>
#include <stdlib.h>

enum { TOK_NUM = 256, TOK_BIN, TOK_OP, TOK_CMD };

static int fib_nth(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) {
        int t = a + b;
        a = b;
        b = t;
    }
    return a;
}

static int is_prime(int n) {
    if (n < 2) return 0;
    for (int d = 2; d * d <= n; d++) {
        if (n % d == 0) return 0;
    }
    return 1;
}

static int gcd_euclid(int a, int b) {
    while (b != 0) {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}
%}

DIGIT   [0-9]
BIN     0[bB][01]+
WS      [ \t\r\n]+

%%

"fib"|"prime"|"fact"|"gcd"|"parity"  { return TOK_CMD; }
{BIN}                                { return TOK_BIN; }
{DIGIT}+                             { return TOK_NUM; }
"+"|"-"|"*"|"/"                      { return TOK_OP; }
{WS}                                 { /* skip whitespace */ }
.                                    { return yytext[0]; }

%%

int yywrap(void) {
    return 1;
}

int main(void) {
    printf("6*7=%d fib(7)=%d prime(17)=%d gcd(42,18)=%d\n",
           6 * 7, fib_nth(7), is_prime(17), gcd_euclid(42, 18));
    return 0;
}
