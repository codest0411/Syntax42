Answer42 := 6 * 7;

Fibonacci := function(n)
    local seq, a, b, i, nxt;
    seq := []; a := 0; b := 1;
    for i in [1..n] do
        Add(seq, a); nxt := a + b; a := b; b := nxt;
    od;
    return seq;
end;

IsPrime := function(n)
    local d;
    if n < 2 then return false; fi;
    d := 2;
    while d * d <= n do
        if n mod d = 0 then return false; fi;
        d := d + 1;
    od;
    return true;
end;

IsPalindrome := s -> s = Reversed(s);

FactorialCalc := function(n)
    local acc, i;
    acc := 1;
    for i in [2..n] do acc := acc * i; od;
    return acc;
end;

ReverseStr := s -> Reversed(s);

BinToDec := function(bits)
    local acc, ch;
    acc := 0;
    for ch in bits do
        acc := acc * 2;
        if ch = '1' then acc := acc + 1; fi;
    od;
    return acc;
end;

SortNums := xs -> SortedList(xs);

GcdCalc := function(a, b)
    local t;
    while b <> 0 do t := a mod b; a := b; b := t; od;
    return a;
end;

GuessCheck := function(secret, guess)
    if guess < secret then return "higher";
    elif guess > secret then return "lower";
    else return "correct"; fi;
end;

MinMax := xs -> [Minimum(xs), Maximum(xs)];

CharFreq := function(s)
    local counts, ch;
    counts := rec();
    for ch in s do
        if IsBound(counts.( [ch] )) then
            counts.( [ch] ) := counts.( [ch] ) + 1;
        else
            counts.( [ch] ) := 1;
        fi;
    od;
    return counts;
end;

CToF := c -> c * 9 / 5 + 32;
FToC := f -> (f - 32) * 5 / 9;
EvenOrOdd := function(n) if n mod 2 = 0 then return "even"; else return "odd"; fi; end;

Calc := function(op, a, b)
    if op = "+" then return a + b;
    elif op = "-" then return a - b;
    elif op = "*" then return a * b;
    elif op = "/" then return a / b; fi;
end;

Print(Answer42, " ", GcdCalc(84, 30), "\n");
