function syntax42::fib(Integer $n) >> Integer {
  Integer[0, $n].reduce([0, 1]) |$acc, $_| { [$acc[1], $acc[0] + $acc[1]] }[0]
}

function syntax42::is_prime(Integer $n) >> Boolean {
  $n >= 2 and Integer[2, $n - 1].all |$d| { $d * $d > $n or ($n % $d) != 0 }
}

function syntax42::gcd(Integer $a, Integer $b) >> Integer {
  $b == 0 ? { true => $a, false => syntax42::gcd($b, $a % $b) }
}

function syntax42::guess_check(Integer $g, Integer $target) >> String {
  if $g < $target { 'higher' }
  elsif $g > $target { 'lower' }
  else { 'correct' }
}

function syntax42::calc(Numeric $a, Numeric $b, String $op) >> Numeric {
  case $op {
    '+': { $a + $b }
    '-': { $a - $b }
    '*': { $a * $b }
    '/': { $a / $b }
  }
}

class syntax42 (
  Integer $guess = 40,
  Float   $temp_c = 100.0,
) {
  $score = 6 * 7
  $nums = [9, 2, 7, 4, 1]
  $sorted = $nums.sort
  $fact6 = Integer[1, 6].reduce(1) |$acc, $x| { $acc * $x }
  $parity = ($score % 2 == 0) ? { true => 'even', false => 'odd' }
  $temp_f = $temp_c * 9.0 / 5.0 + 32.0
  $freq = 'syntax42'.split('').reduce({}) |$m, $ch| {
    $m + { $ch => pick($m[$ch], 0) + 1 }
  }

  notify { 'syntax42-summary':
    message => "score=${score} fib=${syntax42::fib(10)} prime=${syntax42::is_prime(29)} fact=${fact6} gcd=${syntax42::gcd(48, 18)} guess=${syntax42::guess_check($guess, $score)} min=${$sorted[0]} max=${$sorted[-1]} c2f=${temp_f} parity=${parity} calc=${syntax42::calc(21, 2, '*')}",
  }
}

include syntax42
