module score

fun multiply(a : int, b : int) : int
  a * b

fun fibonacci(n : int) : list<int>
  var a := 0
  var b := 1
  var out := Nil
  for(0, n - 1) fn(_)
    out := Cons(a, out)
    val nxt = a + b
    a := b
    b := nxt
  out.reverse

fun is-prime(n : int) : div bool
  if n < 2 then return False
  var d := 2
  while { d * d <= n }
    if n % d == 0 then return False
    d := d + 1
  True

fun rev-str(s : string) : string
  s.list.reverse.string

fun is-palindrome(s : string) : bool
  val lower = s.to-lower
  lower == lower.rev-str

fun factorial(n : int) : int
  var res := 1
  for(2, n) fn(i)
    res := res * i
  res

fun bin-to-dec(bits : string) : int
  bits.list.foldl(0) fn(acc, ch)
    acc * 2 + (if ch == '1' then 1 else 0)

fun insert-num(x : int, xs : list<int>) : list<int>
  match xs
    Nil -> [x]
    Cons(y, ys) -> if x <= y then Cons(x, xs) else Cons(y, insert-num(x, ys))

fun sort-nums(xs : list<int>) : list<int>
  xs.foldl(Nil) fn(acc, x) insert-num(x, acc)

fun gcd(a : int, b : int) : div int
  if b == 0 then a else gcd(b, a % b)

fun guess-check(target : int, guess : int) : string
  if guess < target then "higher"
  elif guess > target then "lower"
  else "correct"

fun min-max(xs : list<int>) : exn (int, int)
  match xs
    Cons(x, rest) -> rest.foldl((x, x)) fn((mn, mx), v) (min(mn, v), max(mx, v))
    Nil -> throw("empty list")

fun char-freq(s : string) : list<(char, int)>
  val cs = s.list
  cs.foldl(Nil) fn(acc, c)
    if acc.any(fn((k, _)) k == c) then
      acc.map(fn((k, n)) if k == c then (k, n + 1) else (k, n))
    else
      Cons((c, 1), acc)

fun c-to-f(c : float64) : float64
  c * 9.0 / 5.0 + 32.0

fun f-to-c(f : float64) : float64
  (f - 32.0) * 5.0 / 9.0

fun even-or-odd(n : int) : string
  if n % 2 == 0 then "even" else "odd"

fun calc(a : float64, op : string, b : float64) : exn float64
  match op
    "+" -> a + b
    "-" -> a - b
    "*" -> a * b
    "/" -> if b == 0.0 then throw("division by zero") else a / b
    _   -> throw("unknown operator")

pub fun main()
  println("mul=" ++ multiply(6, 7).show)
  println("fib=" ++ fibonacci(7).show)
  println("prime=" ++ is-prime(17).show ++ " pal=" ++ is-palindrome("racecar").show)
  println("fact=" ++ factorial(6).show ++ " rev=" ++ rev-str("syntax"))
  println("bin=" ++ bin-to-dec("101010").show ++ " sort=" ++ sort-nums([5, 1, 4, 2, 8]).show)
  println("gcd=" ++ gcd(42, 18).show ++ " guess=" ++ guess-check(42, 30))
  val (mn, mx) = min-max([9, 2, 7, 4])
  println("minmax=" ++ mn.show ++ "," ++ mx.show ++ " parity=" ++ even-or-odd(42))
  println("temp=" ++ c-to-f(100.0).show ++ " calc=" ++ calc(6.0, "*", 7.0).show)
