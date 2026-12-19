; Motorola 68000 Assembly - Syntax42 Subroutines
        SECTION CODE
start:
        BSR     answer          ; D0 = 42
        MOVEQ   #10,D0
        BSR     fibonacci       ; D0 = 55
        MOVEQ   #6,D0
        BSR     factorial       ; D0 = 720
        MOVE.L  #84,D0
        MOVE.L  #30,D1
        BSR     gcd             ; D0 = 6
        MOVEQ   #42,D0
        MOVEQ   #40,D1
        BSR     guess_check     ; D0 = 1 (higher)
        LEA     nums(PC),A0
        MOVEQ   #5,D0
        BSR     arr_minmax      ; D1 = min, D2 = max
        MOVEQ   #25,D0
        BSR     c_to_f          ; D0 = 77
        MOVEQ   #42,D0
        AND.L   #1,D0           ; even check: Z=1 if even
        RTS

answer:
        MOVEQ   #6,D0
        MULS    #7,D0
        RTS

fibonacci:
        MOVE.L  D0,D2
        MOVEQ   #0,D0
        MOVEQ   #1,D1
        TST.L   D2
        BEQ.S   .done
.loop:
        MOVE.L  D0,D3
        ADD.L   D1,D3
        MOVE.L  D1,D0
        MOVE.L  D3,D1
        SUBQ.L  #1,D2
        BNE.S   .loop
.done:  RTS

factorial:
        MOVE.L  D0,D1
        MOVEQ   #1,D0
.floop:
        CMP.L   #1,D1
        BLE.S   .fdone
        MULS    D1,D0
        SUBQ.L  #1,D1
        BRA.S   .floop
.fdone: RTS

gcd:
.gloop:
        TST.L   D1
        BEQ.S   .gdone
        DIVS    D1,D0
        SWAP    D0
        EXT.L   D0
        EXG     D0,D1
        BRA.S   .gloop
.gdone: RTS

guess_check:
        CMP.L   D0,D1
        BLT.S   .higher
        BGT.S   .lower
        MOVEQ   #0,D0
        RTS
.higher: MOVEQ  #1,D0
        RTS
.lower: MOVEQ   #-1,D0
        RTS

arr_minmax:
        MOVE.L  (A0)+,D1
        MOVE.L  D1,D2
        SUBQ.L  #2,D0
        BMI.S   .mdone
.mloop:
        MOVE.L  (A0)+,D3
        CMP.L   D1,D3
        BGE.S   .chkmax
        MOVE.L  D3,D1
.chkmax:
        CMP.L   D2,D3
        BLE.S   .mnext
        MOVE.L  D3,D2
.mnext: DBF     D0,.mloop
.mdone: RTS

c_to_f:
        MULS    #9,D0
        DIVS    #5,D0
        EXT.L   D0
        ADD.L   #32,D0
        RTS

        SECTION DATA
nums:   DC.L    9,3,7,1,5
word:   DC.B    "radar",0
