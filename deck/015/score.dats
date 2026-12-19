#include "share/atspre_staload.hats"

fn answer42 (): int = 6 * 7

fun fibonacci (n: int): int = let
  fun loop (i: int, a: int, b: int): int =
    if i <= 0 then a else loop (i - 1, b, a + b)
in
  loop (n, 0, 1)
end

fun is_prime (n: int): bool = let
  fun check (d: int): bool =
    if d * d > n then true
    else if n mod d = 0 then false
    else check (d + 1)
in
  if n < 2 then false else check (2)
end

fun factorial (n: int): int =
  if n <= 1 then 1 else n * factorial (n - 1)

fun gcd (a: int, b: int): int =
  if b = 0 then a else gcd (b, a mod b)

fn guess_check (guess: int, target: int): string =
  if guess < target then "higher"
  else if guess > target then "lower"
  else "correct"

fn c_to_f (c: double): double = (c * 9.0 / 5.0) + 32.0

fn even_or_odd (n: int): string =
  if n mod 2 = 0 then "even" else "odd"

fn calc (a: double, b: double, op: char): double =
  if op = '+' then a + b
  else if op = '-' then a - b
  else if op = '*' then a * b
  else if op = '/' && b != 0.0 then a / b
  else 0.0

fn bin_to_dec {n:nat} (bits: string n): int = let
  val len = g1uint2int_size_int (string_length (bits))
  fun loop (i: int, acc: int): int =
    if i >= len then acc
    else let
      val ch = string_get_at (bits, i2sz i)
      val bit = (if ch = '1' then 1 else 0): int
    in loop (i + 1, acc * 2 + bit) end
in
  loop (0, 0)
end

fn is_palindrome {n:nat} (s: string n): bool = let
  val len = g1uint2int_size_int (string_length (s))
  fun loop (l: int, r: int): bool =
    if l >= r then true
    else if string_get_at (s, i2sz l) != string_get_at (s, i2sz r) then false
    else loop (l + 1, r - 1)
in
  loop (0, len - 1)
end

fn char_count {n:nat} (s: string n, target: char): int = let
  val len = g1uint2int_size_int (string_length (s))
  fun loop (i: int, acc: int): int =
    if i >= len then acc
    else let
      val hit = (if string_get_at (s, i2sz i) = target then 1 else 0): int
    in loop (i + 1, acc + hit) end
in
  loop (0, 0)
end

implement main0 () = {
  val () = println! ("42=", answer42 ())
  val () = println! ("fib(8)=", fibonacci (8))
  val () = println! ("prime(17)=", is_prime (17))
  val () = println! ("pal(racecar)=", is_palindrome ("racecar"))
  val () = println! ("fact(6)=", factorial (6))
  val () = println! ("bin(101010)=", bin_to_dec ("101010"))
  val () = println! ("gcd(42,30)=", gcd (42, 30))
  val () = println! ("guess(30,42)=", guess_check (30, 42))
  val () = println! ("25C=", c_to_f (25.0), " ", even_or_odd (42))
  val () = println! ("count('a')=", char_count ("banana", 'a'))
  val () = println! ("calc=", calc (6.0, 7.0, '*'))
}
