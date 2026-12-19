class SYNTAX42
create make
feature
    answer: INTEGER do Result := 6 * 7 ensure Result = 42 end

    fib (n: INTEGER): INTEGER
        local a, b, t, i: INTEGER
        do
            a := 0; b := 1
            from i := 1 until i > n loop
                t := a + b; a := b; b := t
                i := i + 1
            end
            Result := a
        end

    is_prime (n: INTEGER): BOOLEAN
        local d: INTEGER
        do
            if n < 2 then Result := False
            else
                Result := True
                from d := 2 until d * d > n or not Result loop
                    if n \\ d = 0 then Result := False end
                    d := d + 1
                end
            end
        end

    reverse_str (s: STRING): STRING
        do Result := s.twin; Result.mirror end

    is_palindrome (s: STRING): BOOLEAN
        do Result := s.same_string (reverse_str (s)) end

    factorial (n: INTEGER): INTEGER_64
        local i: INTEGER
        do
            Result := 1
            from i := 2 until i > n loop Result := Result * i; i := i + 1 end
        end

    bin_to_dec (bits: STRING): INTEGER
        local i: INTEGER
        do
            Result := 0
            from i := 1 until i > bits.count loop
                Result := Result * 2 + (if bits [i] = '1' then 1 else 0 end)
                i := i + 1
            end
        end

    gcd (a0, b0: INTEGER): INTEGER
        local a, b, t: INTEGER
        do
            a := a0; b := b0
            from until b = 0 loop t := a \\ b; a := b; b := t end
            Result := a
        end

    guess_check (target, g: INTEGER): STRING
        do
            if g < target then Result := "higher"
            elseif g > target then Result := "lower"
            else Result := "correct" end
        end

    c_to_f (c: REAL_64): REAL_64 do Result := c * 9.0 / 5.0 + 32.0 end
    f_to_c (f: REAL_64): REAL_64 do Result := (f - 32.0) * 5.0 / 9.0 end
    even_or_odd (n: INTEGER): STRING do Result := if n \\ 2 = 0 then "even" else "odd" end end

    calc (op: CHARACTER; a, b: REAL_64): REAL_64
        do
            inspect op
            when '+' then Result := a + b
            when '-' then Result := a - b
            when '*' then Result := a * b
            when '/' then if b /= 0.0 then Result := a / b end
            else Result := 0.0
            end
        end

    make
        do
            print ("ans=" + answer.out + " fib=" + fib (10).out + " prime=" + is_prime (29).out + "%N")
            print ("pal=" + is_palindrome ("radar").out + " fact=" + factorial (6).out + " bin=" + bin_to_dec ("101010").out + "%N")
            print ("gcd=" + gcd (84, 30).out + " guess=" + guess_check (42, 42) + " parity=" + even_or_odd (42) + "%N")
        end
end
