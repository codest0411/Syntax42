let answer : int = 6 * 7

let fib (n : int) : int list =
  let rec go (i : int) (a : int) (b : int) (acc : int list) : int list =
    if i >= n then List.rev acc
    else go (i + 1) b (a + b) (a :: acc)
  in go 0 0 1 []

let is_prime (n : int) : bool =
  let rec check (d : int) : bool =
    if d * d > n then true
    else if n mod d = 0n then false
    else check (d + 1)
  in if n < 2 then false else check 2

let reverse_str (s : string) : string =
  let len = int (String.length s) in
  let rec go (i : int) (acc : string) : string =
    if i < 0 then acc
    else go (i - 1) (String.concat acc (String.sub (abs i) 1n s))
  in go (len - 1) ""

let is_palindrome (s : string) : bool = s = reverse_str s

let rec factorial (n : int) : int =
  if n <= 1 then 1 else n * factorial (n - 1)

let bin_to_dec (bits : string) : int =
  let len = int (String.length bits) in
  let rec go (i : int) (acc : int) : int =
    if i >= len then acc
    else
      let d = if String.sub (abs i) 1n bits = "1" then 1 else 0 in
      go (i + 1) (acc * 2 + d)
  in go 0 0

let rec insert (x : int) (xs : int list) : int list =
  match xs with
  | [] -> [x]
  | h :: t -> if x <= h then x :: xs else h :: insert x t

let sort_list (xs : int list) : int list =
  List.fold (fun (acc, x : int list * int) -> insert x acc) xs ([] : int list)

let rec gcd (a : int) (b : int) : int =
  if b = 0 then a else gcd b (int (a mod b))

let guess_check (target : int) (g : int) : string =
  if g < target then "higher" else if g > target then "lower" else "correct"

let min_max (xs : int list) : int * int =
  match xs with
  | [] -> (0, 0)
  | h :: t ->
      List.fold
        (fun ((mn, mx), x : (int * int) * int) ->
          ((if x < mn then x else mn), (if x > mx then x else mx)))
        t (h, h)

let char_freq (s : string) : (string, int) map =
  let len = int (String.length s) in
  let rec go (i : int) (m : (string, int) map) : (string, int) map =
    if i >= len then m
    else
      let ch = String.sub (abs i) 1n s in
      let next = match Map.find_opt ch m with Some v -> v + 1 | None -> 1 in
      go (i + 1) (Map.update ch (Some next) m)
  in go 0 (Map.empty : (string, int) map)

let c_to_f (c : int) : int = c * 9 / 5 + 32
let f_to_c (f : int) : int = (f - 32) * 5 / 9
let even_or_odd (n : int) : string = if n mod 2n = 0n then "even" else "odd"

let calc (op : string) (a : int) (b : int) : int =
  if op = "+" then a + b
  else if op = "-" then a - b
  else if op = "*" then a * b
  else if op = "/" && b <> 0 then a / b
  else 0
