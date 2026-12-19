package Syntax42 api;

import Core library "io";

fn Answer() -> i32 { return 6 * 7; }

fn Fib(n: i32) -> i32 {
  var a: i32 = 0;
  var b: i32 = 1;
  var i: i32 = 0;
  while (i < n) {
    let next: i32 = a + b;
    a = b;
    b = next;
    i += 1;
  }
  return a;
}

fn IsPrime(n: i32) -> bool {
  if (n < 2) { return false; }
  var d: i32 = 2;
  while (d * d <= n) {
    if (n % d == 0) { return false; }
    d += 1;
  }
  return true;
}

fn IsPalindrome(s: str) -> bool {
  var i: i64 = 0;
  var j: i64 = (s.Size() as i64) - 1;
  while (i < j) {
    if (s[i] != s[j]) { return false; }
    i += 1;
    j -= 1;
  }
  return true;
}

fn Factorial(n: i32) -> i64 {
  var acc: i64 = 1;
  var i: i32 = 2;
  while (i <= n) { acc *= (i as i64); i += 1; }
  return acc;
}

fn ReverseStr(s: str) -> String {
  var out: String = "";
  var i: i64 = (s.Size() as i64) - 1;
  while (i >= 0) { out.Append(s[i]); i -= 1; }
  return out;
}

fn BinToDec(bits: str) -> i32 {
  var val: i32 = 0;
  for (c: u8 in bits) { val = val * 2 + (if c == ('1' as u8) then 1 else 0); }
  return val;
}

fn SortArray(a: [i32; 5]*) {
  var i: i32 = 1;
  while (i < 5) {
    let key: i32 = (*a)[i];
    var j: i32 = i - 1;
    while (j >= 0 and (*a)[j] > key) {
      (*a)[j + 1] = (*a)[j];
      j -= 1;
    }
    (*a)[j + 1] = key;
    i += 1;
  }
}

fn Gcd(x: i32, y: i32) -> i32 {
  var a: i32 = x;
  var b: i32 = y;
  while (b != 0) { let t: i32 = a % b; a = b; b = t; }
  return a;
}

fn GuessCheck(target: i32, g: i32) -> str {
  if (g < target) { return "higher"; }
  if (g > target) { return "lower"; }
  return "correct";
}

fn MinMax(a: [i32; 5]) -> (i32, i32) {
  var mn: i32 = a[0];
  var mx: i32 = a[0];
  for (v: i32 in a) {
    if (v < mn) { mn = v; }
    if (v > mx) { mx = v; }
  }
  return (mn, mx);
}

fn CharFreq(s: str, target: u8) -> i32 {
  var count: i32 = 0;
  for (c: u8 in s) { if (c == target) { count += 1; } }
  return count;
}

fn CToF(c: f64) -> f64 { return c * 9.0 / 5.0 + 32.0; }
fn FToC(f: f64) -> f64 { return (f - 32.0) * 5.0 / 9.0; }
fn EvenOrOdd(n: i32) -> str { return if n % 2 == 0 then "even" else "odd"; }

fn Calc(op: u8, a: f64, b: f64) -> f64 {
  if (op == ('+' as u8)) { return a + b; }
  if (op == ('-' as u8)) { return a - b; }
  if (op == ('*' as u8)) { return a * b; }
  if (op == ('/' as u8) and b != 0.0) { return a / b; }
  return 0.0;
}

fn Run() -> i32 {
  var nums: [i32; 5] = (9, 2, 7, 4, 1);
  let (mn, mx) = MinMax(nums);
  SortArray(&nums);
  Core.Print(Answer());
  Core.Print(Fib(10));
  return mn + mx - nums[0];
}
