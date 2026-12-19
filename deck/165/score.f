      PROGRAM SYNTAX42
      INTEGER ANSWER, N, G, LO, HI, RES
      INTEGER ARR(5), FIB(8), FREQ(26)
      REAL CVAL, FVAL
      LOGICAL PRIME, PALIN, EVENF
      CHARACTER*16 WORD, REVW, BITS, HINT

      ANSWER = 6 * 7
      CALL MKFIB(FIB, 8)
      PRIME = ISPRM(29)
      WORD = 'RACECAR'
      PALIN = ISPAL(WORD, 7)
      N = FACT(6)
      CALL REVSTR('SYNTAX', 6, REVW)
      RES = BINDEC('101010', 6)

      ARR(1) = 42
      ARR(2) = 7
      ARR(3) = 19
      ARR(4) = 3
      ARR(5) = 25
      CALL BUBSRT(ARR, 5)
      G = IGCD(84, 30)
      CALL GUESS(42, 30, HINT)
      CALL MINMAX(ARR, 5, LO, HI)
      CALL CHFREQ('SYNTAX42', 8, FREQ)
      CVAL = 20.0
      FVAL = CVAL * 9.0 / 5.0 + 32.0
      EVENF = (MOD(ANSWER, 2) .EQ. 0)
      RES = ICALC(6, 7, '*')
      PRINT *, ANSWER, G, LO, HI, FVAL, EVENF, RES
      END

      SUBROUTINE MKFIB(F, N)
      INTEGER N, F(N), I
      F(1) = 0
      F(2) = 1
      DO 10 I = 3, N
        F(I) = F(I - 1) + F(I - 2)
   10 CONTINUE
      END

      LOGICAL FUNCTION ISPRM(N)
      INTEGER N, D
      IF (N .LT. 2) THEN
        ISPRM = .FALSE.
        RETURN
      END IF
      ISPRM = .TRUE.
      DO 20 D = 2, N - 1
        IF (D * D .GT. N) RETURN
        IF (MOD(N, D) .EQ. 0) THEN
          ISPRM = .FALSE.
          RETURN
        END IF
   20 CONTINUE
      END

      INTEGER FUNCTION FACT(N)
      INTEGER N, I
      FACT = 1
      DO 30 I = 2, N
        FACT = FACT * I
   30 CONTINUE
      END

      INTEGER FUNCTION IGCD(A, B)
      INTEGER A, B, X, Y, T
      X = A
      Y = B
   40 IF (Y .NE. 0) THEN
        T = MOD(X, Y)
        X = Y
        Y = T
        GOTO 40
      END IF
      IGCD = X
      END

      SUBROUTINE BUBSRT(A, N)
      INTEGER N, A(N), I, J, T
      DO 50 I = 1, N - 1
        DO 55 J = 1, N - I
          IF (A(J) .GT. A(J + 1)) THEN
            T = A(J)
            A(J) = A(J + 1)
            A(J + 1) = T
          END IF
   55   CONTINUE
   50 CONTINUE
      END

      INTEGER FUNCTION ICALC(A, B, OP)
      INTEGER A, B
      CHARACTER*1 OP
      IF (OP .EQ. '+') ICALC = A + B
      IF (OP .EQ. '-') ICALC = A - B
      IF (OP .EQ. '*') ICALC = A * B
      IF (OP .EQ. '/') ICALC = A / B
      END
