DIM nums(4)
nums(0) = 42 : nums(1) = 7 : nums(2) = 19 : nums(3) = 3 : nums(4) = 25
PRINT "42 = "; FNanswer42
PRINT "Fib(8) = "; FNfib(8)
PRINT "Prime(17) = "; FNprime(17)
PRINT "Palindrome(racecar) = "; FNpal("racecar")
PRINT "Fact(6) = "; FNfact(6)
PRINT "Rev(syntax) = "; FNrev("syntax")
PRINT "Bin(101010) = "; FNbin("101010")
PROCsort(nums(), 5)
PRINT "Min/Max = "; FNmin(nums(), 5); "/"; FNmax(nums(), 5)
PRINT "GCD(42,30) = "; FNgcd(42, 30)
PRINT "Guess(30,42) = "; FNguess(30, 42)
PRINT "Count(a in banana) = "; FNfreq("banana", "a")
PRINT "25C in F = "; FNctof(25)
PRINT "42 is "; FNeven(42)
PRINT "Calc(6*7) = "; FNcalc(6, 7, "*")
END

DEF FNanswer42 = 6 * 7

DEF FNfib(n%)
LOCAL a%, b%, t%, i%
a% = 0 : b% = 1
FOR i% = 1 TO n%
  t% = a% + b% : a% = b% : b% = t%
NEXT
= a%

DEF FNprime(n%)
LOCAL d%
IF n% < 2 THEN = FALSE
d% = 2
WHILE d% * d% <= n%
  IF n% MOD d% = 0 THEN = FALSE
  d% += 1
ENDWHILE
= TRUE

DEF FNrev(s$)
LOCAL i%, out$
out$ = ""
FOR i% = LEN(s$) TO 1 STEP -1
  out$ += MID$(s$, i%, 1)
NEXT
= out$

DEF FNpal(s$) = (s$ = FNrev(s$))

DEF FNfact(n%)
LOCAL acc%, i%
acc% = 1
FOR i% = 2 TO n% : acc% *= i% : NEXT
= acc%

DEF FNbin(b$)
LOCAL v%, i%
v% = 0
FOR i% = 1 TO LEN(b$)
  v% = v% * 2 + (MID$(b$, i%, 1) = "1") AND 1
NEXT
= v%

DEF PROCsort(a%(), n%)
LOCAL i%, j%, t%
FOR i% = 0 TO n% - 2
  FOR j% = 0 TO n% - i% - 2
    IF a%(j%) > a%(j% + 1) THEN t% = a%(j%) : a%(j%) = a%(j% + 1) : a%(j% + 1) = t%
  NEXT
NEXT
ENDPROC

DEF FNgcd(a%, b%)
LOCAL t%
WHILE b% <> 0
  t% = a% MOD b% : a% = b% : b% = t%
ENDWHILE
= a%

DEF FNguess(g%, t%)
IF g% < t% THEN = "higher"
IF g% > t% THEN = "lower"
= "correct"

DEF FNmin(a%(), n%)
LOCAL m%, i%
m% = a%(0)
FOR i% = 1 TO n% - 1 : IF a%(i%) < m% THEN m% = a%(i%)
NEXT
= m%

DEF FNmax(a%(), n%)
LOCAL m%, i%
m% = a%(0)
FOR i% = 1 TO n% - 1 : IF a%(i%) > m% THEN m% = a%(i%)
NEXT
= m%

DEF FNfreq(s$, ch$)
LOCAL c%, i%
c% = 0
FOR i% = 1 TO LEN(s$) : IF MID$(s$, i%, 1) = ch$ THEN c% += 1
NEXT
= c%

DEF FNctof(c) = (c * 9 / 5) + 32
DEF FNeven(n%) = MID$("evenodd", 1 + 4 * (n% MOD 2), 4)

DEF FNcalc(a, b, op$)
CASE op$ OF
  WHEN "+": = a + b
  WHEN "-": = a - b
  WHEN "*": = a * b
  WHEN "/": = a / b
ENDCASE
= 0
