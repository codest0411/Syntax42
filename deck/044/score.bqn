Answer42 ← 6 × 7

Fib ← {
  0‿1 {⟨⟩𝕊0: ⟩ ; 𝕊n: ⊑𝕩 ∾˜ 𝕊 (1⊑𝕩)‿(+´𝕩) ⊣ 𝕨-1} ⊢ 𝕩
}
FibSeq ← {𝕩 ↑ {(+´¯2↑𝕩) ∾˜ 𝕩}⍟(0⌈𝕩-2) 0‿1}

IsPrime ← {(𝕩>1) ∧ ∧´ 0 ≠ (2+↕0⌈¯1+⌊√𝕩) | 𝕩}
Rev ← ⌽
IsPalindrome ← {s ← 𝕩 ; s ≡ ⌽s}
Fact ← {×´ 1 + ↕𝕩}
BinToDec ← {2 ⊸ (⊣ + 2×⊢)´ ⌽ '1'=𝕩}
Sort ← ∧
Gcd ← {0=𝕩 ? 𝕨 ; 𝕩 𝕊 𝕩|𝕨}
GuessCheck ← {𝕨<𝕩 ? "higher" ; 𝕨>𝕩 ? "lower" ; "correct"}
MinMax ← {(⌊´𝕩) ⋈ (⌈´𝕩)}
CharFreq ← {(⍷𝕩) ⋈¨ (+´∘=⟜𝕩)¨ ⍷𝕩}
CToF ← {32 + 1.8 × 𝕩}
FToC ← {(𝕩 - 32) ÷ 1.8}
EvenOrOdd ← {(2|𝕩) ⊑ "even"‿"odd"}

Calc ← {
  op‿a‿b ← 𝕩
  op = '+' ? a + b ;
  op = '-' ? a - b ;
  op = '*' ? a × b ;
  op = '/' ? a ÷ b ;
  ! "Unsupported op"
}

•Show Answer42
•Show FibSeq 8
•Show IsPrime 17
•Show IsPalindrome "racecar"
•Show Fact 6
•Show Rev "syntax"
•Show BinToDec "101010"
•Show Sort 42‿7‿19‿3‿25
•Show 42 Gcd 30
•Show 30 GuessCheck 42
•Show MinMax 42‿7‿19‿3‿25
•Show CharFreq "banana"
•Show CToF 25
•Show EvenOrOdd 42
•Show Calc '*'‿6‿7
