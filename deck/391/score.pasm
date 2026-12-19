# Syntax42 in Parrot Assembly (PASM)
    set I0, 6
    mul I0, I0, 7
    print "score="
    print I0
    print "\n"

    set I1, 10
    bsr FIB
    print "fib="
    print I2
    print "\n"

    set I1, 29
    bsr IS_PRIME
    print "prime="
    print I2
    print "\n"

    set I1, 6
    bsr FACT
    print "fact="
    print I2
    print "\n"

    set I1, 48
    set I2, 18
    bsr GCD
    print "gcd="
    print I1
    print "\n"

    set I1, 42
    mod I2, I1, 2
    eq I2, 0, EVEN_LBL
    print "parity=odd\n"
    branch TEMP_LBL
EVEN_LBL:
    print "parity=even\n"
TEMP_LBL:
    set N0, 100.0
    mul N0, N0, 9.0
    div N0, N0, 5.0
    add N0, N0, 32.0
    print "c2f="
    print N0
    print "\n"
    end

FIB:
    set I2, 0
    set I3, 1
    set I4, 0
FIB_LP:
    ge I4, I1, FIB_DN
    add I5, I2, I3
    set I2, I3
    set I3, I5
    inc I4
    branch FIB_LP
FIB_DN:
    ret

IS_PRIME:
    lt I1, 2, NOT_PR
    set I3, 2
PR_LP:
    mul I4, I3, I3
    gt I4, I1, YES_PR
    mod I5, I1, I3
    eq I5, 0, NOT_PR
    inc I3
    branch PR_LP
YES_PR:
    set I2, 1
    ret
NOT_PR:
    set I2, 0
    ret

FACT:
    set I2, 1
    set I3, 2
FA_LP:
    gt I3, I1, FA_DN
    mul I2, I2, I3
    inc I3
    branch FA_LP
FA_DN:
    ret

GCD:
    eq I2, 0, GCD_DN
    mod I3, I1, I2
    set I1, I2
    set I2, I3
    branch GCD
GCD_DN:
    ret
