PROCEDURE Main()
    LOCAL aFib, aSorted, aMM
    aFib := Fibonacci( 7 )
    aSorted := SortArray( { 9, 2, 7, 4 } )
    aMM := MinMax( { 9, 2, 7, 4 } )
    ? Answer(), IsPrime( 29 ), IsPalindrome( "radar" ), Factorial( 5 ), BinToDec( "101010" )
    ? Gcd( 42, 30 ), GuessCheck( 42, 30 ), aMM[ 1 ], aMM[ 2 ], CToF( 100 ), EvenOrOdd( 42 ), Calc( 6, 7, "*" )
RETURN

FUNCTION Answer()
RETURN 6 * 7

FUNCTION Fibonacci( n )
    LOCAL aSeq := {}, i
    FOR i := 1 TO n
        AAdd( aSeq, iif( i <= 2, i - 1, aSeq[ i - 1 ] + aSeq[ i - 2 ] ) )
    NEXT
RETURN aSeq

FUNCTION IsPrime( n )
    LOCAL d := 2
    IF n < 2; RETURN .F.; ENDIF
    DO WHILE d * d <= n
        IF n % d == 0; RETURN .F.; ENDIF
        d++
    ENDDO
RETURN .T.

FUNCTION ReverseStr( cStr )
    LOCAL i, cOut := ""
    FOR i := Len( cStr ) TO 1 STEP -1
        cOut += SubStr( cStr, i, 1 )
    NEXT
RETURN cOut

FUNCTION IsPalindrome( cStr )
RETURN Lower( cStr ) == Lower( ReverseStr( cStr ) )

FUNCTION Factorial( n )
    LOCAL i, nAcc := 1
    FOR i := 2 TO n; nAcc *= i; NEXT
RETURN nAcc

FUNCTION BinToDec( cBits )
    LOCAL i, nVal := 0
    FOR i := 1 TO Len( cBits )
        nVal := nVal * 2 + iif( SubStr( cBits, i, 1 ) == "1", 1, 0 )
    NEXT
RETURN nVal

FUNCTION SortArray( aNums )
    LOCAL aCopy := AClone( aNums )
RETURN ASort( aCopy )

FUNCTION Gcd( a, b )
    LOCAL t
    a := Abs( a ); b := Abs( b )
    DO WHILE b != 0; t := a % b; a := b; b := t; ENDDO
RETURN a

FUNCTION GuessCheck( nSecret, nGuess )
    IF nGuess < nSecret; RETURN "higher"; ENDIF
    IF nGuess > nSecret; RETURN "lower"; ENDIF
RETURN "correct"

FUNCTION MinMax( aNums )
    LOCAL i, nLo := aNums[ 1 ], nHi := aNums[ 1 ]
    FOR i := 2 TO Len( aNums )
        IF aNums[ i ] < nLo; nLo := aNums[ i ]; ENDIF
        IF aNums[ i ] > nHi; nHi := aNums[ i ]; ENDIF
    NEXT
RETURN { nLo, nHi }

FUNCTION CharFreq( cStr )
    LOCAL i, cCh, hFreq := {=>}
    FOR i := 1 TO Len( cStr )
        cCh := SubStr( cStr, i, 1 )
        hFreq[ cCh ] := iif( hb_HHasKey( hFreq, cCh ), hFreq[ cCh ] + 1, 1 )
    NEXT
RETURN hFreq

FUNCTION CToF( c ); RETURN c * 9 / 5 + 32
FUNCTION FToC( f ); RETURN ( f - 32 ) * 5 / 9
FUNCTION EvenOrOdd( n ); RETURN iif( n % 2 == 0, "even", "odd" )

FUNCTION Calc( a, b, cOp )
    DO CASE
    CASE cOp == "+"; RETURN a + b
    CASE cOp == "-"; RETURN a - b
    CASE cOp == "*"; RETURN a * b
    CASE cOp == "/" .AND. b != 0; RETURN a / b
    ENDCASE
RETURN 0
