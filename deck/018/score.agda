module Score where

open import Data.Nat using (ℕ; zero; suc; _+_; _*_; _∸_; _<ᵇ_; _≡ᵇ_)
open import Data.Bool using (Bool; true; false; if_then_else_; not; _∧_)
open import Data.List using (List; []; _∷_; reverse; foldl)
open import Data.String using (String; toList; fromList)
open import Data.Char using (Char; _==_)
open import Data.Product using (_×_; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

answer42 : ℕ
answer42 = 6 * 7

answer-proof : 6 * 7 ≡ 42
answer-proof = refl

fib : ℕ → ℕ
fib zero = 0
fib (suc zero) = 1
fib (suc (suc n)) = fib (suc n) + fib n

factorial : ℕ → ℕ
factorial zero = 1
factorial (suc n) = suc n * factorial n

isEven : ℕ → Bool
isEven zero = true
isEven (suc zero) = false
isEven (suc (suc n)) = isEven n

cToF : ℕ → ℕ
cToF c = (c * 9) + 160 -- scaled by 5: 5*F = 9*C + 160

guessCheck : ℕ → ℕ → String
guessCheck guess target =
  if guess <ᵇ target then "higher"
  else if target <ᵇ guess then "lower"
  else "correct"

insertNat : ℕ → List ℕ → List ℕ
insertNat x [] = x ∷ []
insertNat x (y ∷ ys) = if x <ᵇ y then x ∷ y ∷ ys else y ∷ insertNat x ys

sortNats : List ℕ → List ℕ
sortNats [] = []
sortNats (x ∷ xs) = insertNat x (sortNats xs)

minMax : List ℕ → ℕ × ℕ
minMax [] = (0 , 0)
minMax (x ∷ xs) = foldl step (x , x) xs
  where
    step : ℕ × ℕ → ℕ → ℕ × ℕ
    step (lo , hi) v =
      ((if v <ᵇ lo then v else lo) , (if hi <ᵇ v then v else hi))

binToDec : List Bool → ℕ
binToDec = foldl (λ acc b → acc * 2 + (if b then 1 else 0)) 0

eqCharList : List Char → List Char → Bool
eqCharList [] [] = true
eqCharList (x ∷ xs) (y ∷ ys) = (x == y) ∧ eqCharList xs ys
eqCharList _ _ = false

isPalindrome : String → Bool
isPalindrome s = let cs = toList s in eqCharList cs (reverse cs)

calc : ℕ → ℕ → Char → ℕ
calc a b '+' = a + b
calc a b '-' = a ∸ b
calc a b '*' = a * b
calc _ _ _   = 0
