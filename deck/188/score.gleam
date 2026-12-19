import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/string

pub fn answer() -> Int { 6 * 7 }

pub fn fibonacci(n: Int) -> List(Int) {
  do_fib(n, 0, 1, []) |> list.reverse
}

fn do_fib(rem: Int, a: Int, b: Int, acc: List(Int)) -> List(Int) {
  case rem <= 0 {
    True -> acc
    False -> do_fib(rem - 1, b, a + b, [a, ..acc])
  }
}

pub fn is_prime(n: Int) -> Bool {
  case n < 2 {
    True -> False
    False -> check_div(n, 2)
  }
}

fn check_div(n: Int, d: Int) -> Bool {
  case d * d > n {
    True -> True
    False -> case n % d == 0 { True -> False False -> check_div(n, d + 1) }
  }
}

pub fn reverse_str(s: String) -> String { string.reverse(s) }
pub fn is_palindrome(s: String) -> Bool { s == string.reverse(s) }

pub fn factorial(n: Int) -> Int {
  list.range(1, n) |> list.fold(1, fn(acc, x) { acc * x })
}

pub fn bin_to_dec(bits: String) -> Int {
  string.to_graphemes(bits)
  |> list.fold(0, fn(acc, ch) { acc * 2 + case ch { "1" -> 1 _ -> 0 } })
}

pub fn sort_nums(xs: List(Int)) -> List(Int) { list.sort(xs, int.compare) }
pub fn gcd(a: Int, b: Int) -> Int { case b { 0 -> a _ -> gcd(b, a % b) } }

pub fn guess_check(secret: Int, guess: Int) -> String {
  case guess < secret, guess > secret {
    True, _ -> "higher"
    _, True -> "lower"
    _, _ -> "correct"
  }
}

pub fn min_max(xs: List(Int)) -> Result(#(Int, Int), Nil) {
  case xs {
    [] -> Error(Nil)
    [first, ..rest] -> Ok(list.fold(rest, #(first, first), fn(p, v) { #(int.min(p.0, v), int.max(p.1, v)) }))
  }
}

pub fn char_freq(s: String) -> Dict(String, Int) {
  string.to_graphemes(s)
  |> list.fold(dict.new(), fn(d, ch) { dict.upsert(d, ch, fn(v) { case v { Some(n) -> n + 1 None -> 1 } }) })
}

pub fn c_to_f(c: Float) -> Float { c *. 9.0 /. 5.0 +. 32.0 }
pub fn f_to_c(f: Float) -> Float { { f -. 32.0 } *. 5.0 /. 9.0 }
pub fn even_or_odd(n: Int) -> String { case n % 2 == 0 { True -> "even" False -> "odd" } }

pub fn calc(op: String, a: Float, b: Float) -> Option(Float) {
  case op {
    "+" -> Some(a +. b) "-" -> Some(a -. b) "*" -> Some(a *. b)
    "/" -> case b == 0.0 { True -> None False -> Some(a /. b) }
    _ -> None
  }
}

pub fn main() {
  io.println("Answer=" <> int.to_string(answer()) <> " GCD=" <> int.to_string(gcd(84, 30)))
}
