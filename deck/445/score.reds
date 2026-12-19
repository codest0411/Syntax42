module Syntax42

public func Score() -> Int32 {
  return 6 * 7;
}

public func Fib(n: Int32) -> Int32 {
  let a: Int32 = 0;
  let b: Int32 = 1;
  let i: Int32 = 0;
  while i < n {
    let t: Int32 = a + b;
    a = b;
    b = t;
    i += 1;
  }
  return a;
}

public func IsPrime(n: Int32) -> Bool {
  if n < 2 { return false; }
  let d: Int32 = 2;
  while d * d <= n {
    if n % d == 0 { return false; }
    d += 1;
  }
  return true;
}

public func ReverseStr(s: String) -> String {
  let out = "";
  let i = StrLen(s) - 1;
  while i >= 0 {
    out += StrMid(s, i, 1);
    i -= 1;
  }
  return out;
}

public func IsPalindrome(s: String) -> Bool { return Equals(s, ReverseStr(s)); }

public func Factorial(n: Int32) -> Int64 {
  let r: Int64 = 1;
  let i: Int32 = 2;
  while i <= n { r *= Cast<Int64>(i); i += 1; }
  return r;
}

public func BinToDec(b: String) -> Int32 {
  let v: Int32 = 0;
  let i = 0;
  while i < StrLen(b) {
    v = v * 2 + (Equals(StrMid(b, i, 1), "1") ? 1 : 0);
    i += 1;
  }
  return v;
}

public func Gcd(a: Int32, b: Int32) -> Int32 {
  while b != 0 { let t = a % b; a = b; b = t; }
  return a;
}

public func GuessCheck(g: Int32, target: Int32) -> String {
  if g < target { return "higher"; }
  if g > target { return "lower"; }
  return "correct";
}

public func CtoF(c: Float) -> Float { return c * 9.0 / 5.0 + 32.0; }
public func EvenOrOdd(n: Int32) -> String { return n % 2 == 0 ? "even" : "odd"; }

public func Calc(a: Float, b: Float, op: String) -> Float {
  switch op {
    case "+": return a + b;
    case "-": return a - b;
    case "*": return a * b;
    case "/": return b != 0.0 ? a / b : 0.0;
    default: return 0.0;
  }
}

public func RunAll() -> Void {
  let nums: array<Int32> = [9, 2, 7, 4, 1];
  ArraySort(nums);
  let lo = nums[0];
  let hi = nums[ArraySize(nums) - 1];
  LogChannel(n"DEBUG", s"score=\(Score()) fib=\(Fib(10)) prime=\(IsPrime(29)) pal=\(IsPalindrome("radar"))");
  LogChannel(n"DEBUG", s"fact=\(Factorial(6)) rev=\(ReverseStr("redscript")) bin=\(BinToDec("101010")) gcd=\(Gcd(48, 18))");
  LogChannel(n"DEBUG", s"guess=\(GuessCheck(40, 42)) min=\(lo) max=\(hi) c2f=\(CtoF(100.0)) parity=\(EvenOrOdd(42)) calc=\(Calc(21.0, 2.0, "*"))");
}
