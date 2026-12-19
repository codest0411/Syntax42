fn answer() -> Int { 6 * 7 }

fn fib(n : Int) -> Int {
  let mut a = 0
  let mut b = 1
  for _ in 0..<n {
    let t = a + b
    a = b
    b = t
  }
  a
}

fn is_prime(n : Int) -> Bool {
  if n < 2 { return false }
  let mut d = 2
  while d * d <= n {
    if n % d == 0 { return false }
    d += 1
  }
  true
}

fn reverse_str(s : String) -> String {
  let chars = s.to_array()
  chars.rev_inplace()
  String::from_array(chars)
}

fn is_palindrome(s : String) -> Bool { s == reverse_str(s) }

fn factorial(n : Int) -> Int {
  let mut r = 1
  for i in 2..<=n { r *= i }
  r
}

fn bin_to_dec(bits : String) -> Int {
  let mut acc = 0
  for ch in bits { acc = acc * 2 + (if ch == '1' { 1 } else { 0 }) }
  acc
}

fn sort_array(xs : Array[Int]) -> Array[Int] {
  let copy = xs.copy()
  copy.sort()
  copy
}

fn gcd(a0 : Int, b0 : Int) -> Int {
  let mut a = a0.abs()
  let mut b = b0.abs()
  while b != 0 { let t = a % b; a = b; b = t }
  a
}

fn guess_check(secret : Int, guess : Int) -> String {
  if guess < secret { "higher" } else if guess > secret { "lower" } else { "correct" }
}

fn min_max(xs : Array[Int]) -> (Int, Int) {
  let mut mn = xs[0]
  let mut mx = xs[0]
  for v in xs {
    if v < mn { mn = v }
    if v > mx { mx = v }
  }
  (mn, mx)
}

fn char_freq(s : String) -> Map[Char, Int] {
  let m : Map[Char, Int] = {}
  for ch in s { m[ch] = m.get_or_default(ch, 0) + 1 }
  m
}

fn c_to_f(c : Double) -> Double { c * 9.0 / 5.0 + 32.0 }
fn f_to_c(f : Double) -> Double { (f - 32.0) * 5.0 / 9.0 }
fn is_even(n : Int) -> Bool { n % 2 == 0 }

fn calc(a : Double, b : Double, op : String) -> Double {
  match op {
    "+" => a + b
    "-" => a - b
    "*" => a * b
    "/" => if b != 0.0 { a / b } else { 0.0 }
    _ => 0.0
  }
}

fn main {
  let nums = [9, 3, 7, 1, 5]
  let sorted = sort_array(nums)
  let (mn, mx) = min_max(nums)
  let cf = char_freq("moonbit")
  println("\{answer()} \{fib(10)} \{is_prime(17)} \{is_palindrome(\"radar\")} \{factorial(6)}")
  println("\{reverse_str(\"MoonBit\")} \{bin_to_dec(\"101010\")} \{sorted} \{gcd(84, 30)}")
  println("\{guess_check(42, 40)} \{mn}/\{mx} \{cf['o']} \{c_to_f(25.0)} \{f_to_c(77.0)} \{is_even(42)} \{calc(6.0, 7.0, \"*\")}")
}
