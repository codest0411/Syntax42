\section*{Syntax42 in Literate Agda}

We define core arithmetic and algorithmic functions over Peano natural numbers
in Literate Agda, keeping code blocks delimited by standard \LaTeX{} environments.

\begin{code}
module Score where

open import Agda.Builtin.Nat using (Nat; zero; suc; _+_; _*_; _==_; _<_)
open import Agda.Builtin.Bool using (Bool; true; false; if_then_else_)
open import Agda.Builtin.List using (List; []; _∷_)

multiply : Nat → Nat → Nat
multiply a b = a * b

answer42 : Nat
answer42 = multiply 6 7

fibAux : Nat → Nat → Nat → List Nat
fibAux zero    _ _ = []
fibAux (suc n) a b = a ∷ fibAux n b (a + b)

fibonacci : Nat → List Nat
fibonacci n = fibAux n 0 1

factorial : Nat → Nat
factorial zero    = 1
factorial (suc n) = suc n * factorial n

isEven : Nat → Bool
isEven zero          = true
isEven (suc zero)    = false
isEven (suc (suc n)) = isEven n

insertNat : Nat → List Nat → List Nat
insertNat x []       = x ∷ []
insertNat x (y ∷ ys) = if x < y then x ∷ y ∷ ys else y ∷ insertNat x ys

sortNats : List Nat → List Nat
sortNats []       = []
sortNats (x ∷ xs) = insertNat x (sortNats xs)

guessCode : Nat → Nat → Nat
guessCode target guess =
  if guess < target then 0
  else if target < guess then 2
  else 1
\end{code}

All functions above are total and structurally terminating.
