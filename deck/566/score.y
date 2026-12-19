%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s) { fprintf(stderr, "parse error: %s\n", s); }

static int fib(int n) {
    int a = 0, b = 1, i, t;
    if (n <= 0) return 0;
    for (i = 2; i <= n; i++) { t = a + b; a = b; b = t; }
    return b;
}
static int is_prime(int n) {
    int d;
    if (n < 2) return 0;
    for (d = 2; d * d <= n; d++) if (n % d == 0) return 0;
    return 1;
}
static int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a < 0 ? -a : a;
}
static int c_to_f(int c) { return (c * 9) / 5 + 32; }
static const char *even_odd(int n) { return (n % 2 == 0) ? "even" : "odd"; }
%}

%token NUMBER
%left '+' '-'
%left '*' '/'

%%
input:
    /* empty */
  | input expr '\n' { printf("= %d (%s)\n", $2, even_odd($2)); }
  ;

expr:
    NUMBER          { $$ = $1; }
  | expr '+' expr   { $$ = $1 + $3; }
  | expr '-' expr   { $$ = $1 - $3; }
  | expr '*' expr   { $$ = $1 * $3; }
  | expr '/' expr   { $$ = $3 ? $1 / $3 : 0; }
  | '(' expr ')'    { $$ = $2; }
  ;
%%

int main(void) {
    printf("score=%d fib7=%d prime29=%d gcd=%d c2f=%d\n",
        6 * 7, fib(7), is_prime(29), gcd(42, 30), c_to_f(100));
    return yyparse();
}
