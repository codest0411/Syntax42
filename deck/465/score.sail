default Order dec

$include <prelude.sail>

val score : unit -> int
function score() = 6 * 7

val fib : nat -> int
function fib(n) = {
  var a : int = 0;
  var b : int = 1;
  foreach (i from 0 to (n - 1)) {
    let next = a + b;
    a = b;
    b = next;
  };
  a
}

val is_prime : int -> bool
function is_prime(n) = {
  if n < 2 then return false;
  var d : int = 2;
  while d * d <= n do {
    if n % d == 0 then return false;
    d = d + 1;
  };
  true
}

val factorial : nat -> int
function factorial(n) = {
  var acc : int = 1;
  foreach (i from 2 to n) {
    acc = acc * i;
  };
  acc
}

val bin8_to_dec : bits(8) -> nat
function bin8_to_dec(bv) = unsigned(bv)

val gcd : (int, int) -> int
function gcd(a, b) = {
  var x : int = a;
  var y : int = b;
  while y != 0 do {
    let t = x % y;
    x = y;
    y = t;
  };
  x
}

enum GuessHint = { Higher, Lower, Correct }

val guess_check : (int, int) -> GuessHint
function guess_check(guess, secret) =
  if guess < secret then Higher
  else if guess > secret then Lower
  else Correct

val c_to_f : int -> int
function c_to_f(c) = (c * 9) / 5 + 32

val is_even : int -> bool
function is_even(n) = (n % 2) == 0

val calc : (int, string, int) -> option(int)
function calc(a, op, b) =
  match op {
    "+" => Some(a + b),
    "-" => Some(a - b),
    "*" => Some(a * b),
    "/" => if b == 0 then None() else Some(a / b),
    _   => None()
  }
