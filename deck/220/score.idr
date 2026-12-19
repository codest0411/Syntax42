module Main

import Data.List
import Data.String
import Data.SortedMap

answer : Nat
answer = 6 * 7

fib : Nat -> List Nat
fib n = take n fibs
  where
    go : Nat -> Nat -> Stream Nat
    go a b = a :: go b (a + b)
    fibs : Stream Nat
    fibs = go 0 1

isPrime : Nat -> Bool
isPrime n = n >= 2 && all (\d => mod n d /= 0) [2 .. cast (sqrt (cast n))]

reverseStr : String -> String
reverseStr = pack . reverse . unpack

isPalindrome : String -> Bool
isPalindrome s = s == reverseStr s

factorial : Nat -> Nat
factorial Z = 1
factorial (S k) = S k * factorial k

binToDec : String -> Nat
binToDec = foldl (\acc, c => acc * 2 + if c == '1' then 1 else 0) 0 . unpack

sortNums : List Int -> List Int
sortNums = sort

gcdCalc : Nat -> Nat -> Nat
gcdCalc a Z = a
gcdCalc a b = gcdCalc b (mod a b)

guessCheck : Int -> Int -> String
guessCheck secret guess =
  if guess < secret then "higher"
  else if guess > secret then "lower"
  else "correct"

minMax : List Int -> Maybe (Int, Int)
minMax [] = Nothing
minMax (x :: xs) = Just $ foldl (\(lo, hi), v => (min lo v, max hi v)) (x, x) xs

charFreq : String -> SortedMap Char Nat
charFreq = foldl (\m, c => insert c (maybe 1 (+ 1) (lookup c m)) m) empty . unpack

cToF : Double -> Double
cToF c = c * 9.0 / 5.0 + 32.0

fToC : Double -> Double
fToC f = (f - 32.0) * 5.0 / 9.0

evenOrOdd : Nat -> String
evenOrOdd n = if mod n 2 == 0 then "even" else "odd"

calc : Char -> Double -> Double -> Maybe Double
calc '+' a b = Just (a + b)
calc '-' a b = Just (a - b)
calc '*' a b = Just (a * b)
calc '/' _ 0 = Nothing
calc '/' a b = Just (a / b)
calc _ _ _   = Nothing

main : IO ()
main = putStrLn $ "Answer=" ++ show answer ++ " GCD=" ++ show (gcdCalc 84 30)
