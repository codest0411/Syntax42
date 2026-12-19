codeunit 50100 "Syntax42 Engine"
{
    trigger OnRun()
    var
        Items: List of [Integer];
        MinVal: Integer;
        MaxVal: Integer;
    begin
        Items.Add(42);
        Items.Add(7);
        Items.Add(19);
        MinMax(Items, MinVal, MaxVal);
        Message('42=%1 Fib(8)=%2 Prime(17)=%3 Min=%4 Max=%5',
            Answer42(), Fibonacci(8), IsPrime(17), MinVal, MaxVal);
    end;

    procedure Answer42(): Integer
    begin
        exit(6 * 7);
    end;

    procedure Fibonacci(Count: Integer): Integer
    var
        A: Integer;
        B: Integer;
        NextVal: Integer;
        I: Integer;
    begin
        A := 0;
        B := 1;
        for I := 1 to Count do begin
            NextVal := A + B;
            A := B;
            B := NextVal;
        end;
        exit(A);
    end;

    procedure IsPrime(N: Integer): Boolean
    var
        D: Integer;
    begin
        if N < 2 then
            exit(false);
        D := 2;
        while D * D <= N do begin
            if (N mod D) = 0 then
                exit(false);
            D += 1;
        end;
        exit(true);
    end;

    procedure ReverseText(InputText: Text): Text
    var
        I: Integer;
        ResultText: Text;
    begin
        ResultText := '';
        for I := StrLen(InputText) downto 1 do
            ResultText += CopyStr(InputText, I, 1);
        exit(ResultText);
    end;

    procedure IsPalindrome(InputText: Text): Boolean
    var
        Norm: Text;
    begin
        Norm := LowerCase(InputText);
        exit(Norm = ReverseText(Norm));
    end;

    procedure Factorial(N: Integer): BigInteger
    var
        I: Integer;
        Acc: BigInteger;
    begin
        Acc := 1;
        for I := 2 to N do
            Acc *= I;
        exit(Acc);
    end;

    procedure BinaryToDecimal(Bits: Text): Integer
    var
        I: Integer;
        Val: Integer;
    begin
        Val := 0;
        for I := 1 to StrLen(Bits) do begin
            Val *= 2;
            if CopyStr(Bits, I, 1) = '1' then
                Val += 1;
        end;
        exit(Val);
    end;

    procedure SortList(var Items: List of [Integer])
    var
        I: Integer;
        J: Integer;
        Tmp: Integer;
    begin
        for I := 1 to Items.Count() do
            for J := 1 to Items.Count() - I do
                if Items.Get(J) > Items.Get(J + 1) then begin
                    Tmp := Items.Get(J);
                    Items.Set(J, Items.Get(J + 1));
                    Items.Set(J + 1, Tmp);
                end;
    end;

    procedure Gcd(A: Integer; B: Integer): Integer
    var
        T: Integer;
    begin
        while B <> 0 do begin
            T := A mod B;
            A := B;
            B := T;
        end;
        exit(A);
    end;

    procedure GuessCheck(Guess: Integer; Target: Integer): Text
    begin
        if Guess < Target then exit('higher');
        if Guess > Target then exit('lower');
        exit('correct');
    end;

    procedure MinMax(Items: List of [Integer]; var MinVal: Integer; var MaxVal: Integer)
    var
        Item: Integer;
    begin
        MinVal := Items.Get(1);
        MaxVal := Items.Get(1);
        foreach Item in Items do begin
            if Item < MinVal then MinVal := Item;
            if Item > MaxVal then MaxVal := Item;
        end;
    end;

    procedure CharFrequency(InputText: Text): Dictionary of [Text, Integer]
    var
        Counts: Dictionary of [Text, Integer];
        I: Integer;
        Ch: Text;
        Cur: Integer;
    begin
        for I := 1 to StrLen(InputText) do begin
            Ch := CopyStr(InputText, I, 1);
            if Counts.Get(Ch, Cur) then
                Counts.Set(Ch, Cur + 1)
            else
                Counts.Add(Ch, 1);
        end;
        exit(Counts);
    end;

    procedure CelsiusToFahrenheit(C: Decimal): Decimal
    begin
        exit((C * 9 / 5) + 32);
    end;

    procedure EvenOrOdd(N: Integer): Text
    begin
        if (N mod 2) = 0 then exit('even');
        exit('odd');
    end;

    procedure Calculate(A: Decimal; B: Decimal; Op: Text[1]): Decimal
    begin
        case Op of
            '+': exit(A + B);
            '-': exit(A - B);
            '*': exit(A * B);
            '/': if B <> 0 then exit(A / B);
        end;
        Error('Invalid operator');
    end;
}
