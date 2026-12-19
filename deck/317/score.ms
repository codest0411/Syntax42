// Syntax42 suite in MiniScript
answer = function(); return 6 * 7; end function

fib = function(n)
    a = 0; b = 1
    for i in range(1, n)
        t = a + b; a = b; b = t
    end for
    return a
end function

isPrime = function(n)
    if n < 2 then return false
    d = 2
    while d * d <= n
        if n % d == 0 then return false
        d = d + 1
    end while
    return true
end function

reverseStr = function(s)
    chars = s.split(""); chars.reverse
    return chars.join("")
end function

isPalindrome = function(s); return s == reverseStr(s); end function

factorial = function(n)
    r = 1
    if n >= 2 then
        for i in range(2, n); r = r * i; end for
    end if
    return r
end function

binToDec = function(bits)
    acc = 0
    for c in bits.split(""); acc = acc * 2 + val(c); end for
    return acc
end function

sortList = function(xs)
    copy = xs[:]
    copy.sort
    return copy
end function

gcd = function(a, b)
    while b != 0; t = a % b; a = b; b = t; end while
    return abs(a)
end function

guessCheck = function(secret, guess)
    if guess < secret then return "higher"
    if guess > secret then return "lower"
    return "correct"
end function

minMax = function(xs)
    mn = xs[0]; mx = xs[0]
    for x in xs
        if x < mn then mn = x
        if x > mx then mx = x
    end for
    return [mn, mx]
end function

charFreq = function(s)
    freq = {}
    for c in s.split(""); freq[c] = freq.get(c, 0) + 1; end for
    return freq
end function

cToF = function(c); return c * 9 / 5 + 32; end function
fToC = function(f); return (f - 32) * 5 / 9; end function
isEven = function(n); return n % 2 == 0; end function

calc = function(a, b, op)
    if op == "+" then return a + b
    if op == "-" then return a - b
    if op == "*" then return a * b
    if op == "/" and b != 0 then return a / b
    return null
end function

print [answer, fib(10), isPrime(17), isPalindrome("radar"), factorial(6)]
print [reverseStr("MiniScript"), binToDec("101010"), sortList([9, 3, 7, 1, 5]), gcd(84, 30)]
print [guessCheck(42, 40), minMax([9, 3, 7, 1, 5]), charFreq("miniscript"), cToF(25), isEven(42), calc(6, 7, "*")]
