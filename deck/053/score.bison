%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *msg);

static int fib_n(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
    return a;
}

static int is_prime(int n) {
    if (n < 2) return 0;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0;
    return 1;
}

static int fact_n(int n) {
    int acc = 1;
    for (int i = 2; i <= n; i++) acc *= i;
    return acc;
}

static int gcd_ab(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
}
%}

%union {
    int ival;
}

%token <ival> NUMBER
%token KW_FIB KW_PRIME KW_FACT KW_GCD KW_EVEN KW_CTOF KW_GUESS
%type <ival> expr

%left '+' '-'
%left '*' '/'

%%
input:
      %empty
    | input line
    ;

line:
      expr '\n'         { printf("= %d\n", $1); }
    | '\n'
    ;

expr:
      NUMBER            { $$ = $1; }
    | expr '+' expr     { $$ = $1 + $3; }
    | expr '-' expr     { $$ = $1 - $3; }
    | expr '*' expr     { $$ = $1 * $3; }
    | expr '/' expr     { $$ = $3 ? $1 / $3 : 0; }
    | '(' expr ')'      { $$ = $2; }
    | KW_FIB '(' expr ')'         { $$ = fib_n($3); }
    | KW_PRIME '(' expr ')'       { $$ = is_prime($3); }
    | KW_FACT '(' expr ')'        { $$ = fact_n($3); }
    | KW_GCD '(' expr ',' expr ')' { $$ = gcd_ab($3, $5); }
    | KW_EVEN '(' expr ')'        { $$ = ($3 % 2 == 0); }
    | KW_CTOF '(' expr ')'        { $$ = ($3 * 9) / 5 + 32; }
    | KW_GUESS '(' expr ',' expr ')' { $$ = ($3 < $5) ? -1 : ($3 > $5 ? 1 : 0); }
    ;
%%

void yyerror(const char *msg) {
    fprintf(stderr, "Parse error: %s\n", msg);
}
