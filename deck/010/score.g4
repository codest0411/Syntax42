grammar Syntax42;

program     : statement+ EOF ;

statement   : 'answer' '=' expr ';'                      # AnswerStmt
            | 'fib' '(' INT ')' ';'                      # FibStmt
            | 'prime' '(' INT ')' ';'                    # PrimeStmt
            | 'palindrome' '(' STRING ')' ';'            # PalindromeStmt
            | 'fact' '(' INT ')' ';'                     # FactorialStmt
            | 'rev' '(' STRING ')' ';'                   # ReverseStmt
            | 'bin2dec' '(' BIN_LIT ')' ';'              # BinaryStmt
            | 'sort' arrayLit ';'                        # SortStmt
            | 'gcd' '(' INT ',' INT ')' ';'              # GcdStmt
            | 'guess' '(' INT ',' INT ')' ';'            # GuessStmt
            | 'minmax' arrayLit ';'                      # MinMaxStmt
            | 'freq' '(' STRING ')' ';'                  # CharFreqStmt
            | ('c2f' | 'f2c') '(' number ')' ';'         # TempStmt
            | 'even' '(' INT ')' ';'                     # EvenStmt
            | 'calc' expr ';'                            # CalcStmt
            ;

arrayLit    : '[' (number (',' number)*)? ']' ;

expr        : expr op=('*' | '/') expr                   # MulDivExpr
            | expr op=('+' | '-') expr                   # AddSubExpr
            | '(' expr ')'                               # ParenExpr
            | number                                     # NumExpr
            ;

number      : '-'? (FLOAT | INT) ;

BIN_LIT     : '0b' [01]+ ;
FLOAT       : [0-9]+ '.' [0-9]+ ;
INT         : [0-9]+ ;
STRING      : '"' (~["\r\n])* '"' ;
WS          : [ \t\r\n]+ -> skip ;
COMMENT     : '//' ~[\r\n]* -> skip ;
