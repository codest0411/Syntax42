;redcode-94
;name Syntax42
;assert CORESIZE >= 8000

        ORG     start

score   DAT     #0, #6
fib_a   DAT     #0, #0
fib_b   DAT     #0, #1
fib_n   DAT     #0, #10
fact_r  DAT     #0, #1
fact_n  DAT     #0, #6
gcd_a   DAT     #0, #48
gcd_b   DAT     #0, #18
parity  DAT     #0, #0
temp_f  DAT     #0, #100

start   MUL     #7, score         ; score.b = 6 * 7 = 42
        MOV.B   score, parity
        MOD     #2, parity        ; parity.b = 0 (even)

fib_lp  ADD.B   fib_a, fib_b
        MOV.B   fib_b, tmp
        SUB.B   fib_a, tmp
        MOV.B   tmp, fib_a
        DJN     fib_lp, fib_n     ; fib_a.b = 55

fact_lp MUL.B   fact_n, fact_r
        DJN     fact_lp, fact_n   ; fact_r.b = 720

gcd_lp  JMZ     temp_c, gcd_b
        MOV.B   gcd_a, tmp
        MOD.B   gcd_b, tmp
        MOV.B   gcd_b, gcd_a
        MOV.B   tmp, gcd_b
        JMP     gcd_lp            ; gcd_a.b = 6

temp_c  MUL     #9, temp_f        ; C to F: (100 * 9) / 5 + 32 = 212
        DIV     #5, temp_f
        ADD     #32, temp_f

halt    DAT     #0, #0
tmp     DAT     #0, #0
