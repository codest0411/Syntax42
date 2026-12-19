module Main where

import Prelude
import Data.Array (foldl, foldr, length, range, sort, head, last)
import Data.Int (even)
import Data.Map as Map
import Data.Maybe (fromMaybe)
import Data.String (Pattern(..), split)
import Data.String.CodeUnits (fromCharArray, toCharArray)
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log)

fib :: Int -> Int
fib n = go n 0 1
  where
  go 0 a _ = a
  go k a b = go (k - 1) b (a + b)

isPrime :: Int -> Boolean
isPrime n
  | n < 2 = false
  | n == 2 = true
  | otherwise = go 2
  where
  go d
    | d * d > n = true
    | mod n d == 0 = false
    | otherwise = go (d + 1)

reverseStr :: String -> String
reverseStr = fromCharArray <<< foldl (flip (:)) [] <<< toCharArray

isPalindrome :: String -> Boolean
isPalindrome s = s == reverseStr s

factorial :: Int -> Int
factorial n = foldl (*) 1 (range 1 n)

binToDec :: String -> Int
binToDec = foldl (\acc c -> acc * 2 + if c == '1' then 1 else 0) 0 <<< toCharArray

gcd' :: Int -> Int -> Int
gcd' a 0 = a
gcd' a b = gcd' b (mod a b)

guessCheck :: Int -> Int -> String
guessCheck g t
  | g < t = "higher"
  | g > t = "lower"
  | otherwise = "correct"

minMax :: Array Int -> Tuple Int Int
minMax xs =
  let s = sort xs
  in Tuple (fromMaybe 0 (head s)) (fromMaybe 0 (last s))

charFreq :: String -> Map.Map String Int
charFreq s =
  foldr (\c m -> Map.insertWith (+) c 1 m) Map.empty (split (Pattern "") s)

cToF :: Number -> Number
cToF c = c * 9.0 / 5.0 + 32.0

fToC :: Number -> Number
fToC f = (f - 32.0) * 5.0 / 9.0

evenOrOdd :: Int -> String
evenOrOdd n = if even n then "even" else "odd"

calc :: Number -> Number -> String -> Number
calc a b op = case op of
  "+" -> a + b
  "-" -> a - b
  "*" -> a * b
  "/" -> if b /= 0.0 then a / b else 0.0
  _ -> 0.0

main :: Effect Unit
main = do
  let nums = [9, 2, 7, 4, 1]
      Tuple lo hi = minMax nums
      freq = charFreq "syntax42"
  log $ "score=" <> show (6 * 7) <> " fib=" <> show (fib 10) <> " prime=" <> show (isPrime 29)
  log $ "pal=" <> show (isPalindrome "radar") <> " fact=" <> show (factorial 6) <> " rev=" <> reverseStr "purescript"
  log $ "bin=" <> show (binToDec "101010") <> " sorted=" <> show (sort nums) <> " gcd=" <> show (gcd' 48 18)
  log $ "guess=" <> guessCheck 40 42 <> " min=" <> show lo <> " max=" <> show hi <> " len=" <> show (length nums)
  log $ "freq=" <> show (Map.lookup "4" freq) <> " c2f=" <> show (cToF 100.0) <> " f2c=" <> show (fToC 212.0)
  log $ "parity=" <> evenOrOdd 42 <> " calc=" <> show (calc 21.0 2.0 "*")
