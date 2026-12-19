m4_init()
m4_define([S42_MUL], [m4_eval([$1 * $2])])
m4_define([S42_FACT], [m4_if(m4_eval([$1 <= 1]), [1], [1], [m4_eval([$1 * ]S42_FACT(m4_decr([$1])))])])
m4_define([S42_GCD], [m4_if([$2], [0], [$1], [S42_GCD([$2], m4_eval([$1 % $2]))])])
m4_define([S42_PARITY], [m4_if(m4_eval([$1 % 2]), [0], [even], [odd])])
m4_define([S42_CTOF], [m4_eval([($1 * 9) / 5 + 32])])
m4_define([S42_GUESS], [m4_if(m4_eval([$2 < $1]), [1], [higher], m4_eval([$2 > $1]), [1], [lower], [correct])])
m4_define([S42_CALC], [m4_case([$2],
  [+], [m4_eval([$1 + $3])],
  [-], [m4_eval([$1 - $3])],
  [*], [m4_eval([$1 * $3])],
  [/], [m4_eval([$1 / $3])],
  [0])])

m4_divert_push([0])dnl
AC_DEFUN([SYNTAX42_REPORT], [
  m4_for([_i], [1], [5], [1], [dnl
    item=_i parity=S42_PARITY(_i)
  ])
  answer=S42_MUL([6], [7])
  fact6=S42_FACT([6])
  gcd=S42_GCD([42], [18])
  guess=S42_GUESS([42], [30])
  boiling_f=S42_CTOF([100])
  calc=S42_CALC([6], [*], [7])
])
m4_divert_pop([0])dnl
