       IDENTIFICATION DIVISION.
       PROGRAM-ID. SYNTAX42.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-ANS         PIC 9(4) VALUE 0.
       01 WS-FIBA        PIC 9(6) VALUE 0.
       01 WS-FIBB        PIC 9(6) VALUE 1.
       01 WS-FIBN        PIC 9(6) VALUE 0.
       01 WS-I           PIC 9(3) VALUE 0.
       01 WS-J           PIC 9(3) VALUE 0.
       01 WS-N           PIC 9(6) VALUE 17.
       01 WS-D           PIC 9(4) VALUE 2.
       01 WS-REM         PIC 9(6) VALUE 0.
       01 WS-PRIME       PIC X VALUE "Y".
       01 WS-WORD        PIC X(7) VALUE "RACECAR".
       01 WS-REV         PIC X(7) VALUE SPACES.
       01 WS-FACT        PIC 9(9) VALUE 1.
       01 WS-BITS        PIC X(6) VALUE "101010".
       01 WS-DEC         PIC 9(6) VALUE 0.
       01 WS-ARR-TBL.
          05 WS-ARR      PIC 9(3) OCCURS 5 TIMES.
       01 WS-TMP         PIC 9(3) VALUE 0.
       01 WS-A           PIC 9(4) VALUE 42.
       01 WS-B           PIC 9(4) VALUE 30.
       01 WS-GUESS       PIC 9(4) VALUE 30.
       01 WS-TARGET      PIC 9(4) VALUE 42.
       01 WS-HINT        PIC X(7) VALUE SPACES.
       01 WS-MIN         PIC 9(3) VALUE 999.
       01 WS-MAX         PIC 9(3) VALUE 0.
       01 WS-FREQ        PIC 9(2) VALUE 0.
       01 WS-TEMPC       PIC S9(3)V9 VALUE 25.0.
       01 WS-TEMPF       PIC S9(4)V9 VALUE 0.
       01 WS-PARITY      PIC X(4) VALUE SPACES.
       01 WS-CALC        PIC S9(6)V99 VALUE 0.
       01 WS-OP          PIC X VALUE "*".

       PROCEDURE DIVISION.
       MAIN-PARA.
           COMPUTE WS-ANS = 6 * 7.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 8
               COMPUTE WS-FIBN = WS-FIBA + WS-FIBB
               MOVE WS-FIBB TO WS-FIBA
               MOVE WS-FIBN TO WS-FIBB
           END-PERFORM.

           IF WS-N < 2 MOVE "N" TO WS-PRIME END-IF.
           PERFORM VARYING WS-D FROM 2 BY 1 UNTIL WS-D * WS-D > WS-N
               DIVIDE WS-N BY WS-D GIVING WS-TMP REMAINDER WS-REM
               IF WS-REM = 0 MOVE "N" TO WS-PRIME END-IF
           END-PERFORM.

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 7
               COMPUTE WS-J = 8 - WS-I
               MOVE WS-WORD(WS-J:1) TO WS-REV(WS-I:1)
           END-PERFORM.

           PERFORM VARYING WS-I FROM 2 BY 1 UNTIL WS-I > 6
               MULTIPLY WS-I BY WS-FACT
           END-PERFORM.

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 6
               COMPUTE WS-DEC = WS-DEC * 2
               IF WS-BITS(WS-I:1) = "1" ADD 1 TO WS-DEC END-IF
           END-PERFORM.

           MOVE 42 TO WS-ARR(1) MOVE 7 TO WS-ARR(2) MOVE 19 TO WS-ARR(3).
           MOVE 3 TO WS-ARR(4) MOVE 25 TO WS-ARR(5).
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5
               IF WS-ARR(WS-I) < WS-MIN MOVE WS-ARR(WS-I) TO WS-MIN END-IF
               IF WS-ARR(WS-I) > WS-MAX MOVE WS-ARR(WS-I) TO WS-MAX END-IF
               IF WS-WORD(WS-I:1) = "A" ADD 1 TO WS-FREQ END-IF
           END-PERFORM.

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 4
               PERFORM VARYING WS-J FROM 1 BY 1 UNTIL WS-J > 5 - WS-I
                   IF WS-ARR(WS-J) > WS-ARR(WS-J + 1)
                       MOVE WS-ARR(WS-J) TO WS-TMP
                       MOVE WS-ARR(WS-J + 1) TO WS-ARR(WS-J)
                       MOVE WS-TMP TO WS-ARR(WS-J + 1)
                   END-IF
               END-PERFORM
           END-PERFORM.

           PERFORM UNTIL WS-B = 0
               DIVIDE WS-A BY WS-B GIVING WS-TMP REMAINDER WS-REM
               MOVE WS-B TO WS-A
               MOVE WS-REM TO WS-B
           END-PERFORM.

           EVALUATE TRUE
               WHEN WS-GUESS < WS-TARGET MOVE "higher" TO WS-HINT
               WHEN WS-GUESS > WS-TARGET MOVE "lower" TO WS-HINT
               WHEN OTHER MOVE "correct" TO WS-HINT
           END-EVALUATE.

           COMPUTE WS-TEMPF = (WS-TEMPC * 9 / 5) + 32.
           DIVIDE WS-ANS BY 2 GIVING WS-TMP REMAINDER WS-REM.
           IF WS-REM = 0 MOVE "even" TO WS-PARITY ELSE MOVE "odd" TO WS-PARITY END-IF.

           EVALUATE WS-OP
               WHEN "+" COMPUTE WS-CALC = 6 + 7
               WHEN "-" COMPUTE WS-CALC = 6 - 7
               WHEN "*" COMPUTE WS-CALC = 6 * 7
               WHEN "/" COMPUTE WS-CALC = 6 / 7
           END-EVALUATE.

           DISPLAY "42=" WS-ANS " FIB=" WS-FIBA " PRIME=" WS-PRIME
                   " REV=" WS-REV " FACT=" WS-FACT " DEC=" WS-DEC.
           DISPLAY "MIN=" WS-MIN " MAX=" WS-MAX " GCD=" WS-A
                   " HINT=" WS-HINT " F=" WS-TEMPF " " WS-PARITY " CALC=" WS-CALC.
           STOP RUN.
