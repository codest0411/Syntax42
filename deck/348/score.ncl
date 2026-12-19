# Syntax42 Configuration & Pure Functions in Nickel
let fib
  | Number -> Number
  = fun n =>
    let rec loop = fun k a b =>
      if k <= 0 then a else loop (k - 1) b (a + b)
    in loop n 0 1
in

let rec factorial
  | Number -> Number
  = fun n => if n <= 1 then 1 else n * factorial (n - 1)
in

let rec gcd
  | Number -> Number -> Number
  = fun a b => if b == 0 then a else gcd b (a % b)
in

let is_prime
  | Number -> Bool
  = fun n =>
    if n < 2 then false
    else std.array.all (fun d => n % d != 0) (std.array.range 2 n)
in

let reverse_str
  | String -> String
  = fun s =>
    s
    |> std.string.characters
    |> std.array.reverse
    |> std.string.join ""
in

let bin_to_dec
  | String -> Number
  = fun bits =>
    bits
    |> std.string.characters
    |> std.array.fold_left (fun acc c => acc * 2 + (if c == "1" then 1 else 0)) 0
in

let guess_check = fun secret guess =>
  if guess < secret then "higher"
  else if guess > secret then "lower"
  else "correct"
in

let c_to_f = fun c => c * 9 / 5 + 32 in
let f_to_c = fun f => (f - 32) * 5 / 9 in
let nums = [9, 3, 7, 1, 5] in
let sorted = std.array.sort std.cmp nums in

{
  answer | Number = 6 * 7,
  fib_10 = fib 10,
  prime_17 = is_prime 17,
  palindrome_radar = "radar" == reverse_str "radar",
  fact_6 = factorial 6,
  reversed = reverse_str "Nickel",
  bin_101010 = bin_to_dec "101010",
  sorted_nums = sorted,
  gcd_84_30 = gcd 84 30,
  guess_40 = guess_check 42 40,
  min_max = { min = std.array.first sorted, max = std.array.last sorted },
  temp_25c_to_f = c_to_f 25,
  temp_77f_to_c = f_to_c 77,
  is_42_even = std.number.is_even 42,
  calc_mul = 6 * 7,
}
