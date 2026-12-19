sub Main()
    nums = [42, 7, 19, 3, 25]
    mm = MinMax(nums)
    sorted = SortNumbers(nums)
    print "42=" ; Answer42() ; " Fib(8)=" ; Fibonacci(8)[7] ; " Prime(17)=" ; IsPrime(17)
    print "Pal=" ; IsPalindrome("Racecar") ; " Fact(6)=" ; Factorial(6) ; " Bin=" ; BinToDec("101010")
    print "GCD=" ; Gcd(42, 30) ; " Guess=" ; GuessCheck(30, 42) ; " Min=" ; mm.min ; " Max=" ; mm.max
    print "25C=" ; CToF(25) ; " Parity=" ; EvenOrOdd(42) ; " Calc=" ; Calculate(6, 7, "*")
end sub

function Answer42() as Integer
    return 6 * 7
end function

function Fibonacci(count as Integer) as Object
    seq = CreateObject("roArray", count, true)
    a = 0 : b = 1
    for i = 0 to count - 1
        seq.Push(a)
        nxt = a + b : a = b : b = nxt
    end for
    return seq
end function

function IsPrime(n as Integer) as Boolean
    if n < 2 then return false
    d = 2
    while d * d <= n
        if n mod d = 0 then return false
        d = d + 1
    end while
    return true
end function

function ReverseStr(text as String) as String
    out = ""
    for i = Len(text) to 1 step -1
        out = out + Mid(text, i, 1)
    end for
    return out
end function

function IsPalindrome(text as String) as Boolean
    low = LCase(text)
    return low = ReverseStr(low)
end function

function Factorial(n as Integer) as Integer
    acc = 1
    for i = 2 to n : acc = acc * i : end for
    return acc
end function

function BinToDec(bits as String) as Integer
    val = 0
    for i = 1 to Len(bits)
        val = val * 2
        if Mid(bits, i, 1) = "1" then val = val + 1
    end for
    return val
end function

function SortNumbers(items as Object) as Object
    copy = CreateObject("roArray", items.Count(), true)
    copy.Append(items)
    copy.Sort()
    return copy
end function

function Gcd(a as Integer, b as Integer) as Integer
    while b <> 0
        t = a mod b : a = b : b = t
    end while
    return a
end function

function GuessCheck(guess as Integer, target as Integer) as String
    if guess < target then return "higher"
    if guess > target then return "lower"
    return "correct"
end function

function MinMax(items as Object) as Object
    lo = items[0] : hi = items[0]
    for each v in items
        if v < lo then lo = v
        if v > hi then hi = v
    end for
    return { min: lo, max: hi }
end function

function CharFreq(text as String) as Object
    counts = CreateObject("roAssociativeArray")
    for i = 1 to Len(text)
        ch = Mid(text, i, 1)
        if counts.DoesExist(ch) then counts[ch] = counts[ch] + 1 else counts[ch] = 1
    end for
    return counts
end function

function CToF(c as Float) as Float
    return (c * 9.0 / 5.0) + 32.0
end function

function EvenOrOdd(n as Integer) as String
    if n mod 2 = 0 then return "even"
    return "odd"
end function

function Calculate(a as Float, b as Float, op as String) as Dynamic
    if op = "+" then return a + b
    if op = "-" then return a - b
    if op = "*" then return a * b
    if op = "/" and b <> 0 then return a / b
    return invalid
end function
