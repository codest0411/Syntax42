-- Syntax42 - Lean 4

def multiply (a b : Nat) : Nat := a * b

def fibonacci (n : Nat) : List Nat :=
  let rec go (rem a b : Nat) (acc : List Nat) : List Nat :=
    match rem with
    | 0 => acc.reverse
    | k + 1 => go k b (a + b) (a :: acc)
  go n 0 1 []

def isPrime (n : Nat) : Bool :=
  if n < 2 then false
  else
    let rec check (d : Nat) : Bool :=
      if d * d > n then true
      else if n % d == 0 then false
      else check (d + 1)
    termination_by n - d
    check 2

def revStr (s : String) : String :=
  String.mk s.data.reverse

def isPalindrome (s : String) : Bool :=
  let lower := s.toLower
  lower.data == lower.data.reverse

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

def binToDec (bits : String) : Nat :=
  bits.data.foldl (fun acc ch => acc * 2 + if ch == '1' then 1 else 0) 0

def insertNat (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x <= y then x :: y :: ys else y :: insertNat x ys

def sortNums : List Nat → List Nat
  | [] => []
  | x :: xs => insertNat x (sortNums xs)

def gcdEuclid (a b : Nat) : Nat :=
  if b == 0 then a else gcdEuclid b (a % b)

def guessCheck (target guess : Nat) : String :=
  if guess < target then "higher"
  else if guess > target then "lower"
  else "correct"

def minMax (xs : List Int) : Option (Int × Int) :=
  match xs with
  | [] => none
  | x :: rest => some (rest.foldl (fun (mn, mx) v => (min mn v, max mx v)) (x, x))

def charFreq (s : String) : List (Char × Nat) :=
  s.data.foldl (fun acc c =>
    if acc.any (fun p => p.1 == c) then
      acc.map (fun (k, n) => if k == c then (k, n + 1) else (k, n))
    else (c, 1) :: acc) [] |>.reverse

def cToF (c : Int) : Int := (c * 9) / 5 + 32
def fToC (f : Int) : Int := ((f - 32) * 5) / 9
def evenOrOdd (n : Nat) : String := if n % 2 == 0 then "even" else "odd"

def calc (a : Int) (op : Char) (b : Int) : Option Int :=
  match op with
  | '+' => some (a + b)
  | '-' => some (a - b)
  | '*' => some (a * b)
  | '/' => if b == 0 then none else some (a / b)
  | _   => none

def main : IO Unit := do
  IO.println s!"mul={multiply 6 7} fib={fibonacci 7}"
  IO.println s!"prime={isPrime 17} palin={isPalindrome "racecar"} fact={factorial 6}"
  IO.println s!"rev={revStr "syntax"} bin={binToDec "101010"} sort={sortNums [5, 1, 4, 2, 8]}"
  IO.println s!"gcd={gcdEuclid 42 18} guess={guessCheck 42 30} minmax={minMax [9, 2, 7, 4]}"
  IO.println s!"freq={charFreq "banana"} temp={cToF 100}/{fToC 212} parity={evenOrOdd 42} calc={calc 6 '*' 7}"
