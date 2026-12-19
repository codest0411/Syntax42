USING: assocs hashtables kernel math math.functions math.order
sequences sorting strings ;
IN: syntax42

: answer ( -- n ) 6 7 * ;

: fib ( n -- seq )
    0 1 rot [ drop [ dupd + ] keep ] replicate 2drop ;

: prime? ( n -- ? )
    dup 2 < [ drop f ] [
        dup sqrt >integer 2 swap [a,b]
        [ dupd mod 0 = ] any? nip not
    ] if ;

: palindrome? ( str -- ? )
    dup reverse = ;

: factorial ( n -- n! )
    1 [1,b] 1 [ * ] reduce ;

: reverse-str ( str -- str' )
    reverse ;

: bin>dec ( str -- n )
    0 [ 48 - swap 2 * + ] reduce ;

: sort-nums ( seq -- seq' )
    sort ;

: gcd ( a b -- g )
    [ dup 0 = not ] [ tuck mod ] while drop ;

: guess-check ( secret guess -- msg )
    2dup < [ 2drop "lower" ] [
        > [ "higher" ] [ "correct" ] if
    ] if ;

: min-max ( seq -- min max )
    [ infimum ] [ supremum ] bi ;

: char-freq ( str -- assoc )
    H{ } clone [ [ over inc-at ] each ] keep ;

: c>f ( c -- f ) 9 * 5 / 32 + ;
: f>c ( f -- c ) 32 - 5 * 9 / ;

: even-or-odd ( n -- str )
    even? "even" "odd" ? ;

: calc ( a b op -- val )
    {
        { "+" [ + ] }
        { "-" [ - ] }
        { "*" [ * ] }
        { "/" [ / ] }
    } case ;
