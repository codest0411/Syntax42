program Syntax42;

{$mode objfpc}{$H+}

uses SysUtils;

type
  TIntArr = array of Integer;

function Fib(n: Integer): Integer;
var a, b, i, t: Integer;
begin
  a := 0; b := 1;
  for i := 1 to n do begin t := a + b; a := b; b := t; end;
  Result := a;
end;

function IsPrime(n: Integer): Boolean;
var d: Integer;
begin
  if n < 2 then Exit(False);
  d := 2;
  while d * d <= n do begin
    if n mod d = 0 then Exit(False);
    Inc(d);
  end;
  Result := True;
end;

function ReverseStr(const s: string): string;
var i: Integer;
begin
  Result := '';
  for i := Length(s) downto 1 do Result := Result + s[i];
end;

function IsPalindrome(const s: string): Boolean;
begin
  Result := s = ReverseStr(s);
end;

function Factorial(n: Integer): Int64;
var i: Integer;
begin
  Result := 1;
  for i := 2 to n do Result := Result * i;
end;

function BinToDec(const b: string): Integer;
var i: Integer;
begin
  Result := 0;
  for i := 1 to Length(b) do
    Result := Result * 2 + Ord(b[i] = '1');
end;

procedure SortArr(var a: TIntArr);
var i, j, t: Integer;
begin
  for i := 0 to High(a) - 1 do
    for j := i + 1 to High(a) do
      if a[j] < a[i] then begin t := a[i]; a[i] := a[j]; a[j] := t; end;
end;

function Gcd(a, b: Integer): Integer;
var t: Integer;
begin
  while b <> 0 do begin t := a mod b; a := b; b := t; end;
  Result := a;
end;

function GuessCheck(g, target: Integer): string;
begin
  if g < target then Exit('higher');
  if g > target then Exit('lower');
  Result := 'correct';
end;

procedure MinMax(const a: TIntArr; out lo, hi: Integer);
var i: Integer;
begin
  lo := a[0]; hi := a[0];
  for i := 1 to High(a) do begin
    if a[i] < lo then lo := a[i];
    if a[i] > hi then hi := a[i];
  end;
end;

function CharFreq4(const s: string): Integer;
var counts: array[0..255] of Integer; i: Integer;
begin
  FillChar(counts, SizeOf(counts), 0);
  for i := 1 to Length(s) do Inc(counts[Ord(s[i])]);
  Result := counts[Ord('4')];
end;

function CtoF(c: Double): Double; begin Result := c * 9.0 / 5.0 + 32.0; end;
function FtoC(f: Double): Double; begin Result := (f - 32.0) * 5.0 / 9.0; end;
function EvenOrOdd(n: Integer): string; begin if n mod 2 = 0 then Result := 'even' else Result := 'odd'; end;

function Calc(a, b: Double; op: Char): Double;
begin
  case op of
    '+': Result := a + b;
    '-': Result := a - b;
    '*': Result := a * b;
    '/': if b <> 0 then Result := a / b else Result := 0;
  else Result := 0;
  end;
end;

var
  nums: TIntArr;
  lo, hi: Integer;
begin
  nums := TIntArr.Create(9, 2, 7, 4, 1);
  MinMax(nums, lo, hi);
  SortArr(nums);
  WriteLn('score=', 6 * 7, ' fib=', Fib(10), ' prime=', IsPrime(29));
  WriteLn('pal=', IsPalindrome('radar'), ' fact=', Factorial(6), ' rev=', ReverseStr('pascal'));
  WriteLn('bin=', BinToDec('101010'), ' sorted0=', nums[0], ' gcd=', Gcd(48, 18));
  WriteLn('guess=', GuessCheck(40, 42), ' min=', lo, ' max=', hi, ' freq_4=', CharFreq4('syntax42'));
  WriteLn('c2f=', CtoF(100):0:1, ' f2c=', FtoC(212):0:1, ' parity=', EvenOrOdd(42), ' calc=', Calc(21, 2, '*'):0:1);
end.
