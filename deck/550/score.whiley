import std::ascii

function score() -> (int r)
ensures r == 42:
    return 6 * 7

function fibonacci(int n) -> (int[] seq)
requires n >= 0:
    int[] arr = [0; n]
    int i = 0
    while i < n:
        if i < 2:
            arr[i] = i
        else:
            arr[i] = arr[i - 1] + arr[i - 2]
        i = i + 1
    return arr

function isPrime(int n) -> bool:
    if n < 2:
        return false
    int d = 2
    while d * d <= n:
        if n % d == 0:
            return false
        d = d + 1
    return true

function reverseBytes(byte[] s) -> byte[]:
    byte[] out = [0b; |s|]
    int i = 0
    while i < |s|:
        out[i] = s[|s| - 1 - i]
        i = i + 1
    return out

function isPalindrome(byte[] s) -> bool:
    return s == reverseBytes(s)

function factorial(int n) -> (int r)
requires n >= 0:
    int acc = 1
    int i = 2
    while i <= n:
        acc = acc * i
        i = i + 1
    return acc

function binToDec(ascii::string bits) -> int:
    int val = 0
    int i = 0
    while i < |bits|:
        if bits[i] == '1':
            val = val * 2 + 1
        else:
            val = val * 2
        i = i + 1
    return val

function sortArray(int[] nums) -> int[]:
    int i = 0
    while i < |nums|:
        int j = i + 1
        while j < |nums|:
            if nums[j] < nums[i]:
                int t = nums[i]
                nums[i] = nums[j]
                nums[j] = t
            j = j + 1
        i = i + 1
    return nums

function gcd(int a, int b) -> int:
    while b != 0:
        int t = a % b
        a = b
        b = t
    return a

function guessCheck(int secret, int guess) -> ascii::string:
    if guess < secret:
        return "higher"
    else if guess > secret:
        return "lower"
    else:
        return "correct"

function minMax(int[] nums) -> (int lo, int hi)
requires |nums| > 0:
    lo = nums[0]
    hi = nums[0]
    int i = 1
    while i < |nums|:
        if nums[i] < lo: lo = nums[i]
        if nums[i] > hi: hi = nums[i]
        i = i + 1
    return lo, hi

function charCounts(ascii::string s) -> int[]:
    int[] counts = [0; 256]
    int i = 0
    while i < |s|:
        int code = (int) s[i]
        counts[code] = counts[code] + 1
        i = i + 1
    return counts

function cToF(int c) -> int: return (c * 9) / 5 + 32
function fToC(int f) -> int: return ((f - 32) * 5) / 9
function evenOrOdd(int n) -> ascii::string:
    if n % 2 == 0:
        return "even"
    return "odd"

function calc(int a, int b, ascii::char op) -> int:
    if op == '+': return a + b
    else if op == '-': return a - b
    else if op == '*': return a * b
    else if op == '/' && b != 0: return a / b
    return 0
