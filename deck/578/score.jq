def score: 6 * 7;

def fibonacci($n):
  reduce range(0; $n) as $i ([]; . + [if $i < 2 then $i else .[-1] + .[-2] end]);

def is_prime($n):
  if $n < 2 then false
  else [range(2; ($n | sqrt | floor) + 1) | select($n % . == 0)] | length == 0
  end;

def reverse_str($s): ($s | explode | reverse | implode);
def is_palindrome($s): ($s | ascii_downcase) == (reverse_str($s) | ascii_downcase);

def factorial($n):
  reduce range(2; $n + 1) as $i (1; . * $i);

def bin_to_dec($bits):
  reduce ($bits | explode[]) as $c (0; . * 2 + (if $c == 49 then 1 else 0 end));

def sort_nums($arr): ($arr | sort);

def gcd($a; $b):
  if $b == 0 then ($a | fabs) else gcd($b; $a % $b) end;

def guess_check($secret; $guess):
  if $guess < $secret then "higher"
  elif $guess > $secret then "lower"
  else "correct"
  end;

def min_max($arr): {min: ($arr | min), max: ($arr | max)};

def char_freq($s):
  reduce ($s | split("")[]) as $c ({}; .[$c] = (.[$c] // 0) + 1);

def c_to_f($c): $c * 9 / 5 + 32;
def f_to_c($f): ($f - 32) * 5 / 9;
def even_or_odd($n): if $n % 2 == 0 then "even" else "odd" end;

def calc($a; $b; $op):
  if $op == "+" then $a + $b
  elif $op == "-" then $a - $b
  elif $op == "*" then $a * $b
  elif $op == "/" and $b != 0 then $a / $b
  else null
  end;

{
  score: score,
  fib7: fibonacci(7),
  prime29: is_prime(29),
  palindrome: is_palindrome("radar"),
  factorial5: factorial(5),
  reversed: reverse_str("syntax"),
  bin2dec: bin_to_dec("101010"),
  sorted: sort_nums([9, 2, 7, 4]),
  gcd: gcd(42; 30),
  guess: guess_check(42; 30),
  minmax: min_max([9, 2, 7, 4]),
  freq: char_freq("syntax"),
  c2f: c_to_f(100),
  parity: even_or_odd(42),
  calc: calc(6; 7; "*")
}
