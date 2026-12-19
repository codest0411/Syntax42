// Syntax42 - Io

multiply := method(a, b, a * b)

fibonacci := method(n,
    a := 0
    b := 1
    out := list()
    for(i, 1, n,
        out append(a)
        next := a + b
        a = b
        b = next
    )
    out
)

isPrime := method(n,
    if(n < 2, return false)
    limit := n sqrt floor
    for(d, 2, limit,
        if(n % d == 0, return false)
    )
    true
)

revStr := method(s, s asMutable reverse)

isPalindrome := method(s,
    lower := s asLowercase
    lower == revStr(lower)
)

factorial := method(n,
    res := 1
    for(i, 2, n, res = res * i)
    res
)

binToDec := method(bits,
    acc := 0
    bits foreach(i, ch, acc = acc * 2 + (ch - 48))
    acc
)

sortList := method(xs,
    arr := xs clone
    for(i, 1, arr size - 1,
        key := arr at(i)
        j := i - 1
        while(j >= 0 and arr at(j) > key,
            arr atPut(j + 1, arr at(j))
            j = j - 1
        )
        arr atPut(j + 1, key)
    )
    arr
)

gcd := method(a, b,
    while(b != 0,
        t := a % b
        a = b
        b = t
    )
    a
)

guessCheck := method(target, guess,
    if(guess < target, "higher", if(guess > target, "lower", "correct"))
)

minMax := method(xs, list(xs min, xs max))

charFreq := method(s,
    counts := Map clone
    s foreach(i, code,
        ch := code asCharacter
        prev := counts at(ch)
        counts atPut(ch, if(prev == nil, 1, prev + 1))
    )
    counts
)

cToF := method(c, c * 9 / 5 + 32)
fToC := method(f, (f - 32) * 5 / 9)

evenOrOdd := method(n, if(n % 2 == 0, "even", "odd"))

calc := method(a, op, b,
    if(op == "+", return a + b)
    if(op == "-", return a - b)
    if(op == "*", return a * b)
    if(op == "/", return if(b == 0, nil, a / b))
    nil
)

writeln("1) 6*7 = ", multiply(6, 7))
writeln("2) fib(7) = ", fibonacci(7))
writeln("3) prime(17) = ", isPrime(17))
writeln("4) palin(racecar) = ", isPalindrome("racecar"))
writeln("5) fact(6) = ", factorial(6))
writeln("6) rev(syntax) = ", revStr("syntax"))
writeln("7) bin(101010) = ", binToDec("101010"))
writeln("8) sort = ", sortList(list(5, 1, 4, 2, 8)))
writeln("9) gcd(42,18) = ", gcd(42, 18))
writeln("10) guess(42,30) = ", guessCheck(42, 30))
writeln("11) minmax = ", minMax(list(9, 2, 7, 4)))
writeln("12) freq(banana) = ", charFreq("banana") keys)
writeln("13) 100C->F = ", cToF(100), ", 212F->C = ", fToC(212))
writeln("14) 42 is ", evenOrOdd(42))
writeln("15) calc(6,*,7) = ", calc(6, "*", 7))
