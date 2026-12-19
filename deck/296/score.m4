divert(-1)
dnl Syntax42 - GNU M4
define(`multiply', `eval(`($1) * ($2)')')

define(`fib_loop', `ifelse(eval($1 <= 0), 1, `', `$2`'ifelse(eval($1 > 1), 1, `, fib_loop(decr($1), $3, eval($2 + $3))')')')
define(`fibonacci', `fib_loop($1, 0, 1)')

define(`fact', `ifelse(eval($1 <= 1), 1, `1', `eval($1 * fact(decr($1)))')')

define(`rev_str', `ifelse(len(`$1'), 0, `', `rev_str(substr(`$1', 1))`'substr(`$1', 0, 1)')')
define(`is_palin', `ifelse(`$1', rev_str(`$1'), `true', `false')')

define(`gcd', `ifelse(eval($2 == 0), 1, `$1', `gcd($2, eval($1 % $2))')')

define(`guess_check', `ifelse(eval($2 < $1), 1, `higher', `ifelse(eval($2 > $1), 1, `lower', `correct')')')

define(`c_to_f', `eval(`($1) * 9 / 5 + 32')')
define(`f_to_c', `eval(`(($1) - 32) * 5 / 9')')
define(`even_or_odd', `ifelse(eval(`($1) % 2 == 0'), 1, `even', `odd')')

define(`calc', `ifelse(`$2', `+', `eval($1 + $3)', `$2', `-', `eval($1 - $3)', `$2', `*', `eval($1 * $3)', `$2', `/', `eval($1 / $3)', `0')')
divert(0)dnl
1) 6*7 = multiply(6, 7)
2) fib(7) = fibonacci(7)
4) palin(racecar) = is_palin(`racecar')
5) fact(6) = fact(6)
6) rev(syntax) = rev_str(`syntax')
9) gcd(42,18) = gcd(42, 18)
10) guess(42,30) = guess_check(42, 30)
13) 100C->F = c_to_f(100), 212F->C = f_to_c(212)
14) 42 is even_or_odd(42)
15) calc(6,*,7) = calc(6, `*', 7)
