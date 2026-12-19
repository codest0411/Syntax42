[Setup]
AppName=Syntax42
AppVersion=1.0
DefaultDirName={autopf}\Syntax42
DefaultGroupName=Syntax42
OutputBaseFilename=Syntax42Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
Uninstallable=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
ScoreTitle=Syntax42 Challenge Suite

[Code]
function Multiply(A, B: Integer): Integer;
begin
  Result := A * B;
end;

function Fibonacci(N: Integer): TArrayOfInteger;
var
  I, A, B, NextVal: Integer;
begin
  SetArrayLength(Result, N);
  A := 0;
  B := 1;
  for I := 0 to N - 1 do
  begin
    Result[I] := A;
    NextVal := A + B;
    A := B;
    B := NextVal;
  end;
end;

function IsPrime(N: Integer): Boolean;
var
  D: Integer;
begin
  if N < 2 then begin Result := False; Exit; end;
  D := 2;
  while D * D <= N do
  begin
    if (N mod D) = 0 then begin Result := False; Exit; end;
    D := D + 1;
  end;
  Result := True;
end;

function ReverseStr(const S: String): String;
var
  I: Integer;
begin
  Result := '';
  for I := Length(S) downto 1 do
    Result := Result + Copy(S, I, 1);
end;

function IsPalindrome(const S: String): Boolean;
begin
  Result := Lowercase(S) = Lowercase(ReverseStr(S));
end;

function Factorial(N: Integer): Int64;
var
  I: Integer;
begin
  Result := 1;
  for I := 2 to N do Result := Result * I;
end;

function BinToDec(const Bits: String): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 1 to Length(Bits) do
    Result := Result * 2 + StrToIntDef(Copy(Bits, I, 1), 0);
end;

procedure SortArray(var Arr: TArrayOfInteger);
var
  I, J, Key: Integer;
begin
  for I := 1 to GetArrayLength(Arr) - 1 do
  begin
    Key := Arr[I];
    J := I - 1;
    while (J >= 0) and (Arr[J] > Key) do
    begin
      Arr[J + 1] := Arr[J];
      J := J - 1;
    end;
    Arr[J + 1] := Key;
  end;
end;

function Gcd(A, B: Integer): Integer;
var
  T: Integer;
begin
  while B <> 0 do
  begin
    T := A mod B;
    A := B;
    B := T;
  end;
  Result := A;
end;

function GuessCheck(Target, Guess: Integer): String;
begin
  if Guess < Target then Result := 'higher'
  else if Guess > Target then Result := 'lower'
  else Result := 'correct';
end;

procedure MinMax(const Arr: TArrayOfInteger; var MinV, MaxV: Integer);
var
  I: Integer;
begin
  MinV := Arr[0];
  MaxV := Arr[0];
  for I := 1 to GetArrayLength(Arr) - 1 do
  begin
    if Arr[I] < MinV then MinV := Arr[I];
    if Arr[I] > MaxV then MaxV := Arr[I];
  end;
end;

function CharFreq(const S: String; Target: Char): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 1 to Length(S) do
    if S[I] = Target then Result := Result + 1;
end;

function CToF(C: Extended): Extended;
begin
  Result := C * 9.0 / 5.0 + 32.0;
end;

function FToC(F: Extended): Extended;
begin
  Result := (F - 32.0) * 5.0 / 9.0;
end;

function EvenOrOdd(N: Integer): String;
begin
  if (N mod 2) = 0 then Result := 'even' else Result := 'odd';
end;

function Calc(A: Extended; Op: Char; B: Extended): Extended;
begin
  case Op of
    '+': Result := A + B;
    '-': Result := A - B;
    '*': Result := A * B;
    '/': if B <> 0.0 then Result := A / B else Result := 0.0;
  else
    Result := 0.0;
  end;
end;

function InitializeSetup(): Boolean;
var
  Sample: TArrayOfInteger;
  MinV, MaxV: Integer;
begin
  SetArrayLength(Sample, 4);
  Sample[0] := 9; Sample[1] := 2; Sample[2] := 7; Sample[3] := 4;
  SortArray(Sample);
  MinMax(Sample, MinV, MaxV);
  Log('Syntax42 score=' + IntToStr(Multiply(6, 7)) + ' gcd=' + IntToStr(Gcd(42, 18)) + ' min=' + IntToStr(MinV));
  Result := True;
end;
