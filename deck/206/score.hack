<?hh

function answer(): int { return 6 * 7; }

function fibonacci(int $n): vec<int> {
  $seq = vec[];
  $a = 0; $b = 1;
  for ($i = 0; $i < $n; $i++) {
    $seq[] = $a;
    $nxt = $a + $b; $a = $b; $b = $nxt;
  }
  return $seq;
}

function is_prime(int $n): bool {
  if ($n < 2) return false;
  for ($d = 2; $d * $d <= $n; $d++) {
    if ($n % $d === 0) return false;
  }
  return true;
}

function reverse_str(string $s): string {
  $out = '';
  for ($i = strlen($s) - 1; $i >= 0; $i--) $out .= $s[$i];
  return $out;
}

function is_palindrome(string $s): bool { return $s === reverse_str($s); }

function factorial(int $n): int {
  $acc = 1;
  for ($i = 2; $i <= $n; $i++) $acc *= $i;
  return $acc;
}

function bin_to_dec(string $bits): int {
  $acc = 0;
  for ($i = 0; $i < strlen($bits); $i++) {
    $acc = $acc * 2 + ($bits[$i] === '1' ? 1 : 0);
  }
  return $acc;
}

function sort_nums(vec<int> $xs): vec<int> {
  $arr = $xs;
  for ($i = 0; $i < count($arr) - 1; $i++) {
    for ($j = $i + 1; $j < count($arr); $j++) {
      if ($arr[$j] < $arr[$i]) { $t = $arr[$i]; $arr[$i] = $arr[$j]; $arr[$j] = $t; }
    }
  }
  return $arr;
}

function gcd(int $a, int $b): int {
  while ($b !== 0) { $t = $a % $b; $a = $b; $b = $t; }
  return $a;
}

function guess_check(int $secret, int $guess): string {
  if ($guess < $secret) return 'higher';
  if ($guess > $secret) return 'lower';
  return 'correct';
}

function min_max(vec<int> $xs): (int, int) {
  $lo = $xs[0]; $hi = $xs[0];
  foreach ($xs as $v) { if ($v < $lo) $lo = $v; if ($v > $hi) $hi = $v; }
  return tuple($lo, $hi);
}

function char_freq(string $s): dict<string, int> {
  $counts = dict[];
  for ($i = 0; $i < strlen($s); $i++) {
    $ch = $s[$i];
    $counts[$ch] = ($counts[$ch] ?? 0) + 1;
  }
  return $counts;
}

function c_to_f(float $c): float { return $c * 9.0 / 5.0 + 32.0; }
function f_to_c(float $f): float { return ($f - 32.0) * 5.0 / 9.0; }
function even_or_odd(int $n): string { return $n % 2 === 0 ? 'even' : 'odd'; }

function calc(string $op, float $a, float $b): ?float {
  switch ($op) {
    case '+': return $a + $b;
    case '-': return $a - $b;
    case '*': return $a * $b;
    case '/': return $b !== 0.0 ? $a / $b : null;
    default: return null;
  }
}

<<__EntryPoint>>
function main(): void {
  $sorted = sort_nums(vec[42, 7, 19, 3, 25]);
  list($lo, $hi) = min_max($sorted);
  echo "Answer=" . answer() . " MinMax=$lo/$hi GCD=" . gcd(84, 30) . "\n";
}
