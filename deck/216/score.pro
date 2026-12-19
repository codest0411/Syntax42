FUNCTION fib_seq, n
  COMPILE_OPT idl2
  seq = LONARR(n)
  a = 0L & b = 1L
  FOR i = 0, n - 1 DO BEGIN
    seq[i] = a & nxt = a + b & a = b & b = nxt
  ENDFOR
  RETURN, seq
END

FUNCTION is_prime, n
  COMPILE_OPT idl2
  IF n LT 2 THEN RETURN, 0B
  FOR d = 2L, LONG(SQRT(n)) DO IF (n MOD d) EQ 0 THEN RETURN, 0B
  RETURN, 1B
END

FUNCTION reverse_str, s
  COMPILE_OPT idl2
  out = ''
  FOR i = STRLEN(s) - 1, 0, -1 DO out += STRMID(s, i, 1)
  RETURN, out
END

FUNCTION factorial_calc, n
  COMPILE_OPT idl2
  acc = 1LL
  FOR i = 2, n DO acc *= i
  RETURN, acc
END

FUNCTION bin_to_dec, bits
  COMPILE_OPT idl2
  acc = 0L
  FOR i = 0, STRLEN(bits) - 1 DO acc = acc * 2 + (STRMID(bits, i, 1) EQ '1')
  RETURN, acc
END

FUNCTION gcd_calc, a_in, b_in
  COMPILE_OPT idl2
  a = a_in & b = b_in
  WHILE b NE 0 DO BEGIN
    t = a MOD b & a = b & b = t
  ENDWHILE
  RETURN, a
END

FUNCTION guess_check, secret, guess
  COMPILE_OPT idl2
  IF guess LT secret THEN RETURN, 'higher'
  IF guess GT secret THEN RETURN, 'lower'
  RETURN, 'correct'
END

FUNCTION calc_op, op, a, b
  COMPILE_OPT idl2
  CASE op OF
    '+': RETURN, a + b
    '-': RETURN, a - b
    '*': RETURN, a * b
    '/': RETURN, (b NE 0.0) ? a / b : 0.0
  ENDCASE
END

PRO syntax42
  COMPILE_OPT idl2
  answer = 6 * 7
  arr = [42, 7, 19, 3, 25]
  sorted = arr[SORT(arr)]
  pal = ('racecar' EQ reverse_str('racecar'))
  c2f = 20.0 * 9.0 / 5.0 + 32.0
  f2c = (68.0 - 32.0) * 5.0 / 9.0
  parity = ((answer MOD 2) EQ 0) ? 'even' : 'odd'
  PRINT, answer, fib_seq(8), is_prime(29), pal, factorial_calc(6), bin_to_dec('101010')
  PRINT, sorted, gcd_calc(84, 30), guess_check(answer, 30), MIN(arr), MAX(arr), c2f, f2c, parity, calc_op('*', 6, 7)
END
