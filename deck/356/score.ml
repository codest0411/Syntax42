let answer () = 6 * 7

let fib n =
  let rec loop k a b = if k <= 0 then a else loop (k - 1) b (a + b) in
  loop n 0 1

let is_prime n =
  let rec check d = d * d > n || (n mod d <> 0 && check (d + 1)) in
  n >= 2 && check 2

let reverse_str s =
  let len = String.length s in
  String.init len (fun i -> s.[len - 1 - i])

let is_palindrome s = s = reverse_str s

let rec factorial n = if n <= 1 then 1 else n * factorial (n - 1)

let bin_to_dec bits =
  String.fold_left (fun acc c -> acc * 2 + (if c = '1' then 1 else 0)) 0 bits

let sort_list xs = List.sort compare xs

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let guess_check secret guess =
  if guess < secret then "higher" else if guess > secret then "lower" else "correct"

let min_max = function
  | [] -> (0, 0)
  | h :: t -> List.fold_left (fun (mn, mx) x -> (min mn x, max mx x)) (h, h) t

let char_freq s =
  let tbl = Hashtbl.create 16 in
  String.iter (fun c ->
    let cur = Option.value (Hashtbl.find_opt tbl c) ~default:0 in
    Hashtbl.replace tbl c (cur + 1)) s;
  tbl

let c_to_f c = c *. 9.0 /. 5.0 +. 32.0
let f_to_c f = (f -. 32.0) *. 5.0 /. 9.0
let is_even n = n mod 2 = 0

let calc a b = function
  | "+" -> Some (a +. b) | "-" -> Some (a -. b) | "*" -> Some (a *. b)
  | "/" when b <> 0.0 -> Some (a /. b) | _ -> None

let () =
  let nums = [9; 3; 7; 1; 5] in
  let (mn, mx) = min_max nums in
  let cf = char_freq "ocaml" in
  Printf.printf "%d %d %b %b %d %s %d %d %s %d/%d %d %.1f %b %.1f\n"
    (answer ()) (fib 10) (is_prime 17) (is_palindrome "radar") (factorial 6)
    (reverse_str "OCaml") (bin_to_dec "101010") (gcd 84 30)
    (guess_check 42 40) mn mx (Hashtbl.find cf 'o') (c_to_f 25.0)
    (is_even 42) (Option.get (calc 6.0 7.0 "*"));
  ignore (sort_list nums);
  ignore (f_to_c 77.0)
