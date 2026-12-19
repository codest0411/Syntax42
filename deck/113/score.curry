module Score where

import Data.List (group, sort)

answer :: Int
answer = 6 * 7

fib :: Int -> [Int]
fib n = take n (go 0 1)
  where go a b = a : go b (a + b)

isPrime :: Int -> Bool
isPrime n
  | n < 2     = False
  | otherwise = null [d | d <- [2..n - 1], d * d <= n, n `mod` d == 0]

reverseStr :: String -> String
reverseStr = reverse

isPalindrome :: String -> Bool
isPalindrome s = s == reverse s

factorial :: Int -> Int
factorial n = product [1..n]

binToDec :: String -> Int
binToDec = foldl (\acc c -> acc * 2 + if c == '1' then 1 else 0) 0

sortNums :: [Int] -> [Int]
sortNums = sort

gcdVal :: Int -> Int -> Int
gcdVal a 0 = a
gcdVal a b = gcdVal b (a `mod` b)

guessCheck :: Int -> Int -> String
guessCheck target g
  | g < target = "higher"
  | g > target = "lower"
  | otherwise  = "correct"

minMax :: [Int] -> (Int, Int)
minMax xs = (minimum xs, maximum xs)

charFreq :: String -> [(Char, Int)]
charFreq s = [(head g, length g) | g <- group (sort s)]

cToF :: Float -> Float
cToF c = c * 9.0 / 5.0 + 32.0

fToC :: Float -> Float
fToC f = (f - 32.0) * 5.0 / 9.0

evenOrOdd :: Int -> String
evenOrOdd n = if even n then "even" else "odd"

calc :: Char -> Float -> Float -> Maybe Float
calc '+' a b = Just (a + b)
calc '-' a b = Just (a - b)
calc '*' a b = Just (a * b)
calc '/' a b = if b == 0.0 then Nothing else Just (a / b)
calc _   _ _ = Nothing

main :: IO ()
main = do
  let nums = [9, 2, 7, 4, 1]
  print (answer, fib 8, isPrime 29, isPalindrome "radar", factorial 6)
  print (reverseStr "hello", binToDec "101010", sortNums nums, gcdVal 84 30)
  print (guessCheck 42 42, minMax nums, charFreq "syntax42", cToF 100.0, evenOrOdd 42, calc '*' 6.0 7.0)
