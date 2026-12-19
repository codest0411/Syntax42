namespace Syntax42;

interface

type
  Program = public class
  public
    class method Fib(n: Integer): Integer;
    class method IsPrime(n: Integer): Boolean;
    class method ReverseStr(s: String): String;
    class method IsPalindrome(s: String): Boolean;
    class method Factorial(n: Integer): Int64;
    class method BinToDec(b: String): Integer;
    class method SortArr(arr: array of Integer): array of Integer;
    class method Gcd(a, b: Integer): Integer;
    class method GuessCheck(g, target: Integer): String;
    class method MinMax(arr: array of Integer): tuple of (Integer, Integer);
    class method CharFreq(s: String): String;
    class method CtoF(c: Double): Double;
    class method FtoC(f: Double): Double;
    class method EvenOrOdd(n: Integer): String;
    class method Calc(a, b: Double; op: Char): Double;
    class method Main(args: array of String): Int32;
  end;

implementation

class method Program.Fib(n: Integer): Integer;
begin
  var a := 0; var b := 1;
  for i: Integer := 1 to n do begin
    var t := a + b; a := b; b := t;
  end;
  exit a;
end;

class method Program.IsPrime(n: Integer): Boolean;
begin
  if n < 2 then exit false;
  var d := 2;
  while d * d <= n do begin
    if n mod d = 0 then exit false;
    inc(d);
  end;
  exit true;
end;

class method Program.ReverseStr(s: String): String;
begin
  var out := "";
  for i: Integer := s.Length - 1 downto 0 do out := out + s[i];
  exit out;
end;

class method Program.IsPalindrome(s: String): Boolean;
begin
  exit s = ReverseStr(s);
end;

class method Program.Factorial(n: Integer): Int64;
begin
  var r: Int64 := 1;
  for i: Integer := 2 to n do r := r * i;
  exit r;
end;

class method Program.BinToDec(b: String): Integer;
begin
  var v := 0;
  for each ch in b do v := v * 2 + (if ch = '1' then 1 else 0);
  exit v;
end;

class method Program.SortArr(arr: array of Integer): array of Integer;
begin
  var res := new Integer[arr.Length];
  for i: Integer := 0 to arr.Length - 1 do res[i] := arr[i];
  for i: Integer := 0 to res.Length - 2 do
    for j: Integer := i + 1 to res.Length - 1 do
      if res[j] < res[i] then begin
        var t := res[i]; res[i] := res[j]; res[j] := t;
      end;
  exit res;
end;

class method Program.Gcd(a, b: Integer): Integer;
begin
  while b <> 0 do begin var t := a mod b; a := b; b := t; end;
  exit a;
end;

class method Program.GuessCheck(g, target: Integer): String;
begin
  if g < target then exit "higher";
  if g > target then exit "lower";
  exit "correct";
end;

class method Program.MinMax(arr: array of Integer): tuple of (Integer, Integer);
begin
  var lo := arr[0]; var hi := arr[0];
  for each x in arr do begin
    if x < lo then lo := x;
    if x > hi then hi := x;
  end;
  exit (lo, hi);
end;

class method Program.CharFreq(s: String): String;
begin
  var counts := new Integer[256];
  for each ch in s do inc(counts[ord(ch)]);
  exit $"s={counts[ord('s')]} 4={counts[ord('4')]}";
end;

class method Program.CtoF(c: Double): Double; begin exit c * 9.0 / 5.0 + 32.0; end;
class method Program.FtoC(f: Double): Double; begin exit (f - 32.0) * 5.0 / 9.0; end;
class method Program.EvenOrOdd(n: Integer): String; begin exit if n mod 2 = 0 then "even" else "odd"; end;

class method Program.Calc(a, b: Double; op: Char): Double;
begin
  case op of
    '+': exit a + b;
    '-': exit a - b;
    '*': exit a * b;
    '/': exit if b <> 0 then a / b else 0.0;
  end;
  exit 0.0;
end;

class method Program.Main(args: array of String): Int32;
begin
  var nums := [9, 2, 7, 4, 1];
  var (lo, hi) := MinMax(nums);
  writeLn($"42={6 * 7} fib={Fib(10)} prime={IsPrime(29)} pal={IsPalindrome('level')}");
  writeLn($"fact={Factorial(6)} rev={ReverseStr('oxygene')} bin={BinToDec('101010')} gcd={Gcd(48, 18)}");
  writeLn($"guess={GuessCheck(42, 42)} min={lo} max={hi} freq=({CharFreq('syntax42')})");
  writeLn($"c2f={CtoF(100)} f2c={FtoC(212)} parity={EvenOrOdd(42)} calc={Calc(21, 2, '*')}");
  exit 0;
end;

end.
