grammar Syntax42

entry Program:
    statements+=Statement*;

Statement:
    VarDecl | ChallengeCall | PrintStmt;

VarDecl:
    'let' name=ID '=' value=Expr ';';

ChallengeCall:
    kind=('fib' | 'prime' | 'palin' | 'fact' | 'rev' | 'bin2dec' | 'sort' | 'gcd' | 'guess' | 'minmax' | 'freq' | 'temp' | 'parity' | 'calc')
    '(' (args+=Expr (',' args+=Expr)*)? ')' ';';

PrintStmt:
    'print' '(' expr=Expr ')' ';';

Expr:
    AddExpr;

AddExpr infers Expr:
    MulExpr ({AddExpr.left=current} op=('+' | '-') right=MulExpr)*;

MulExpr infers Expr:
    Primary ({MulExpr.left=current} op=('*' | '/') right=Primary)*;

Primary:
    IntLit | StringLit | ArrayLit | VarRef | '(' Expr ')';

IntLit:    value=INT;
StringLit: value=STRING;
ArrayLit:  '[' (items+=Expr (',' items+=Expr)*)? ']';
VarRef:    ref=[VarDecl:ID];

hidden terminal WS: /\s+/;
terminal ID: /[_a-zA-Z][\w_]*/;
terminal INT returns number: /[0-9]+/;
terminal STRING: /"(\\.|[^"\\])*"/;
hidden terminal ML_COMMENT: /\/\*[\s\S]*?\*\//;
hidden terminal SL_COMMENT: /\/\/[^\n\r]*/;
