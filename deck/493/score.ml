val score = 6 * 7

fun fibonacci n =
  let
    fun loop (0, _, _, acc) = rev acc
      | loop (k, a, b, acc) = loop (k - 1, b, a + b, a :: acc)
  in
    loop (n, 0, 1, [])
  end

fun isPrime n =
  if n < 2 then false
  else
    let
      fun check d =
        if d * d > n then true
        else if n mod d = 0 then false
        else check (d + 1)
    in
      check 2
    end

fun reverseString s = implode (rev (explode s))

fun isPalindrome s =
  let
    val clean = implode (map Char.toLower (explode s))
  in
    clean = reverseString clean
  end

fun factorial n =
  let
    fun loop (k, acc) = if k <= 1 then acc else loop (k - 1, acc * k)
  in
    loop (n, 1)
  end

fun binToDec bits =
  foldl (fn (c, acc) => acc * 2 + (if c = #"1" then 1 else 0)) 0 (explode bits)

fun insertNum (x, []) = [x]
  | insertNum (x, h :: t) = if x <= h then x :: h :: t else h :: insertNum (x, t)

fun sortNums [] = []
  | sortNums (h :: t) = insertNum (h, sortNums t)

fun gcd (a, 0) = abs a
  | gcd (a, b) = gcd (b, a mod b)

fun guessCheck (guess, secret) =
  if guess < secret then "higher"
  else if guess > secret then "lower"
  else "correct"

fun minMax (h :: t) =
  foldl (fn (x, (lo, hi)) => (Int.min (lo, x), Int.max (hi, x))) (h, h) t

fun charFreq s =
  let
    fun addChar (c, []) = [(c, 1)]
      | addChar (c, (k, v) :: rest) =
          if c = k then (k, v + 1) :: rest else (k, v) :: addChar (c, rest)
  in
    foldl addChar [] (explode s)
  end

fun cToF c = c * 9.0 / 5.0 + 32.0
fun fToC f = (f - 32.0) * 5.0 / 9.0
fun evenOrOdd n = if n mod 2 = 0 then "even" else "odd"

fun calc (a, "+", b) = SOME (a + b)
  | calc (a, "-", b) = SOME (a - b)
  | calc (a, "*", b) = SOME (a * b)
  | calc (a, "/", b) = if Real.== (b, 0.0) then NONE else SOME (a / b)
  | calc _ = NONE

val nums = [5, 1, 9, 3, 7, 2]
val (lo, hi) = minMax nums
val _ = print ("score=" ^ Int.toString score ^ " fact=" ^ Int.toString (factorial 6) ^
               " rev=" ^ reverseString "syntax42" ^ " bin=" ^ Int.toString (binToDec "101010") ^
               " gcd=" ^ Int.toString (gcd (42, 30)) ^ " guess=" ^ guessCheck (35, score) ^
               " minmax=(" ^ Int.toString lo ^ "," ^ Int.toString hi ^ ") parity=" ^ evenOrOdd 42 ^ "\n")
