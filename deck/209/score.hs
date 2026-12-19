module Main where

import Data.List (group, sort)

answer :: Int
answer = 6 * 7

fibonacci :: Int -> [Int]
fibonacci n = take n fibs
  where fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

isPrime :: Int -> Bool
isPrime n
  | n < 2     = False
  | otherwise = all (\d -> n `mod` d /= 0) (takeWhile (\d -> d * d <= n) [2..])

reverseStr :: String -> String
reverseStr = reverse

isPalindrome :: String -> Bool
isPalindrome s = s == reverse s

factorial :: Int -> Integer
factorial n = product [1 .. fromIntegral n]

binToDec :: String -> Int
binToDec = foldl (\acc c -> acc * 2 + if c == '1' then 1 else 0) 0

sortNums :: [Int] -> [Int]
sortNums = sort

gcdCalc :: Int -> Int -> Int
gcdCalc a 0 = a
gcdCalc a b = gcdCalc b (a `mod` b)

guessCheck :: Int -> Int -> String
guessCheck secret guess
  | guess < secret = "higher"
  | guess > secret = "lower"
  | otherwise      = "correct"

minMax :: [Int] -> (Int, Int)
minMax xs = (minimum xs, maximum xs)

charFreq :: String -> [(Char, Int)]
charFreq = map (\g -> (head g, length g)) . group . sort

cToF :: Double -> Double
cToF c = c * 9.0 / 5.0 + 32.0

fToC :: Double -> Double
fToC f = (f - 32.0) * 5.0 / 9.0

evenOrOdd :: Int -> String
evenOrOdd n = if even n then "even" else "odd"

calc :: Char -> Double -> Double -> Maybe Double
calc '+' a b = Just (a + b)
calc '-' a b = Just (a - b)
calc '*' a b = Just (a * b)
calc '/' _ 0 = Nothing
calc '/' a b = Just (a / b)
calc _ _ _   = Nothing

main :: IO ()
main = do
  let sorted = sortNums [42, 7, 19, 3, 25]
  print (answer, fibonacci 8, isPrime 29, isPalindrome "racecar", factorial 6)
  print (reverseStr "Syntax42", binToDec "101010", sorted, gcdCalc 84 30, guessCheck 42 30)
  print (minMax sorted, charFreq "syntax42", cToF 20, fToC 68, evenOrOdd 42, calc '*' 6 7)
