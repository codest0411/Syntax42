package syntax42;

%%

%class Syntax42Lexer
%public
%unicode
%line
%column
%int

%{
  public static int multiply(int a, int b) { return a * b; }
  public static boolean isPrime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) {
      if (n % d == 0) return false;
    }
    return true;
  }
  public static int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
  }
  public static boolean isEven(int n) { return (n & 1) == 0; }
%}

DIGIT  = [0-9]
INT    = {DIGIT}+
BIN    = 0[bB][01]+
IDENT  = [a-zA-Z_][a-zA-Z0-9_]*
WS     = [ \t\r\n]+

%%

"fib"      { return 101; }
"prime"    { return 102; }
"palin"    { return 103; }
"fact"     { return 104; }
"gcd"      { return 105; }
{BIN}      { return Integer.parseInt(yytext().substring(2), 2); }
{INT}      { return Integer.parseInt(yytext()); }
"+"        { return '+'; }
"-"        { return '-'; }
"*"        { return '*'; }
"/"        { return '/'; }
{IDENT}    { return 200; }
{WS}       { /* skip whitespace */ }
[^]        { throw new Error("Unexpected char <" + yytext() + "> at line " + yyline); }
