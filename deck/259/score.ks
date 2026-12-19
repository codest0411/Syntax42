// Syntax42 - KerboScript

FUNCTION multiply {
  PARAMETER a, b.
  RETURN a * b.
}

FUNCTION fibonacci {
  PARAMETER n.
  LOCAL out IS LIST().
  LOCAL a IS 0.
  LOCAL b IS 1.
  FROM { LOCAL i IS 0. } UNTIL i >= n STEP { SET i TO i + 1. } DO {
    out:ADD(a).
    LOCAL nxt IS a + b.
    SET a TO b.
    SET b TO nxt.
  }
  RETURN out.
}

FUNCTION is_prime {
  PARAMETER n.
  IF n < 2 { RETURN FALSE. }
  LOCAL d IS 2.
  UNTIL d * d > n {
    IF MOD(n, d) = 0 { RETURN FALSE. }
    SET d TO d + 1.
  }
  RETURN TRUE.
}

FUNCTION rev_str {
  PARAMETER s.
  LOCAL out IS "".
  FROM { LOCAL i IS s:LENGTH - 1. } UNTIL i < 0 STEP { SET i TO i - 1. } DO {
    SET out TO out + s:SUBSTRING(i, 1).
  }
  RETURN out.
}

FUNCTION is_palindrome {
  PARAMETER s.
  LOCAL lower IS s:TOLOWER().
  RETURN lower = rev_str(lower).
}

FUNCTION factorial {
  PARAMETER n.
  LOCAL res IS 1.
  FROM { LOCAL i IS 2. } UNTIL i > n STEP { SET i TO i + 1. } DO {
    SET res TO res * i.
  }
  RETURN res.
}

FUNCTION bin_to_dec {
  PARAMETER bits.
  LOCAL acc IS 0.
  FROM { LOCAL i IS 0. } UNTIL i >= bits:LENGTH STEP { SET i TO i + 1. } DO {
    SET acc TO acc * 2 + CHOOSE 1 IF bits:SUBSTRING(i, 1) = "1" ELSE 0.
  }
  RETURN acc.
}

FUNCTION sort_nums {
  PARAMETER xs.
  LOCAL arr IS xs:COPY().
  FROM { LOCAL i IS 1. } UNTIL i >= arr:LENGTH STEP { SET i TO i + 1. } DO {
    LOCAL key IS arr[i].
    LOCAL j IS i - 1.
    UNTIL j < 0 OR arr[j] <= key {
      SET arr[j + 1] TO arr[j].
      SET j TO j - 1.
    }
    SET arr[j + 1] TO key.
  }
  RETURN arr.
}

FUNCTION gcd {
  PARAMETER a, b.
  UNTIL b = 0 {
    LOCAL t IS MOD(a, b).
    SET a TO b.
    SET b TO t.
  }
  RETURN a.
}

FUNCTION guess_check {
  PARAMETER target, guess.
  IF guess < target { RETURN "higher". }
  ELSE IF guess > target { RETURN "lower". }
  RETURN "correct".
}

FUNCTION min_max {
  PARAMETER xs.
  LOCAL mn IS xs[0].
  LOCAL mx IS xs[0].
  FOR x IN xs {
    IF x < mn { SET mn TO x. }
    IF x > mx { SET mx TO x. }
  }
  RETURN LIST(mn, mx).
}

FUNCTION char_freq {
  PARAMETER s.
  LOCAL counts IS LEXICON().
  FROM { LOCAL i IS 0. } UNTIL i >= s:LENGTH STEP { SET i TO i + 1. } DO {
    LOCAL ch IS s:SUBSTRING(i, 1).
    IF counts:HASKEY(ch) { SET counts[ch] TO counts[ch] + 1. }
    ELSE { SET counts[ch] TO 1. }
  }
  RETURN counts.
}

FUNCTION c_to_f { PARAMETER c. RETURN c * 9 / 5 + 32. }
FUNCTION f_to_c { PARAMETER f. RETURN (f - 32) * 5 / 9. }
FUNCTION even_or_odd { PARAMETER n. RETURN CHOOSE "even" IF MOD(n, 2) = 0 ELSE "odd". }

FUNCTION calc {
  PARAMETER a, op, b.
  IF op = "+" { RETURN a + b. }
  ELSE IF op = "-" { RETURN a - b. }
  ELSE IF op = "*" { RETURN a * b. }
  ELSE IF op = "/" AND b <> 0 { RETURN a / b. }
  RETURN 0.
}

PRINT "mul=" + multiply(6, 7).
PRINT "prime=" + is_prime(17) + " pal=" + is_palindrome("racecar") + " fact=" + factorial(6).
PRINT "rev=" + rev_str("syntax") + " bin=" + bin_to_dec("101010") + " gcd=" + gcd(42, 18).
PRINT "guess=" + guess_check(42, 30) + " temp=" + c_to_f(100) + " parity=" + even_or_odd(42) + " calc=" + calc(6, "*", 7).
