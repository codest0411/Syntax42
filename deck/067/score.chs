module Syntax42 where

import Data.Char (toLower)
import Data.List (foldl', group, sort)
import Foreign.C.Types

#include "syntax42.h"

{#enum CalcOp {underscoreToCase} deriving (Eq, Show)#}

{#fun pure answer42 as ffiAnswer42 {} -> `Int' #}
{#fun pure gcd_native as ffiGcd {`Int', `Int'} -> `Int' #}

answer42 :: Int
answer42 = 6 * 7

fibonacci :: Int -> [Int]
fibonacci n = take n fibs
  where fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

isPrime :: Int -> Bool
isPrime n = n >= 2 && all (\d -> n `mod` d /= 0) (takeWhile (\d -> d * d <= n) [2..])

reverseStr :: String -> String
reverseStr = reverse

isPalindrome :: String -> Bool
isPalindrome s = let low = map toLower s in low == reverse low

factorial :: Int -> Integer
factorial n = product [1..fromIntegral n]

binToDec :: String -> Int
binToDec = foldl' (\acc b -> acc * 2 + if b == '1' then 1 else 0) 0

sortNums :: [Int] -> [Int]
sortNums = sort

gcdVal :: Int -> Int -> Int
gcdVal a 0 = abs a
gcdVal a b = gcdVal b (a `mod` b)

guessCheck :: Int -> Int -> String
guessCheck guess target
  | guess < target = "higher"
  | guess > target = "lower"
  | otherwise      = "correct"

minMax :: [Int] -> (Int, Int)
minMax xs = (minimum xs, maximum xs)

charFreq :: String -> [(Char, Int)]
charFreq s = map (\g -> (head g, length g)) (group (sort s))

cToF :: Double -> Double
cToF c = (c * 9.0 / 5.0) + 32.0

evenOrOdd :: Int -> String
evenOrOdd n = if even n then "even" else "odd"

calc :: Double -> Double -> Char -> Double
calc a b '+' = a + b
calc a b '-' = a - b
calc a b '*' = a * b
calc a b '/' = if b /= 0 then a / b else 0
calc _ _ _   = 0
