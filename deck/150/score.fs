module Score

open System

let answer () = 6 * 7

let fib n =
    Seq.unfold (fun (a, b) -> Some(a, (b, a + b))) (0, 1)
    |> Seq.take n
    |> Seq.toList

let isPrime n =
    if n < 2 then false
    else
        let limit = int (sqrt (float n))
        seq { 2 .. limit } |> Seq.forall (fun d -> n % d <> 0)

let reverseStr (s: string) =
    s.ToCharArray() |> Array.rev |> String

let isPalindrome (s: string) = s = reverseStr s

let factorial n = [ 1L .. int64 n ] |> List.fold (*) 1L

let binToDec (bits: string) =
    bits |> Seq.fold (fun acc ch -> acc * 2 + if ch = '1' then 1 else 0) 0

let sortNums xs = List.sort xs

let rec gcd a b = if b = 0 then a else gcd b (a % b)

let guessCheck target guess =
    if guess < target then "higher"
    elif guess > target then "lower"
    else "correct"

let minMax xs = (List.min xs, List.max xs)

let charFreq (s: string) =
    s |> Seq.countBy id |> Map.ofSeq

let cToF c = c * 9.0 / 5.0 + 32.0
let fToC f = (f - 32.0) * 5.0 / 9.0
let evenOrOdd n = if n % 2 = 0 then "even" else "odd"

let calc op a b =
    match op with
    | '+' -> Some(a + b)
    | '-' -> Some(a - b)
    | '*' -> Some(a * b)
    | '/' -> if b <> 0.0 then Some(a / b) else None
    | _ -> None

[<EntryPoint>]
let main _ =
    let nums = [ 9; 2; 7; 4; 1 ]
    let mn, mx = minMax nums
    printfn "42=%d fib=%A prime=%b pal=%b fact=%d" (answer ()) (fib 8) (isPrime 29) (isPalindrome "radar") (factorial 6)
    printfn "rev=%s bin=%d sort=%A gcd=%d guess=%s" (reverseStr "hello") (binToDec "101010") (sortNums nums) (gcd 84 30) (guessCheck 42 42)
    printfn "min=%d max=%d freq=%A f=%.1f c=%.1f parity=%s calc=%A" mn mx (charFreq "syntax42") (cToF 100.0) (fToC 212.0) (evenOrOdd 42) (calc '*' 6.0 7.0)
    0
