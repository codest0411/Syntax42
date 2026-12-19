use Map, Sort;

proc answer() do return 6 * 7;

proc fib(n: int) {
  var seq: [0..<n] int;
  var a = 0, b = 1;
  for i in 0..<n {
    seq[i] = a;
    (a, b) = (b, a + b);
  }
  return seq;
}

proc isPrime(n: int): bool {
  if n < 2 then return false;
  var d = 2;
  while d * d <= n {
    if n % d == 0 then return false;
    d += 1;
  }
  return true;
}

proc reverseStr(s: string): string {
  var out = "";
  for i in 0..<s.size by -1 do out += s[i];
  return out;
}

proc isPalindrome(s: string): bool do return s == reverseStr(s);

proc factorial(n: int): int {
  var acc = 1;
  for i in 2..n do acc *= i;
  return acc;
}

proc binToDec(bits: string): int {
  var val = 0;
  for ch in bits do val = val * 2 + (if ch == "1" then 1 else 0);
  return val;
}

proc sortArray(in arr: [] int) {
  sort(arr);
  return arr;
}

proc gcd(in a: int, in b: int): int {
  while b != 0 do (a, b) = (b, a % b);
  return a;
}

proc guessCheck(target: int, g: int): string {
  if g < target then return "higher";
  if g > target then return "lower";
  return "correct";
}

proc minMax(arr: [] int) do return (min reduce arr, max reduce arr);

proc charFreq(s: string) {
  var freq: map(string, int);
  for ch in s do freq[ch] += 1;
  return freq;
}

proc cToF(c: real): real do return c * 9.0 / 5.0 + 32.0;
proc fToC(f: real): real do return (f - 32.0) * 5.0 / 9.0;
proc evenOrOdd(n: int): string do return if n % 2 == 0 then "even" else "odd";

proc calc(op: string, a: real, b: real): real {
  select op {
    when "+" do return a + b;
    when "-" do return a - b;
    when "*" do return a * b;
    when "/" do return if b != 0.0 then a / b else 0.0;
    otherwise return 0.0;
  }
}

proc main() {
  var nums = [9, 2, 7, 4, 1];
  writeln("ans=", answer(), " fib=", fib(8), " prime=", isPrime(29));
  writeln("pal=", isPalindrome("radar"), " fact=", factorial(6), " rev=", reverseStr("hello"));
  writeln("bin=", binToDec("101010"), " sort=", sortArray(nums), " gcd=", gcd(84, 30));
  writeln("guess=", guessCheck(42, 42), " minmax=", minMax(nums), " freq=", charFreq("syntax42"));
  writeln("f=", cToF(100.0), " c=", fToC(212.0), " parity=", evenOrOdd(42), " calc=", calc("*", 6.0, 7.0));
}
