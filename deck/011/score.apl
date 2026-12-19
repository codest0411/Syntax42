⎕IO←0

:Namespace Syntax42
    Answer42 ← {6×7}
    Fibonacci ← {⍵↑{⍺,(+/¯2↑⍺)}⍣(0⌈⍵-2)⊢0 1}
    IsPrime ← {(⍵>1)∧0=+/0=(2+⍳0⌈¯1+⌊⍵*0.5)|⍵}
    ReverseStr ← {⌽⍵}
    IsPalindrome ← {s←⎕C ⍵ ⋄ s≡⌽s}
    Factorial ← {!⍵}
    BinToDec ← {2⊥'1'=⍵}
    SortNums ← {⍵[⍋⍵]}
    Gcd ← {⍺=0:⍵ ⋄ (⍵|⍺)∇⍺}
    GuessCheck ← {⍺<⍵:'higher' ⋄ ⍺>⍵:'lower' ⋄ 'correct'}
    MinMax ← {(⌊/⍵)(⌈/⍵)}
    CharFreq ← {(∪⍵),¨+/¨⍵∘.=∪⍵}
    CToF ← {32+⍵×1.8}
    FToC ← {(⍵-32)÷1.8}
    EvenOrOdd ← {'even' 'odd'[2|⍵]}
    Calc ← {
        (a op b)←⍵
        op='+':a+b
        op='-':a-b
        op='×':a×b
        op='*':a×b
        (op='÷')∨(op='/'):a÷b
        ⎕SIGNAL 11
    }

    Run ← {
        ⎕←'42=' Answer42 0
        ⎕←'Fib(8)=' Fibonacci 8
        ⎕←'Prime(17)=' IsPrime 17
        ⎕←'Pal(Racecar)=' IsPalindrome 'Racecar'
        ⎕←'Fact(6)=' Factorial 6
        ⎕←'Rev(syntax)=' ReverseStr 'syntax'
        ⎕←'Bin(101010)=' BinToDec '101010'
        ⎕←'Sort=' SortNums 42 7 19 3 25
        ⎕←'GCD(42,30)=' 42 Gcd 30
        ⎕←'Guess(30,42)=' 30 GuessCheck 42
        ⎕←'MinMax=' MinMax 42 7 19 3 25
        ⎕←'Freq=' CharFreq 'syntax42'
        ⎕←'25C=' CToF 25
        ⎕←'42 is ' EvenOrOdd 42
        ⎕←'Calc(6*7)=' Calc 6 '*' 7
    }
:EndNamespace

Syntax42.Run 0
