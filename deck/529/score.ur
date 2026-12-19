val score : int = 6 * 7

fun fibList (n : int) : list int =
    let
        fun go k a b acc =
            if k <= 0 then List.rev acc
            else go (k - 1) b (a + b) (a :: acc)
    in
        go n 0 1 []
    end

fun isPrime (n : int) : bool =
    let
        fun check d =
            if d * d > n then True
            else if n mod d = 0 then False
            else check (d + 1)
    in
        n >= 2 && check 2
    end

fun reverseStr (s : string) : string =
    let
        val len = strlen s
        fun go i acc =
            if i < 0 then acc
            else go (i - 1) (acc ^ str1 (strsub s i))
    in
        go (len - 1) ""
    end

fun isPalindrome (s : string) : bool = s = reverseStr s

fun factorial (n : int) : int =
    if n <= 1 then 1 else n * factorial (n - 1)

fun binToDec (bits : string) : int =
    let
        val len = strlen bits
        fun go i acc =
            if i >= len then acc
            else
                let val bit = if strsub bits i = #"1" then 1 else 0
                in go (i + 1) (acc * 2 + bit) end
    in
        go 0 0
    end

fun sortInts (xs : list int) : list int = List.sort (fn a b => a > b) xs

fun gcd (a : int) (b : int) : int = if b = 0 then a else gcd b (a mod b)

fun guessCheck (secret : int) (guess : int) : string =
    if guess < secret then "higher"
    else if guess > secret then "lower"
    else "correct"

fun minMax (xs : list int) : int * int =
    case xs of
        [] => (0, 0)
      | x :: rest =>
        List.foldl (fn v (lo, hi) => (if v < lo then v else lo, if v > hi then v else hi)) (x, x) rest

fun charFreq (s : string) : list (char * int) =
    let
        val len = strlen s
        fun addCh ch acc =
            case acc of
                [] => (ch, 1) :: []
              | (k, v) :: tl => if k = ch then (k, v + 1) :: tl else (k, v) :: addCh ch tl
        fun go i acc =
            if i >= len then List.rev acc
            else go (i + 1) (addCh (strsub s i) acc)
    in
        go 0 []
    end

fun cToF (c : float) : float = c *. 9.0 /. 5.0 +. 32.0
fun fToC (f : float) : float = (f -. 32.0) *. 5.0 /. 9.0
fun evenOrOdd (n : int) : string = if n mod 2 = 0 then "even" else "odd"

fun calc (a : float) (b : float) (op : string) : float =
    if op = "+" then a +. b
    else if op = "-" then a -. b
    else if op = "*" then a *. b
    else if op = "/" && b <> 0.0 then a /. b
    else 0.0

fun main () : transaction page =
    return <xml><body>Syntax42: {[score]}</body></xml>
