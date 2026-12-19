# SYNTAX42 AGC BLOCK II SUBROUTINES

                SETLOC  4000

ANSW42          CA      SIX             # 6 * 7 = 42
                EXTEND
                MP      SEVEN
                XCH     L
                TS      SCORE42
                TC      Q

FIBN            TS      COUNT           # A=0, B=1 LOOP FOR N STEPS
                CA      ZERO
                TS      FIBA
                CA      ONE
                TS      FIBB
FIBLP           CCS     COUNT
                TCF     FIBSTEP
                CA      FIBA
                TC      Q
FIBSTEP         TS      COUNT
                CA      FIBA
                AD      FIBB
                XCH     FIBB
                TS      FIBA
                TCF     FIBLP

FACTN           TS      COUNT           # N! VIA REPEATED MULTIPLY
                CA      ONE
                TS      ACC
FACTLP          CCS     COUNT
                TCF     FACTMUL
                CA      ACC
                TC      Q
FACTMUL         AD      ONE
                TS      TMP
                EXTEND
                MP      ACC
                XCH     L
                TS      ACC
                CA      TMP
                SU      ONE
                TCF     FACTLP

EVENODD         EXTEND                  # TEST PARITY VIA DIVIDE BY 2
                DV      TWO
                CCS     L
                TCF     ISODD
                CA      ZERO            # 0 = EVEN
                TC      Q
ISODD           CA      ONE             # 1 = ODD
                TC      Q

GUESSCK         SU      TARGET          # COMPARE GUESS - TARGET
                EXTEND
                BZF     GEXACT
                EXTEND
                BZMF    GHIGHER
                CA      ONE             # +1 = LOWER
                TC      Q
GHIGHER         CS      ONE             # -1 = HIGHER
                TC      Q
GEXACT          CA      ZERO            # 0 = CORRECT
                TC      Q

CTOF            EXTEND                  # F = (C * 9) / 5 + 32
                MP      NINE
                XCH     L
                EXTEND
                DV      FIVE
                AD      THIRTY2
                TC      Q

ZERO            DEC     0
ONE             DEC     1
TWO             DEC     2
FIVE            DEC     5
SIX             DEC     6
SEVEN           DEC     7
NINE            DEC     9
THIRTY2         DEC     32
TARGET          DEC     42

                SETLOC  0200
SCORE42         ERASE
COUNT           ERASE
FIBA            ERASE
FIBB            ERASE
ACC             ERASE
TMP             ERASE
