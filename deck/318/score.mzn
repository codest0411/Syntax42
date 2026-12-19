% Syntax42 Constraint Model in MiniZinc
include "globals.mzn";

int: answer = 6 * 7;
array[1..5] of int: nums = [9, 3, 7, 1, 5];

function int: fib(int: n) =
  if n < 2 then n else fib(n - 1) + fib(n - 2) endif;

function bool: is_prime(int: n) =
  n > 1 /\ forall(d in 2..floor(sqrt(int2float(n))))(n mod d != 0);

function int: factorial(int: n) = product([i | i in 1..n]);
function int: gcd_val(int: a, int: b) = if b == 0 then abs(a) else gcd_val(b, a mod b) endif;
function string: guess_check(int: s, int: g) =
  if g < s then "higher" elseif g > s then "lower" else "correct" endif;
function float: c_to_f(float: c) = c * 9.0 / 5.0 + 32.0;
function float: f_to_c(float: f) = (f - 32.0) * 5.0 / 9.0;
function bool: is_even(int: n) = (n mod 2) == 0;

function float: calc(float: a, float: b, string: op) =
  if op == "+" then a + b elseif op == "-" then a - b
  elseif op == "*" then a * b else a / b endif;

var 1..10: x;
var 1..10: y;
constraint x * y == answer;
constraint x < y;
solve minimize x + y;

output [
  "42=", show(answer), " factor=(", show(x), ",", show(y), ")",
  " fib10=", show(fib(10)), " prime17=", show(is_prime(17)),
  " fact6=", show(factorial(6)), " sorted=", show(sort(nums)),
  " gcd=", show(gcd_val(84, 30)), " guess=", guess_check(42, 40),
  " minmax=(", show(min(nums)), ",", show(max(nums)), ")",
  " 25C=", show(c_to_f(25.0)), "F even=", show(is_even(42)),
  " calc=", show(calc(6.0, 7.0, "*")), "\n"
];
