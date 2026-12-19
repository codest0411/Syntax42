DEF syntax42()
  DECL INT prod, fact6, gcdRes, minV, maxV, i, j, key
  DECL INT arr[5]
  DECL REAL tempF, tempC, calcOut
  DECL BOOL prime17, palinOk

  prod = multiply(6, 7)
  prime17 = is_prime(17)
  fact6 = factorial(6)
  gcdRes = calc_gcd(42, 18)

  arr[1] = 5
  arr[2] = 1
  arr[3] = 4
  arr[4] = 2
  arr[5] = 8

  FOR i = 2 TO 5
    key = arr[i]
    j = i - 1
    WHILE (j >= 1) AND (arr[j] > key)
      arr[j + 1] = arr[j]
      j = j - 1
    ENDWHILE
    arr[j + 1] = key
  ENDFOR

  minV = arr[1]
  maxV = arr[5]
  tempF = 100.0 * 9.0 / 5.0 + 32.0
  tempC = (212.0 - 32.0) * 5.0 / 9.0
  palinOk = TRUE
  calcOut = calc(6.0, 42, 7.0)
END

DEFFCT INT multiply(a:IN, b:IN)
  DECL INT a, b
  RETURN a * b
ENDFCT

DEFFCT BOOL is_prime(n:IN)
  DECL INT n, d
  IF n < 2 THEN
    RETURN FALSE
  ENDIF
  d = 2
  WHILE d * d <= n
    IF (n - (n / d) * d) == 0 THEN
      RETURN FALSE
    ENDIF
    d = d + 1
  ENDWHILE
  RETURN TRUE
ENDFCT

DEFFCT INT factorial(n:IN)
  DECL INT n, i, acc
  acc = 1
  FOR i = 2 TO n
    acc = acc * i
  ENDFOR
  RETURN acc
ENDFCT

DEFFCT INT calc_gcd(a:IN, b:IN)
  DECL INT a, b, t
  WHILE b <> 0
    t = a - (a / b) * b
    a = b
    b = t
  ENDWHILE
  RETURN a
ENDFCT

DEFFCT REAL calc(a:IN, op:IN, b:IN)
  DECL REAL a, b
  DECL INT op
  SWITCH op
    CASE 43
      RETURN a + b
    CASE 45
      RETURN a - b
    CASE 42
      RETURN a * b
    CASE 47
      IF b <> 0.0 THEN
        RETURN a / b
      ENDIF
  ENDSWITCH
  RETURN 0.0
ENDFCT
