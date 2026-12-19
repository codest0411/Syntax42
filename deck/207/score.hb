PROCEDURE Main()
   LOCAL aNums := { 42, 7, 19, 3, 25 }
   LOCAL aMM
   ASort( aNums )
   aMM := MinMax( aNums )
   ? "Answer:", Answer42(), "Fib(8):", Fib(8), "Prime(29):", IsPrime(29)
   ? "Pal:", IsPalindrome("racecar"), "Fact(6):", Factorial(6), "Rev:", ReverseStr("Syntax42")
   ? "Bin2Dec:", BinToDec("101010"), "GCD:", Gcd(84, 30), "Guess:", GuessCheck(42, 30)
   ? "MinMax:", aMM[1], aMM[2], "20C->F:", CToF(20), "Even:", EvenOrOdd(42), "Calc:", Calc("*", 6, 7)
   RETURN

FUNCTION Answer42()
   RETURN 6 * 7

FUNCTION Fib( n )
   LOCAL a := 0, b := 1, i, nxt
   FOR i := 1 TO n
      nxt := a + b; a := b; b := nxt
   NEXT
   RETURN a

FUNCTION IsPrime( n )
   LOCAL d
   IF n < 2; RETURN .F.; ENDIF
   FOR d := 2 TO Int( Sqrt( n ) )
      IF n % d == 0; RETURN .F.; ENDIF
   NEXT
   RETURN .T.

FUNCTION ReverseStr( s )
   LOCAL out := "", i
   FOR i := Len( s ) TO 1 STEP -1
      out += SubStr( s, i, 1 )
   NEXT
   RETURN out

FUNCTION IsPalindrome( s )
   RETURN s == ReverseStr( s )

FUNCTION Factorial( n )
   LOCAL acc := 1, i
   FOR i := 2 TO n; acc *= i; NEXT
   RETURN acc

FUNCTION BinToDec( bits )
   LOCAL acc := 0, i
   FOR i := 1 TO Len( bits )
      acc := acc * 2 + iif( SubStr( bits, i, 1 ) == "1", 1, 0 )
   NEXT
   RETURN acc

FUNCTION Gcd( a, b )
   LOCAL t
   DO WHILE b != 0
      t := a % b; a := b; b := t
   ENDDO
   RETURN a

FUNCTION GuessCheck( secret, guess )
   IF guess < secret; RETURN "higher"; ENDIF
   IF guess > secret; RETURN "lower"; ENDIF
   RETURN "correct"

FUNCTION MinMax( aNums )
   LOCAL lo := aNums[1], hi := aNums[1], x
   FOR EACH x IN aNums
      IF x < lo; lo := x; ENDIF
      IF x > hi; hi := x; ENDIF
   NEXT
   RETURN { lo, hi }

FUNCTION CharFreq( s )
   LOCAL hFreq := { => }, i, ch
   FOR i := 1 TO Len( s )
      ch := SubStr( s, i, 1 )
      hFreq[ ch ] := hb_HGetDef( hFreq, ch, 0 ) + 1
   NEXT
   RETURN hFreq

FUNCTION CToF( c ); RETURN c * 9 / 5 + 32
FUNCTION FToC( f ); RETURN ( f - 32 ) * 5 / 9
FUNCTION EvenOrOdd( n ); RETURN iif( n % 2 == 0, "even", "odd" )

FUNCTION Calc( op, a, b )
   DO CASE
      CASE op == "+"; RETURN a + b
      CASE op == "-"; RETURN a - b
      CASE op == "*"; RETURN a * b
      CASE op == "/"; RETURN iif( b != 0, a / b, 0 )
   ENDCASE
   RETURN 0
