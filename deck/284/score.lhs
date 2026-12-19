# Syntax42 in Literate Haskell

Bird-style Literate Haskell implementation of all 15 Syntax42 challenges.

> module Main where
>
> import Data.Char (toLower)
> import Data.List (foldl', group, sort)

1. Multiplication and Fibonacci sequence:

> multiply :: Int -> Int -> Int
> multiply a b = a * b
>
> fibonacci :: Int -> [Int]
> fibonacci n = take n fibs
>   where fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

2. Primality, Palindrome, Factorial, String Reversal, Binary-to-Decimal:

> isPrime :: Int -> Bool
> isPrime n
>   | n < 2     = False
>   | otherwise = all (\d -> n `mod` d /= 0) (takeWhile (\d -> d * d <= n) [2..])
>
> revStr :: String -> String
> revStr = reverse
>
> isPalindrome :: String -> Bool
> isPalindrome s = lower == reverse lower
>   where lower = map toLower s
>
> factorial :: Integer -> Integer
> factorial n = product [1..n]
>
> binToDec :: String -> Int
> binToDec = foldl' (\acc ch -> acc * 2 + if ch == '1' then 1 else 0) 0

3. Insertion Sort, Euclid GCD, Number Guessing, Min/Max, Frequency, Temp, Parity, Calc:

> insertOrd :: Ord a => a -> [a] -> [a]
> insertOrd x [] = [x]
> insertOrd x (y:ys)
>   | x <= y    = x : y : ys
>   | otherwise = y : insertOrd x ys
>
> sortNums :: Ord a => [a] -> [a]
> sortNums = foldr insertOrd []
>
> gcdEuclid :: Int -> Int -> Int
> gcdEuclid a 0 = abs a
> gcdEuclid a b = gcdEuclid b (a `mod` b)
>
> guessCheck :: Int -> Int -> String
> guessCheck target g
>   | g < target = "higher"
>   | g > target = "lower"
>   | otherwise  = "correct"
>
> minMax :: Ord a => [a] -> (a, a)
> minMax xs = (minimum xs, maximum xs)
>
> charFreq :: String -> [(Char, Int)]
> charFreq s = [(head g, length g) | g <- group (sort s)]
>
> cToF, fToC :: Double -> Double
> cToF c = c * 9 / 5 + 32
> fToC f = (f - 32) * 5 / 9
>
> evenOrOdd :: Int -> String
> evenOrOdd n = if even n then "even" else "odd"
>
> calc :: Double -> Char -> Double -> Maybe Double
> calc a op b = case op of
>   '+' -> Just (a + b)
>   '-' -> Just (a - b)
>   '*' -> Just (a * b)
>   '/' -> if b == 0 then Nothing else Just (a / b)
>   _   -> Nothing
>
> main :: IO ()
> main = do
>   print (multiply 6 7, fibonacci 7, isPrime 17, isPalindrome "racecar", factorial 6)
>   print (revStr "syntax", binToDec "101010", sortNums [5, 1, 4, 2, 8], gcdEuclid 42 18)
>   print (guessCheck 42 30, minMax [9, 2, 7, 4], charFreq "banana")
>   print (cToF 100, fToC 212, evenOrOdd 42, calc 6 '*' 7)
