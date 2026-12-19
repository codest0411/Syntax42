-- Syntax42 - Lean 3

def multiply (a b : ℕ) : ℕ := a * b

def fib_aux : ℕ → ℕ → ℕ → list ℕ
| 0 _ _ := []
| (n + 1) a b := a :: fib_aux n b (a + b)

def fibonacci (n : ℕ) : list ℕ := fib_aux n 0 1

def has_divisor : ℕ → ℕ → bool
| n 0 := ff
| n 1 := ff
| n (d + 1) := if n % (d + 1) = 0 then tt else has_divisor n d

def is_prime (n : ℕ) : bool :=
  if n < 2 then ff else bnot (has_divisor n (n - 1))

def rev_list {α : Type} : list α → list α
| [] := []
| (x :: xs) := rev_list xs ++ [x]

def rev_str (s : string) : string :=
  list.as_string (rev_list s.to_list)

def is_palindrome (s : string) : bool :=
  s.to_list = rev_list s.to_list

def factorial : ℕ → ℕ
| 0 := 1
| (n + 1) := (n + 1) * factorial n

def bin_to_dec (bits : string) : ℕ :=
  bits.to_list.foldl (λ acc ch, acc * 2 + if ch = '1' then 1 else 0) 0

def insert_nat : ℕ → list ℕ → list ℕ
| x [] := [x]
| x (y :: ys) := if x ≤ y then x :: y :: ys else y :: insert_nat x ys

def isort : list ℕ → list ℕ
| [] := []
| (x :: xs) := insert_nat x (isort xs)

def gcd_euclid : ℕ → ℕ → ℕ
| a 0 := a
| a (b + 1) := gcd_euclid (b + 1) (a % (b + 1))

def guess_check (target g : ℕ) : string :=
  if g < target then "higher" else if g > target then "lower" else "correct"

def c_to_f (c : ℤ) : ℤ := (c * 9) / 5 + 32
def even_or_odd (n : ℕ) : string := if n % 2 = 0 then "even" else "odd"

def calc (a : ℤ) (op : char) (b : ℤ) : option ℤ :=
  match op with
  | '+' := some (a + b)
  | '-' := some (a - b)
  | '*' := some (a * b)
  | '/' := if b = 0 then none else some (a / b)
  | _   := none
  end

#eval multiply 6 7
#eval fibonacci 7
#eval is_prime 17
#eval is_palindrome "racecar"
#eval factorial 6
#eval rev_str "syntax"
#eval bin_to_dec "101010"
#eval isort [5, 1, 4, 2, 8]
#eval gcd_euclid 42 18
#eval guess_check 42 30
#eval even_or_odd 42
#eval calc 6 '*' 7
