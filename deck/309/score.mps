* Syntax42 Mixed-Integer Linear Program in MPS Format
* Maximize total score 6*x1 + 7*x2 subject to resource bounds (optimal = 42)
NAME          SYNTAX42
ROWS
 N  SCORE
 L  BUDGET
 L  SLOTS
 G  MINWORK
COLUMNS
    MARK01    'MARKER'                 'INTORG'
    X1        SCORE            6.0     BUDGET           2.0
    X1        SLOTS            1.0     MINWORK          1.0
    X2        SCORE            7.0     BUDGET           3.0
    X2        SLOTS            1.0     MINWORK          1.0
    MARK02    'MARKER'                 'INTEND'
RHS
    RHS1      BUDGET          18.0
    RHS1      SLOTS            7.0
    RHS1      MINWORK          2.0
BOUNDS
 UP BND1      X1               3.0
 UP BND1      X2               4.0
 LO BND1      X1               0.0
 LO BND1      X2               0.0
ENDATA
