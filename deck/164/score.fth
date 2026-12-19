: answer ( -- n ) 6 7 * ;

: fib ( n -- f )
  0 1 rot 0 ?do over + swap loop drop ;

: prime? ( n -- flag )
  dup 2 < if drop 0 exit then
  dup 2 = if drop -1 exit then
  dup 2 do
    dup i mod 0= if drop 0 unloop exit then
  loop drop -1 ;

: factorial ( n -- n! )
  1 swap 1+ 1 ?do i * loop ;

: reverse-str ( addr u -- )
  0 ?do 2dup + 1- i - c@ emit drop loop drop ;

: palindrome? ( addr u -- flag )
  2dup 0 ?do
    2dup i + c@ -rot over 1- i - + c@ <> if
      2drop 0 unloop exit
    then
  loop 2drop -1 ;

: bin>dec ( addr u -- n )
  0 -rot bounds ?do 2* i c@ [char] 1 = if 1+ then loop ;

: gcd ( a b -- g )
  begin dup while tuck mod repeat drop ;

: guess-check ( secret guess -- )
  2dup < if ." lower" else > if ." higher" else ." correct" then then ;

: min-max ( addr u -- min max )
  over @ dup 2swap cells bounds ?do
    i @ min swap i @ max swap
  cell +loop ;

: c>f ( c -- f ) 9 * 5 / 32 + ;
: f>c ( f -- c ) 32 - 5 * 9 / ;

: even-or-odd ( n -- )
  1 and if ." odd" else ." even" then ;

: calc ( a b op -- res )
  case
    [char] + of + endof
    [char] - of - endof
    [char] * of * endof
    [char] / of / endof
  endcase ;

: sort-pair ( a b -- lo hi ) 2dup > if swap then ;
