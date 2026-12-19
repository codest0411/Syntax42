HAI 1.2

HOW IZ I multiply YR a AN YR b
  FOUND YR PRODUKT OF a AN b
IF U SAY SO

HOW IZ I fibonacci YR n
  I HAS A a ITZ 0
  I HAS A b ITZ 1
  I HAS A i ITZ 0
  IM IN YR fibloop
    BOTH SAEM i AN n, O RLY?
      YA RLY, GTFO
    OIC
    VISIBLE a
    I HAS A nxt ITZ SUM OF a AN b
    a R b
    b R nxt
    i R SUM OF i AN 1
  IM OUTTA YR fibloop
IF U SAY SO

HOW IZ I factorial YR n
  I HAS A acc ITZ 1
  I HAS A i ITZ 2
  IM IN YR factloop
    DIFFRINT i AN SMALLR OF i AN n, O RLY?
      YA RLY, GTFO
    OIC
    acc R PRODUKT OF acc AN i
    i R SUM OF i AN 1
  IM OUTTA YR factloop
  FOUND YR acc
IF U SAY SO

HOW IZ I gcd YR a AN YR b
  IM IN YR gcdloop
    BOTH SAEM b AN 0, O RLY?
      YA RLY, GTFO
    OIC
    I HAS A t ITZ MOD OF a AN b
    a R b
    b R t
  IM OUTTA YR gcdloop
  FOUND YR a
IF U SAY SO

HOW IZ I guess_check YR target AN YR guess
  BOTH SAEM guess AN target, O RLY?
    YA RLY, FOUND YR "correct"
    NO WAI
      BOTH SAEM guess AN SMALLR OF guess AN target, O RLY?
        YA RLY, FOUND YR "higher"
        NO WAI, FOUND YR "lower"
      OIC
  OIC
IF U SAY SO

HOW IZ I even_or_odd YR n
  BOTH SAEM MOD OF n AN 2 AN 0, O RLY?
    YA RLY, FOUND YR "even"
    NO WAI, FOUND YR "odd"
  OIC
IF U SAY SO

HOW IZ I c_to_f YR c
  FOUND YR SUM OF QUOSHUNT OF PRODUKT OF c AN 9.0 AN 5.0 AN 32.0
IF U SAY SO

HOW IZ I calc YR a AN YR op AN YR b
  op, WTF?
    OMG "+", FOUND YR SUM OF a AN b
    OMG "-", FOUND YR DIFF OF a AN b
    OMG "*", FOUND YR PRODUKT OF a AN b
    OMG "/", FOUND YR QUOSHUNT OF a AN b
    OMGWTF, FOUND YR 0
  OIC
IF U SAY SO

VISIBLE "1) 6*7 = " AN I IZ multiply YR 6 AN YR 7 MKAY
I IZ fibonacci YR 7 MKAY
VISIBLE "5) fact(6) = " AN I IZ factorial YR 6 MKAY
VISIBLE "9) gcd(42,18) = " AN I IZ gcd YR 42 AN YR 18 MKAY
VISIBLE "10) guess(42,30) = " AN I IZ guess_check YR 42 AN YR 30 MKAY
VISIBLE "13) 100C->F = " AN I IZ c_to_f YR 100.0 MKAY
VISIBLE "14) 42 is " AN I IZ even_or_odd YR 42 MKAY
VISIBLE "15) calc(6,*,7) = " AN I IZ calc YR 6 AN YR "*" AN YR 7 MKAY

KTHXBYE
