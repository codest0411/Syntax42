def answer : i32 = 6 * 7

def fib (n: i64) : [n]i32 =
  let (_, _, out) =
    loop (a, b, arr) = (0, 1, replicate n 0) for i < n do
      let arr' = copy arr with [i] = a
      in (b, a + b, arr')
  in out

def is_prime (n: i32) : bool =
  if n < 2 then false
  else
    let (_, ok) =
      loop (d, flag) = (2, true) while flag && d * d <= n do
        (d + 1, n % d != 0)
    in ok

def reverse_bytes [n] (s: [n]u8) : [n]u8 =
  map (\i -> s[n - 1 - i]) (iota n)

def is_palindrome [n] (s: [n]u8) : bool =
  and (map2 (==) s (reverse_bytes s))

def factorial (n: i32) : i32 =
  loop acc = 1 for i < n do acc * (i + 1)

def bin_to_dec [n] (bits: [n]u8) : i32 =
  loop acc = 0 for i < n do acc * 2 + (if bits[i] == '1' then 1 else 0)

def sort_nums [n] (xs: [n]i32) : [n]i32 =
  loop arr = copy xs for i < n do
    loop inner = arr for j < n - 1 - i do
      if inner[j] > inner[j + 1]
      then let a = inner[j] let b = inner[j + 1]
           in copy inner with [j] = b with [j + 1] = a
      else inner

def gcd (a: i32) (b: i32) : i32 =
  let (x, _) = loop (x, y) = (a, b) while y != 0 do (y, x % y)
  in x

def guess_check (secret: i32) (g: i32) : i32 =
  if g < secret then -1 else if g > secret then 1 else 0

def min_max [n] (xs: [n]i32) : (i32, i32) =
  (reduce i32.min i32.highest xs, reduce i32.max i32.lowest xs)

def char_freq [n] (s: [n]u8) : [256]i32 =
  reduce_by_index (replicate 256 0) (+) 0 (map i64.u8 s) (replicate n 1)

def c_to_f (c: f64) : f64 = c * 9.0 / 5.0 + 32.0
def f_to_c (f: f64) : f64 = (f - 32.0) * 5.0 / 9.0
def is_even (n: i32) : bool = n % 2 == 0

def calc (op: u8) (a: f64) (b: f64) : f64 =
  if op == '+' then a + b
  else if op == '-' then a - b
  else if op == '*' then a * b
  else if op == '/' && b != 0.0 then a / b
  else 0.0
