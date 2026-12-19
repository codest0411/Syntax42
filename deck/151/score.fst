module Score

open FStar.Mul
open FStar.List.Tot
open FStar.String

let answer : nat = 6 * 7

let rec fib (n: nat) : Tot nat (decreases n) =
  if n <= 1 then n else fib (n - 1) + fib (n - 2)

let rec check_div (n: pos) (d: pos) : Tot bool (decreases (if d <= n then n - d else 0)) =
  if d * d > n then true
  else if n % d = 0 then false
  else check_div n (d + 1)

let is_prime (n: int) : bool =
  if n < 2 then false else check_div n 2

let is_palindrome (s: string) : bool =
  let cs = list_of_string s in
  cs = rev cs

let rec factorial (n: nat) : Tot pos (decreases n) =
  if n = 0 then 1 else n * factorial (n - 1)

let reverse_str (s: string) : string =
  string_of_list (rev (list_of_string s))

let bin_to_dec (bits: string) : nat =
  fold_left (fun acc c -> acc * 2 + (if c = '1' then 1 else 0)) 0 (list_of_string bits)

let rec insert (x: int) (xs: list int) : list int =
  match xs with
  | [] -> [x]
  | y :: ys -> if x <= y then x :: xs else y :: insert x ys

let rec sort_list (xs: list int) : list int =
  match xs with
  | [] -> []
  | x :: rest -> insert x (sort_list rest)

let rec gcd (a b: nat) : Tot nat (decreases b) =
  if b = 0 then a else gcd b (a % b)

let guess_check (secret guess: int) : string =
  if guess < secret then "higher"
  else if guess > secret then "lower"
  else "correct"

let min_max (xs: list int{Cons? xs}) : int & int =
  match xs with
  | x :: rest ->
      fold_left (fun (lo, hi) v -> ((if v < lo then v else lo), (if v > hi then v else hi))) (x, x) rest

let rec bump_char (c: char) (counts: list (char & nat)) : list (char & nat) =
  match counts with
  | [] -> [(c, 1)]
  | (k, v) :: rest -> if k = c then (k, v + 1) :: rest else (k, v) :: bump_char c rest

let char_freq (s: string) : list (char & nat) =
  fold_left (fun acc c -> bump_char c acc) [] (list_of_string s)

let c_to_f (c: int) : int = c * 9 / 5 + 32
let f_to_c (f: int) : int = (f - 32) * 5 / 9

let is_even (n: int) : bool = n % 2 = 0

let calc (op: char) (a b: int) : option int =
  match op with
  | '+' -> Some (a + b)
  | '-' -> Some (a - b)
  | '*' -> Some (a * b)
  | '/' -> if b = 0 then None else Some (a / b)
  | _ -> None
