<CONSTANT SCORE <* 6 7>>

<ROUTINE FIB (N "AUX" (A 0) (B 1) (I 2) T)
    <COND (<L? .N 1> <RETURN 0>)>
    <REPEAT ()
        <COND (<G? .I .N> <RETURN .B>)>
        <SET T <+ .A .B>>
        <SET A .B>
        <SET B .T>
        <SET I <+ .I 1>>>>

<ROUTINE PRIME? (N "AUX" (D 2))
    <COND (<L? .N 2> <RFALSE>)>
    <REPEAT ()
        <COND (<G? <* .D .D> .N> <RTRUE>)
              (<0? <MOD .N .D>> <RFALSE>)>
        <SET D <+ .D 1>>>>

<ROUTINE FACTORIAL (N "AUX" (ACC 1))
    <REPEAT ()
        <COND (<L? .N 2> <RETURN .ACC>)>
        <SET ACC <* .ACC .N>>
        <SET N <- .N 1>>>>

<ROUTINE GCD (A B "AUX" T)
    <REPEAT ()
        <COND (<0? .B> <RETURN .A>)>
        <SET T <MOD .A .B>>
        <SET A .B>
        <SET B .T>>>

<ROUTINE GUESS-CHECK (SECRET GUESS)
    <COND (<L? .GUESS .SECRET> <TELL "higher" CR>)
          (<G? .GUESS .SECRET> <TELL "lower" CR>)
          (ELSE <TELL "correct" CR>)>>

<ROUTINE MIN-MAX (TBL "AUX" (LEN <GET .TBL 0>) (LO <GET .TBL 1>) (HI <GET .TBL 1>) (I 2) V)
    <REPEAT ()
        <COND (<G? .I .LEN> <TELL N .LO " " N .HI CR> <RTRUE>)>
        <SET V <GET .TBL .I>>
        <COND (<L? .V .LO> <SET LO .V>)>
        <COND (<G? .V .HI> <SET HI .V>)>
        <SET I <+ .I 1>>>>

<ROUTINE C-TO-F (C) <+ </ <* .C 9> 5> 32>>
<ROUTINE EVEN? (N) <0? <MOD .N 2>>>

<ROUTINE CALC (A B OP)
    <COND (<==? .OP !\+> <+ .A .B>)
          (<==? .OP !\-> <- .A .B>)
          (<==? .OP !\*> <* .A .B>)
          (<AND <==? .OP !\/> <N==? .B 0>> </ .A .B>)
          (ELSE 0)>>

<ROUTINE GO ()
    <TELL N ,SCORE " fib=" N <FIB 7> " fact=" N <FACTORIAL 5> " gcd=" N <GCD 42 30> CR>
    <GUESS-CHECK 42 30>
    <QUIT>>
