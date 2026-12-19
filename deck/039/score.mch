MACHINE Syntax42

SETS
    PARITY = {even_val, odd_val};
    HINT = {higher, lower, correct};
    OP = {op_add, op_sub, op_mul, op_div}

CONSTANTS
    answer42,
    sample_seq

PROPERTIES
    answer42 = 6 * 7 &
    answer42 = 42 &
    sample_seq : seq(NAT) &
    sample_seq = [42, 7, 19, 3, 25]

VARIABLES
    current_score,
    min_score,
    max_score

INVARIANT
    current_score : NAT &
    min_score : NAT &
    max_score : NAT &
    min_score <= max_score

INITIALISATION
    current_score := answer42 ||
    min_score := min(ran(sample_seq)) ||
    max_score := max(ran(sample_seq))

OPERATIONS
    res <-- get_answer42 =
        BEGIN
            res := answer42
        END;

    res <-- get_parity(nn) =
        PRE nn : NAT
        THEN
            IF nn mod 2 = 0 THEN
                res := even_val
            ELSE
                res := odd_val
            END
        END;

    res <-- check_guess(guess, target) =
        PRE guess : INT & target : INT
        THEN
            IF guess < target THEN
                res := higher
            ELSIF guess > target THEN
                res := lower
            ELSE
                res := correct
            END
        END;

    res <-- celsius_to_fahrenheit(cc) =
        PRE cc : INT
        THEN
            res := (cc * 9) / 5 + 32
        END;

    res <-- calculate(aa, bb, op) =
        PRE aa : INT & bb : INT & op : OP & (op = op_div => bb /= 0)
        THEN
            CASE op OF
                EITHER op_add THEN res := aa + bb
                OR op_sub THEN res := aa - bb
                OR op_mul THEN res := aa * bb
                OR op_div THEN res := aa / bb
                END
            END
        END;

    lo, hi <-- get_bounds =
        BEGIN
            lo := min_score ||
            hi := max_score
        END
END
