%lex
%%
\s+             /* skip whitespace */
[0-9]+          return 'NUMBER';
"fib"           return 'FIB';
"fact"          return 'FACT';
"gcd"           return 'GCD';
"prime"         return 'PRIME';
"even"          return 'EVEN';
"*"             return '*';
"/"             return '/';
"+"             return '+';
"-"             return '-';
"("             return '(';
")"             return ')';
","             return ',';
<<EOF>>         return 'EOF';
/lex

%left '+' '-'
%left '*' '/'

%{
function fib(n) {
  let a = 0, b = 1;
  for (let i = 0; i < n; i++) [a, b] = [b, a + b];
  return a;
}
function fact(n) { return n <= 1 ? 1 : n * fact(n - 1); }
function gcd(a, b) { return b === 0 ? a : gcd(b, a % b); }
function isPrime(n) {
  if (n < 2) return 0;
  for (let d = 2; d * d <= n; d++) if (n % d === 0) return 0;
  return 1;
}
%}

%start program

%%

program
  : expr EOF { return $1; }
  ;

expr
  : expr '+' expr { $$ = $1 + $3; }
  | expr '-' expr { $$ = $1 - $3; }
  | expr '*' expr { $$ = $1 * $3; }
  | expr '/' expr { $$ = $3 === 0 ? NaN : $1 / $3; }
  | '(' expr ')'  { $$ = $2; }
  | FIB '(' expr ')'        { $$ = fib($3); }
  | FACT '(' expr ')'       { $$ = fact($3); }
  | PRIME '(' expr ')'      { $$ = isPrime($3); }
  | EVEN '(' expr ')'       { $$ = ($3 % 2 === 0) ? 1 : 0; }
  | GCD '(' expr ',' expr ')' { $$ = gcd($3, $5); }
  | NUMBER                  { $$ = Number(yytext); }
  ;
