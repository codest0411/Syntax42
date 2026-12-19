MAIN
    DEFINE ans, lo, hi, i INTEGER
    DEFINE nums DYNAMIC ARRAY OF INTEGER
    DEFINE freq DICTIONARY OF INTEGER

    LET ans = 6 * 7
    LET nums[1] = 42 LET nums[2] = 7 LET nums[3] = 19 LET nums[4] = 3 LET nums[5] = 25
    CALL sort_arr(nums)
    CALL min_max(nums) RETURNING lo, hi
    CALL char_freq("syntax42", freq)
    DISPLAY "Answer=", ans, " Fib8=", fib(8), " Prime29=", is_prime(29)
    DISPLAY "Pal=", is_palindrome("racecar"), " Fact6=", factorial(6), " Rev=", reverse_str("Syntax42")
    DISPLAY "Bin=", bin_to_dec("101010"), " GCD=", gcd(84, 30), " Guess=", guess_check(ans, 30)
    DISPLAY "MinMax=", lo, "/", hi, " Temp=", c_to_f(20), " Even=", even_or_odd(ans), " Calc=", calc("*", 6, 7)
END MAIN

FUNCTION fib(n INTEGER) RETURNS INTEGER
    DEFINE a, b, nxt, i INTEGER
    LET a = 0 LET b = 1
    FOR i = 1 TO n LET nxt = a + b LET a = b LET b = nxt END FOR
    RETURN a
END FUNCTION

FUNCTION is_prime(n INTEGER) RETURNS BOOLEAN
    DEFINE d INTEGER
    IF n < 2 THEN RETURN FALSE END IF
    LET d = 2
    WHILE d * d <= n
        IF n MOD d = 0 THEN RETURN FALSE END IF
        LET d = d + 1
    END WHILE
    RETURN TRUE
END FUNCTION

FUNCTION reverse_str(s STRING) RETURNS STRING
    DEFINE out STRING DEFINE i INTEGER
    LET out = ""
    FOR i = s.getLength() TO 1 STEP -1 LET out = out || s.getCharAt(i) END FOR
    RETURN out
END FUNCTION

FUNCTION is_palindrome(s STRING) RETURNS BOOLEAN
    RETURN s = reverse_str(s)
END FUNCTION

FUNCTION factorial(n INTEGER) RETURNS INTEGER
    DEFINE acc, i INTEGER
    LET acc = 1
    FOR i = 2 TO n LET acc = acc * i END FOR
    RETURN acc
END FUNCTION

FUNCTION bin_to_dec(bits STRING) RETURNS INTEGER
    DEFINE acc, i INTEGER
    LET acc = 0
    FOR i = 1 TO bits.getLength()
        LET acc = acc * 2 + IIF(bits.getCharAt(i) = "1", 1, 0)
    END FOR
    RETURN acc
END FUNCTION

FUNCTION sort_arr(arr DYNAMIC ARRAY OF INTEGER)
    DEFINE i, j, t INTEGER
    FOR i = 1 TO arr.getLength() - 1
        FOR j = i + 1 TO arr.getLength()
            IF arr[j] < arr[i] THEN LET t = arr[i] LET arr[i] = arr[j] LET arr[j] = t END IF
        END FOR
    END FOR
END FUNCTION

FUNCTION gcd(a INTEGER, b INTEGER) RETURNS INTEGER
    DEFINE t INTEGER
    WHILE b <> 0 LET t = a MOD b LET a = b LET b = t END WHILE
    RETURN a
END FUNCTION

FUNCTION guess_check(secret INTEGER, g INTEGER) RETURNS STRING
    IF g < secret THEN RETURN "higher" ELIF g > secret THEN RETURN "lower" ELSE RETURN "correct" END IF
END FUNCTION

FUNCTION min_max(arr DYNAMIC ARRAY OF INTEGER) RETURNS (INTEGER, INTEGER)
    DEFINE lo, hi, i INTEGER
    LET lo = arr[1] LET hi = arr[1]
    FOR i = 2 TO arr.getLength()
        IF arr[i] < lo THEN LET lo = arr[i] END IF
        IF arr[i] > hi THEN LET hi = arr[i] END IF
    END FOR
    RETURN lo, hi
END FUNCTION

FUNCTION char_freq(s STRING, freq DICTIONARY OF INTEGER)
    DEFINE i INTEGER DEFINE ch STRING
    FOR i = 1 TO s.getLength()
        LET ch = s.getCharAt(i)
        LET freq[ch] = IIF(freq.contains(ch), freq[ch] + 1, 1)
    END FOR
END FUNCTION

FUNCTION c_to_f(c FLOAT) RETURNS FLOAT RETURN c * 9.0 / 5.0 + 32.0 END FUNCTION
FUNCTION f_to_c(f FLOAT) RETURNS FLOAT RETURN (f - 32.0) * 5.0 / 9.0 END FUNCTION
FUNCTION even_or_odd(n INTEGER) RETURNS STRING RETURN IIF(n MOD 2 = 0, "even", "odd") END FUNCTION

FUNCTION calc(op STRING, a FLOAT, b FLOAT) RETURNS FLOAT
    CASE op
        WHEN "+" RETURN a + b
        WHEN "-" RETURN a - b
        WHEN "*" RETURN a * b
        WHEN "/" RETURN IIF(b <> 0, a / b, 0)
    END CASE
    RETURN 0
END FUNCTION
