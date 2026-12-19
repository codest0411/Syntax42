function Answer(): int ensures Answer() == 42 { 6 * 7 }

method Fib(n: nat) returns (seqOut: seq<int>)
  ensures |seqOut| == n
{
  seqOut := [];
  var a, b, i := 0, 1, 0;
  while i < n invariant 0 <= i <= n && |seqOut| == i {
    seqOut := seqOut + [a];
    a, b := b, a + b;
    i := i + 1;
  }
}

method IsPrime(n: int) returns (ok: bool) {
  if n < 2 { return false; }
  var d := 2;
  while d * d <= n invariant 2 <= d {
    if n % d == 0 { return false; }
    d := d + 1;
  }
  return true;
}

method ReverseStr(s: string) returns (r: string) ensures |r| == |s| {
  r := "";
  var i := |s|;
  while i > 0 invariant 0 <= i <= |s| && |r| == |s| - i {
    i := i - 1;
    r := r + [s[i]];
  }
}

method IsPalindrome(s: string) returns (ok: bool) {
  var r := ReverseStr(s);
  return s == r;
}

function Factorial(n: nat): nat { if n == 0 then 1 else n * Factorial(n - 1) }

method BinToDec(bits: string) returns (val: int) {
  val := 0;
  for i := 0 to |bits| { val := val * 2 + (if bits[i] == '1' then 1 else 0); }
}

method SortArr(a: array<int>) modifies a {
  var i := 1;
  while i < a.Length {
    var key, j := a[i], i - 1;
    while j >= 0 && a[j] > key { a[j + 1] := a[j]; j := j - 1; }
    a[j + 1] := key;
    i := i + 1;
  }
}

method Gcd(a0: nat, b0: nat) returns (g: nat) {
  var a, b := a0, b0;
  while b != 0 decreases b { a, b := b, a % b; }
  return a;
}

function GuessCheck(target: int, g: int): string {
  if g < target then "higher" else if g > target then "lower" else "correct"
}

method MinMax(a: seq<int>) returns (mn: int, mx: int) requires |a| > 0 {
  mn, mx := a[0], a[0];
  for i := 1 to |a| {
    if a[i] < mn { mn := a[i]; }
    if a[i] > mx { mx := a[i]; }
  }
}

method CharFreq(s: string) returns (freq: map<char, int>) {
  freq := map[];
  for i := 0 to |s| {
    var c := s[i];
    freq := freq[c := if c in freq then freq[c] + 1 else 1];
  }
}

function CToF(c: real): real { c * 9.0 / 5.0 + 32.0 }
function FToC(f: real): real { (f - 32.0) * 5.0 / 9.0 }
function EvenOrOdd(n: int): string { if n % 2 == 0 then "even" else "odd" }

function Calc(op: char, a: int, b: int): int {
  if op == '+' then a + b else if op == '-' then a - b
  else if op == '*' then a * b else if op == '/' && b != 0 then a / b else 0
}

method Main() {
  var f := Fib(8);
  var p := IsPrime(29);
  var pal := IsPalindrome("radar");
  var rev := ReverseStr("hello");
  var dec := BinToDec("101010");
  var g := Gcd(84, 30);
  var mn, mx := MinMax([9, 2, 7, 4, 1]);
  print Answer(), " ", f, " ", p, " ", pal, " ", Factorial(6), " ", rev, " ", dec, " ", g, " ", mn, "..", mx, "\n";
}
