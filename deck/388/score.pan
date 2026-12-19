unique template syntax42;

function fib = {
  n = ARGV[0]; a = 0; b = 1; i = 0;
  while (i < n) { t = a + b; a = b; b = t; i = i + 1; };
  a;
};

function is_prime = {
  n = ARGV[0];
  if (n < 2) { return(false); };
  d = 2;
  while (d * d <= n) { if (n % d == 0) { return(false); }; d = d + 1; };
  true;
};

function reverse_str = {
  s = ARGV[0]; out = ''; i = length(s) - 1;
  while (i >= 0) { out = out + substr(s, i, 1); i = i - 1; };
  out;
};

function factorial = {
  n = ARGV[0]; r = 1; i = 2;
  while (i <= n) { r = r * i; i = i + 1; };
  r;
};

function bin_to_dec = {
  b = ARGV[0]; v = 0; i = 0;
  while (i < length(b)) { v = v * 2 + (if (substr(b, i, 1) == '1') 1 else 0); i = i + 1; };
  v;
};

function gcd = {
  a = ARGV[0]; b = ARGV[1];
  while (b != 0) { t = a % b; a = b; b = t; };
  a;
};

function guess_check = {
  if (ARGV[0] < ARGV[1]) 'higher' else if (ARGV[0] > ARGV[1]) 'lower' else 'correct';
};

function calc = {
  a = ARGV[0]; b = ARGV[1]; op = ARGV[2];
  if (op == '+') a + b else if (op == '-') a - b else if (op == '*') a * b else a / b;
};

variable nums = list(9, 2, 7, 4, 1);
'/game/score' = 6 * 7;
'/game/fib10' = fib(10);
'/game/prime29' = is_prime(29);
'/game/palindrome' = ('level' == reverse_str('level'));
'/game/fact6' = factorial(6);
'/game/bin42' = bin_to_dec('101010');
'/game/gcd' = gcd(48, 18);
'/game/guess' = guess_check(40, 42);
'/game/c2f' = 100 * 9.0 / 5.0 + 32.0;
'/game/parity' = if (42 % 2 == 0) 'even' else 'odd';
'/game/calc' = calc(21, 2, '*');
