module score

function answer() = 6 * 7

function fib(n) {
    local a = 0, b = 1
    for(i: 0 .. n) { local t = a + b; a = b; b = t }
    return a
}

function isPrime(n) {
    if(n < 2) return false
    for(i: 2 .. n) { if(i * i > n) break; if(n % i == 0) return false }
    return true
}

function reverseStr(s) {
    local out = ""
    for(i: #s - 1 .. -1, -1) out ~= s[i .. i + 1]
    return out
}

function isPalindrome(s) = s == reverseStr(s)

function factorial(n) {
    local r = 1
    for(i: 2 .. n + 1) r *= i
    return r
}

function binToDec(bits) {
    local acc = 0
    foreach(c; bits) acc = acc * 2 + (c == "1" ? 1 : 0)
    return acc
}

function sortArray(arr) {
    local a = arr.dup()
    a.sort()
    return a
}

function gcd(a, b) {
    while(b != 0) { local t = a % b; a = b; b = t }
    return a < 0 ? -a : a
}

function guessCheck(secret, guess) =
    guess < secret ? "higher" : (guess > secret ? "lower" : "correct")

function minMax(arr) {
    local mn = arr[0], mx = arr[0]
    foreach(v; arr) { if(v < mn) mn = v; if(v > mx) mx = v }
    return mn, mx
}

function charFreq(s) {
    local counts = {}
    foreach(c; s) counts[c] = (counts[c] or 0) + 1
    return counts
}

function cToF(c) = c * 9.0 / 5.0 + 32.0
function fToC(f) = (f - 32.0) * 5.0 / 9.0
function isEven(n) = (n % 2) == 0

function calc(a, b, op) {
    switch(op) {
        case "+": return a + b
        case "-": return a - b
        case "*": return a * b
        case "/": return b != 0 ? a / b : null
    }
}

local mn, mx = minMax([9, 3, 7, 1, 5])
writeln(answer(), " ", fib(10), " ", isPrime(17), " ", isPalindrome("radar"), " ", factorial(6))
writeln(reverseStr("MiniD"), " ", binToDec("101010"), " ", sortArray([9, 3, 7, 1, 5]), " ", gcd(84, 30))
writeln(guessCheck(42, 40), " ", mn, "/", mx, " ", charFreq("minid"), " ", cToF(25), " ", isEven(42), " ", calc(6, 7, "*"))
