( Syntax42 suite in Multi-User Forth for FuzzBall MUCK )
: answer ( -- n ) 6 7 * ;

: fib ( n -- f )
  dup 2 < if exit then
  0 1 rot 1 - 1 swap 1 for
    pop over + swap
  repeat
  swap pop
;

: prime? ( n -- b )
  dup 2 < if pop 0 exit then
  2 begin
    over over dup * >= while
    over over % 0 = if pop pop 0 exit then
    1 +
  repeat
  pop pop 1
;

: factorial ( n -- f )
  1 swap 2 swap 1 for
    *
  repeat
;

: reverse-str ( s -- s' )
  "" swap begin
    dup strlen 0 > while
    1 strcut swap rot strcat swap
  repeat
  pop
;

: palindrome? ( s -- b ) dup reverse-str stringcmp 0 = ;

: bin->dec ( s -- n )
  0 swap begin
    dup strlen 0 > while
    1 strcut swap atoi rot 2 * + swap
  repeat
  pop
;

: gcd ( a b -- g )
  begin dup 0 != while tuck % repeat pop
;

: guess-check ( secret guess -- s )
  over over < if pop pop "higher" exit then
  > if "lower" else "correct" then
;

: c->f ( c -- f ) 9 * 5 / 32 + ;
: f->c ( f -- c ) 32 - 5 * 9 / ;
: even? ( n -- b ) 2 % 0 = ;

: calc ( a b op -- r )
  dup "+" stringcmp 0 = if pop + exit then
  dup "-" stringcmp 0 = if pop - exit then
  dup "*" stringcmp 0 = if pop * exit then
  pop /
;

: main ( s -- )
  pop
  "42=" answer intostr strcat
  " fib10=" strcat 10 fib intostr strcat
  " prime17=" strcat 17 prime? intostr strcat
  " fact6=" strcat 6 factorial intostr strcat
  " rev=" strcat "MUF" reverse-str strcat
  " bin=" strcat "101010" bin->dec intostr strcat
  " gcd=" strcat 84 30 gcd intostr strcat
  " guess=" strcat 42 40 guess-check strcat
  " 25C=" strcat 25 c->f intostr strcat
  " calc=" strcat 6 7 "*" calc intostr strcat
  me @ swap notify
;
