DIGIT      [0-9]
INT        {DIGIT}+
FLOAT      {DIGIT}+"."{DIGIT}+
BIN        0[bB][01]+
IDENT      [A-Za-z_][A-Za-z0-9_]*

%x STRING

%%

[ \t\r\n]+                /* ignore whitespace */
"//".*                    /* ignore line comment */

\"                        this.begin("STRING");
<STRING>\"                this.popState(); return "STRING";
<STRING>[^"\\]+           /* string body */
<STRING>\\.               /* escape sequence */

"fib"|"prime"|"palin"     return "KEYWORD";
"fact"|"gcd"|"sort"       return "KEYWORD";
"calc"|"temp"|"parity"    return "KEYWORD";

{BIN}                     return "BINARY_LIT";
{FLOAT}                   return "FLOAT_LIT";
{INT}                     return "INT_LIT";
{IDENT}                   return "IDENT";

"+"|"-"|"*"|"/"           return "OP";
"("                       return "(";
")"                       return ")";
","                       return ",";
<<EOF>>                   return "EOF";
