module score

import StdEnv

answer :: Int
answer = 6 * 7

fib :: Int -> [Int]
fib n = take n (fibs 0 1)
where
    fibs a b = [a : fibs b (a + b)]

isPrime :: Int -> Bool
isPrime n
    | n < 2     = False
    | otherwise = all (\d -> n rem d <> 0) [2 .. toInt (sqrt (toReal n))]

reverseStr :: String -> String
reverseStr s = toString (reverse (fromString s))

isPalindrome :: String -> Bool
isPalindrome s = s == reverseStr s

factorial :: Int -> Int
factorial n = prod [1..n]

binToDec :: String -> Int
binToDec bits = foldl (\acc c -> acc * 2 + if (c == '1') 1 0) 0 (fromString bits)

sortInts :: [Int] -> [Int]
sortInts []     = []
sortInts [x:xs] = sortInts [y \\ y <- xs | y < x] ++ [x] ++ sortInts [y \\ y <- xs | y >= x]

gcdInt :: Int Int -> Int
gcdInt a 0 = a
gcdInt a b = gcdInt b (a rem b)

guessCheck :: Int Int -> String
guessCheck target g
    | g < target = "higher"
    | g > target = "lower"
    | otherwise  = "correct"

minMax :: [Int] -> (Int, Int)
minMax [x:xs] = foldl (\(mn, mx) v -> (min mn v, max mx v)) (x, x) xs

charFreq :: String -> [(Char, Int)]
charFreq s = [(hd g, length g) \\ g <- group (sort (fromString s))]

cToF :: Real -> Real
cToF c = c * 9.0 / 5.0 + 32.0

fToC :: Real -> Real
fToC f = (f - 32.0) * 5.0 / 9.0

evenOrOdd :: Int -> String
evenOrOdd n = if (n rem 2 == 0) "even" "odd"

calc :: Char Real Real -> Real
calc '+' a b = a + b
calc '-' a b = a - b
calc '*' a b = a * b
calc '/' a b = if (b == 0.0) 0.0 (a / b)

Start = (answer, fib 8, isPrime 29, isPalindrome "radar", factorial 6,
         reverseStr "hello", binToDec "101010", sortInts [9,2,7,4,1],
         gcdInt 84 30, guessCheck 42 42, minMax [9,2,7,4,1],
         charFreq "syntax42", cToF 100.0, fToC 212.0, evenOrOdd 42, calc '*' 6.0 7.0)
