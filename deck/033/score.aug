module Syntax42 =
  autoload xfm

  let eol        = Util.eol
  let sep        = del /[ \t]*=[ \t]*/ " = "
  let key_re     = /[A-Za-z_][A-Za-z0-9_.]*/
  let value_re   = /[^\n]*/

  let comment    = [ label "#comment" . del /#[ \t]*/ "# " . store /[^\n]*/ . eol ]
  let empty      = [ del /[ \t]*\n/ "\n" ]
  let entry      = [ key key_re . sep . store value_re . eol ]

  let lns        = (comment | empty | entry)*
  let filter     = incl "/etc/syntax42.conf"
  let xfm        = transform lns filter

  let sample_conf =
    "# Syntax42 challenge snapshot\n"
    . "answer = 42\n"
    . "fibonacci_8 = 0,1,1,2,3,5,8,13\n"
    . "prime_17 = true\n"
    . "palindrome_racecar = true\n"
    . "factorial_6 = 720\n"
    . "reverse_syntax = xatnys\n"
    . "bin_101010 = 42\n"
    . "sorted = 3,7,19,25,42\n"
    . "gcd_42_30 = 6\n"
    . "guess_30_42 = higher\n"
    . "minmax = 3..42\n"
    . "freq_a = 3\n"
    . "temp_25c_f = 77\n"
    . "parity_42 = even\n"
    . "calc_mul = 42\n"

  test lns get sample_conf =
    { "#comment" = "Syntax42 challenge snapshot" }
    { "answer" = "42" }
    { "fibonacci_8" = "0,1,1,2,3,5,8,13" }
    { "prime_17" = "true" }
    { "palindrome_racecar" = "true" }
    { "factorial_6" = "720" }
    { "reverse_syntax" = "xatnys" }
    { "bin_101010" = "42" }
    { "sorted" = "3,7,19,25,42" }
    { "gcd_42_30" = "6" }
    { "guess_30_42" = "higher" }
    { "minmax" = "3..42" }
    { "freq_a" = "3" }
    { "temp_25c_f" = "77" }
    { "parity_42" = "even" }
    { "calc_mul" = "42" }
