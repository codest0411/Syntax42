# Syntax42 challenges in Praat scripting language
score = 6 * 7
@fib: 10
fib10 = fib.res
@isPrime: 29
prime29 = isPrime.res
@reverseStr: "praat42"
rev$ = reverseStr.res$
@reverseStr: "radar"
isPal = ("radar" = reverseStr.res$)
@factorial: 6
fact6 = factorial.res
@binToDec: "101010"
bin42 = binToDec.res
@gcd: 48, 18
gcdVal = gcd.res
@guessCheck: 40, 42
guess$ = guessCheck.res$

nums# = {9, 2, 7, 4, 1}
minVal = min(nums#)
maxVal = max(nums#)
sorted# = sort#(nums#)
c2f = 100 * 9 / 5 + 32
f2c = (212 - 32) * 5 / 9
if score mod 2 = 0
    parity$ = "even"
else
    parity$ = "odd"
endif
@calc: 21, 2, "*"
calcVal = calc.res

writeInfoLine: "score=", score, " fib=", fib10, " prime=", prime29, " pal=", isPal
appendInfoLine: "fact=", fact6, " rev=", rev$, " bin=", bin42, " gcd=", gcdVal
appendInfoLine: "guess=", guess$, " min=", minVal, " max=", maxVal, " c2f=", c2f, " f2c=", f2c
appendInfoLine: "parity=", parity$, " calc=", calcVal

procedure fib: .n
    .a = 0
    .b = 1
    for .i from 1 to .n
        .t = .a + .b
        .a = .b
        .b = .t
    endfor
    .res = .a
endproc

procedure isPrime: .n
    .res = 1
    if .n < 2
        .res = 0
    else
        .d = 2
        while .d * .d <= .n and .res = 1
            if .n mod .d = 0
                .res = 0
            endif
            .d += 1
        endwhile
    endif
endproc

procedure reverseStr: .s$
    .res$ = ""
    for .i from length(.s$) to 1 step -1
        .res$ = .res$ + mid$(.s$, .i, 1)
    endfor
endproc

procedure factorial: .n
    .res = 1
    for .i from 2 to .n
        .res *= .i
    endfor
endproc

procedure binToDec: .b$
    .res = 0
    for .i from 1 to length(.b$)
        .res = .res * 2 + (if mid$(.b$, .i, 1) = "1" then 1 else 0 fi)
    endfor
endproc

procedure gcd: .a, .b
    while .b <> 0
        .t = .a mod .b
        .a = .b
        .b = .t
    endwhile
    .res = .a
endproc

procedure guessCheck: .g, .t
    if .g < .t
        .res$ = "higher"
    elsif .g > .t
        .res$ = "lower"
    else
        .res$ = "correct"
    endif
endproc

procedure calc: .a, .b, .op$
    if .op$ = "+"
        .res = .a + .b
    elsif .op$ = "-"
        .res = .a - .b
    elsif .op$ = "*"
        .res = .a * .b
    else
        .res = .a / .b
    endif
endproc
