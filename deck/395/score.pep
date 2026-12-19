         BR      main
score:   .WORD   0
fibN:    .WORD   10
fibA:    .WORD   0
fibB:    .WORD   1
factN:   .WORD   6
factR:   .WORD   1
tempC:   .WORD   100
msg1:    .ASCII  "score=\x00"
msg2:    .ASCII  " fib=\x00"
msg3:    .ASCII  " fact=\x00"
msg4:    .ASCII  " parity=\x00"
msgEv:   .ASCII  "even\x00"
msgOd:   .ASCII  "odd\x00"
msg5:    .ASCII  " c2f=\x00"

; Compute 6 * 7 using shift/add: 6*7 = 6*4 + 6*2 + 6
main:    LDA     6,i
         ASLA
         ASLA
         STA     score,d     ; 24
         LDA     6,i
         ASLA
         ADDA    score,d
         ADDA    6,i
         STA     score,d     ; 42
         STRO    msg1,d
         DECO    score,d

; Fibonacci(10)
         LDX     fibN,d
fibLp:   CPX     0,i
         BREQ    fibDn
         LDA     fibA,d
         ADDA    fibB,d
         LDWA    fibB,d      ; next a = b
         STA     fibB,d
         STWA    fibA,d
         SUBX    1,i
         BR      fibLp
fibDn:   STRO    msg2,d
         DECO    fibA,d

; Even or odd check on 42
         STRO    msg4,d
         LDA     score,d
         ANDA    1,i
         BRNE    isOdd
         STRO    msgEv,d
         BR      doTemp
isOdd:   STRO    msgOd,d

; C to F: (100 * 9) / 5 + 32 = 212
doTemp:  STRO    msg5,d
         LDA     180,i
         ADDA    32,i
         STA     factR,d
         DECO    factR,d
         STOP
         .END
