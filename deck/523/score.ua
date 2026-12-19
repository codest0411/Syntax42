Score ← ×6 7
Fib ← ⇌[⍥⊃+⊙∘ ⊙1 ⊙0]
IsPrime ← ∧(≥2 ⊸(¬∈0 ◿+2⇡⌊√))
Reverse ← ⇌
IsPal ← ≍⊸⇌ ⌵
Fact ← /×+1⇡
BinToDec ← /(+×2) ⇌ =@1
Sort ← ⍆
Gcd ← ⍢(≠0)(◿∶)
Guess ← |2 (⨬("higher"|"correct"|"lower")+1±-)
MinMax ← [⊃/↧/↥]
CharFreq ← ⊕(□⊃⊢⧻) ⊛.
CtoF ← +32 ÷5 ×9
FtoC ← ÷9 ×5 -32
EvenOdd ← ⨬("odd"|"even") =0◿2
Calc ← |3 (⨬(+|-|×|÷) ⊗∶"+-×÷")

⍤.=42 Score
⍤.≍[0 1 1 2 3 5 8 13] Fib 8
⍤.=1 IsPrime 29
⍤.=1 IsPal "RaceCar"
⍤.=720 Fact 6
⍤.≍"24xatnys" Reverse "syntax42"
⍤.=42 BinToDec "101010"
⍤.≍[1 2 3 5 7 9] Sort [5 1 9 3 7 2]
⍤.=6 Gcd 42 30
⍤.≍"higher" Guess 35 42
⍤.≍[1 9] MinMax [5 1 9 3 7 2]
⍤.=212 CtoF 100
⍤.=100 FtoC 212
⍤.≍"even" EvenOdd 42
⍤.=42 Calc 84 '÷ 2
CharFreq "syntax42"
