module Syntax42 exposing (..)

import Dict exposing (Dict)
import Html exposing (Html, text)

answer : Int
answer = 6 * 7

fib : Int -> List Int
fib n =
    let
        go k a b acc =
            if k <= 0 then List.reverse acc
            else go (k - 1) b (a + b) (a :: acc)
    in
    go n 0 1 []

isPrime : Int -> Bool
isPrime n =
    if n < 2 then False
    else List.all (\d -> modBy d n /= 0) (List.range 2 (floor (sqrt (toFloat n))))

reverseStr : String -> String
reverseStr = String.reverse

isPalindrome : String -> Bool
isPalindrome s = s == String.reverse s

factorial : Int -> Int
factorial n = List.product (List.range 1 n)

binToDec : String -> Int
binToDec bits =
    String.foldl (\ch acc -> acc * 2 + (if ch == '1' then 1 else 0)) 0 bits

sortNums : List Int -> List Int
sortNums = List.sort

gcd : Int -> Int -> Int
gcd a b = if b == 0 then a else gcd b (modBy b a)

guessCheck : Int -> Int -> String
guessCheck target g =
    if g < target then "higher" else if g > target then "lower" else "correct"

minMax : List Int -> Maybe ( Int, Int )
minMax xs = Maybe.map2 Tuple.pair (List.minimum xs) (List.maximum xs)

charFreq : String -> Dict Char Int
charFreq =
    String.foldl (\ch d -> Dict.update ch (\v -> Just (Maybe.withDefault 0 v + 1)) d) Dict.empty

cToF : Float -> Float
cToF c = c * 9.0 / 5.0 + 32.0

fToC : Float -> Float
fToC f = (f - 32.0) * 5.0 / 9.0

evenOrOdd : Int -> String
evenOrOdd n = if modBy 2 n == 0 then "even" else "odd"

calc : String -> Float -> Float -> Maybe Float
calc op a b =
    case op of
        "+" -> Just (a + b)
        "-" -> Just (a - b)
        "*" -> Just (a * b)
        "/" -> if b /= 0 then Just (a / b) else Nothing
        _ -> Nothing

main : Html msg
main = text (String.fromInt answer ++ " | " ++ evenOrOdd answer ++ " | " ++ guessCheck 42 42)
