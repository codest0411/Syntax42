use aiken/collection/list
use aiken/primitive/bytearray

pub fn answer42() -> Int {
  6 * 7
}

pub fn fibonacci(n: Int) -> Int {
  fib_loop(n, 0, 1)
}

fn fib_loop(n: Int, a: Int, b: Int) -> Int {
  if n <= 0 { a } else { fib_loop(n - 1, b, a + b) }
}

pub fn is_prime(n: Int) -> Bool {
  if n < 2 { False } else { check_div(n, 2) }
}

fn check_div(n: Int, d: Int) -> Bool {
  if d * d > n { True }
  else if n % d == 0 { False }
  else { check_div(n, d + 1) }
}

pub fn factorial(n: Int) -> Int {
  if n <= 1 { 1 } else { n * factorial(n - 1) }
}

pub fn gcd(a: Int, b: Int) -> Int {
  if b == 0 { a } else { gcd(b, a % b) }
}

pub fn guess_check(guess: Int, target: Int) -> ByteArray {
  if guess < target { "higher" }
  else if guess > target { "lower" }
  else { "correct" }
}

pub fn min_max(items: List<Int>) -> (Int, Int) {
  expect [head, ..tail] = items
  list.foldl(tail, (head, head), fn(x, acc) {
    let (lo, hi) = acc
    let new_lo = if x < lo { x } else { lo }
    let new_hi = if x > hi { x } else { hi }
    (new_lo, new_hi)
  })
}

pub fn bin_to_dec(bits: List<Int>) -> Int {
  list.foldl(bits, 0, fn(b, acc) { acc * 2 + b })
}

pub fn is_palindrome(bytes: ByteArray) -> Bool {
  check_pal(bytes, 0, bytearray.length(bytes) - 1)
}

fn check_pal(bytes: ByteArray, l: Int, r: Int) -> Bool {
  if l >= r { True }
  else if bytearray.at(bytes, l) != bytearray.at(bytes, r) { False }
  else { check_pal(bytes, l + 1, r - 1) }
}

pub fn even_or_odd(n: Int) -> ByteArray {
  if n % 2 == 0 { "even" } else { "odd" }
}

pub fn c_to_f_tenths(c_tenths: Int) -> Int {
  (c_tenths * 9) / 5 + 320
}

pub fn calc(a: Int, b: Int, op: ByteArray) -> Int {
  if op == "+" { a + b }
  else if op == "-" { a - b }
  else if op == "*" { a * b }
  else if op == "/" && b != 0 { a / b }
  else { 0 }
}

validator syntax42 {
  spend(datum: Option<Int>, redeemer: Int, _own_ref: Data, _tx: Data) {
    expect Some(target) = datum
    redeemer == answer42() && target == answer42()
  }
}

test syntax42_checks() {
  answer42() == 42 &&
  fibonacci(8) == 21 &&
  is_prime(17) &&
  factorial(6) == 720 &&
  gcd(42, 30) == 6 &&
  is_palindrome("racecar") &&
  bin_to_dec([1, 0, 1, 0, 1, 0]) == 42
}
