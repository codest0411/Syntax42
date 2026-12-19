#define ANSWER #42#
#define TEMPO #120#

f 1 0 4096 10 1 0.5 0.25 0.125
t 0 $TEMPO

; Syntax42 Fibonacci-timed note sequence (p4=amp, p5=freqHz)
i 1 0.00 0.20 0.25 [220 * 1]
i 1 0.25 0.20 0.25 [220 * 1.125]
i 1 0.50 0.40 0.30 [220 * 1.25]
i 1 1.00 0.60 0.30 [220 * 1.5]
i 1 1.75 0.80 0.35 [220 * 1.875]

s
; Repeat section with 6 * 7 = 42 accent event
r 2 BEAT
i 1 0.00 0.42 0.42 [6 * 7 * 10]
e
