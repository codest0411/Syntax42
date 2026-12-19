SYNTAX42 CSECT
         USING SYNTAX42,15
         STM   14,12,12(13)
* CHALLENGE 1: 6 * 7 = 42
         LA    2,6
         MH    2,=H'7'
         ST    2,ANSWER
* CHALLENGE 2: FIBONACCI SEQUENCE (8 TERMS)
         LA    3,0
         LA    4,1
         LA    5,8
         LA    6,FIBBUF
FIBLOOP  ST    3,0(6)
         LR    7,3
         AR    7,4
         LR    3,4
         LR    4,7
         LA    6,4(6)
         BCT   5,FIBLOOP
* CHALLENGE 9: EUCLIDEAN GCD(84, 30)
         L     3,=F'84'
         L     4,=F'30'
GCDLOOP  LTR   4,4
         BZ    GCDDONE
         SR    2,2
         DR    2,4
         LR    3,4
         LR    4,2
         B     GCDLOOP
GCDDONE  ST    3,GCDRES
* CHALLENGE 10: GUESS CHECK AGAINST 42
         L     2,GUESS
         C     2,ANSWER
         BL    G_HIGH
         BH    G_LOW
         MVC   HINT,=CL8'CORRECT '
         B     PARITY
G_HIGH   MVC   HINT,=CL8'HIGHER  '
         B     PARITY
G_LOW    MVC   HINT,=CL8'LOWER   '
* CHALLENGE 14: EVEN OR ODD CHECKER
PARITY   L     2,ANSWER
         N     2,=F'1'
         ST    2,ISODD
         LM    14,12,12(13)
         SR    15,15
         BR    14
ANSWER   DC    F'0'
GUESS    DC    F'30'
GCDRES   DC    F'0'
ISODD    DC    F'0'
HINT     DC    CL8' '
FIBBUF   DS    8F
         END   SYNTAX42
