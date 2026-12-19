alias s42_score { return $calc(6 * 7) }

alias s42_fib {
  var %n = $1, %a = 0, %b = 1, %i = 0, %out = ""
  while (%i < %n) {
    %out = $addtok(%out, %a, 44)
    var %t = $calc(%a + %b) | %a = %b | %b = %t
    inc %i
  }
  return %out
}

alias s42_prime {
  var %n = $1, %d = 2
  if (%n < 2) return $false
  while ($calc(%d * %d) <= %n) {
    if ($calc(%n % %d) == 0) return $false
    inc %d
  }
  return $true
}

alias s42_rev {
  var %s = $1, %i = $len(%s), %out = ""
  while (%i >= 1) { %out = %out $+ $mid(%s, %i, 1) | dec %i }
  return %out
}

alias s42_pal { return $iif($1 == $s42_rev($1), $true, $false) }

alias s42_fact {
  var %n = $1, %acc = 1, %i = 2
  while (%i <= %n) { %acc = $calc(%acc * %i) | inc %i }
  return %acc
}

alias s42_bin2dec { return $base($1, 2, 10) }
alias s42_sort { return $sorttok($1, 32, n) }

alias s42_gcd {
  var %a = $abs($1), %b = $abs($2)
  while (%b != 0) { var %t = $calc(%a % %b) | %a = %b | %b = %t }
  return %a
}

alias s42_guess {
  if ($2 < $1) return higher
  if ($2 > $1) return lower
  return correct
}

alias s42_minmax {
  var %sorted = $sorttok($1, 32, n)
  return $gettok(%sorted, 1, 32) $gettok(%sorted, -1, 32)
}

alias s42_charfreq {
  var %s = $1, %i = 1, %res = ""
  while (%i <= $len(%s)) {
    var %ch = $mid(%s, %i, 1)
    if ($istok(%res, %ch, 32) == $false) { %res = %res %ch $+ : $+ $count(%s, %ch) }
    inc %i
  }
  return %res
}

alias s42_c2f { return $calc($1 * 9 / 5 + 32) }
alias s42_f2c { return $calc(($1 - 32) * 5 / 9) }
alias s42_evenodd { return $iif($calc($1 % 2) == 0, even, odd) }
alias s42_calc { return $calc($1 $3 $2) }

alias s42_demo {
  echo -a $s42_score $s42_fib(7) $s42_prime(29) $s42_pal(radar) $s42_fact(5) $s42_bin2dec(101010)
  echo -a $s42_sort(9 2 7 4) $s42_gcd(42, 30) $s42_guess(42, 30) $s42_minmax(9 2 7 4) $s42_c2f(100) $s42_evenodd(42) $s42_calc(6, 7, *)
}
