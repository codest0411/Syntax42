#Requires AutoHotkey v2.0

Answer42() => 6 * 7

Fibonacci(count) {
    seq := []
    a := 0, b := 1
    Loop count {
        seq.Push(a)
        nxt := a + b
        a := b
        b := nxt
    }
    return seq
}

IsPrime(n) {
    if n < 2
        return false
    d := 2
    while d * d <= n {
        if Mod(n, d) = 0
            return false
        d++
    }
    return true
}

ReverseString(text) {
    out := ""
    Loop StrLen(text)
        out := SubStr(text, A_Index, 1) . out
    return out
}

IsPalindrome(text) {
    low := StrLower(text)
    return low == ReverseString(low)
}

Factorial(n) {
    acc := 1
    Loop n - 1
        acc *= A_Index + 1
    return acc
}

BinToDec(bits) {
    val := 0
    Loop Parse bits
        val := val * 2 + (A_LoopField = "1" ? 1 : 0)
    return val
}

SortNumbers(items) {
    arr := items.Clone()
    n := arr.Length
    Loop n - 1 {
        i := A_Index
        Loop n - i {
            j := A_Index
            if arr[j] > arr[j + 1] {
                tmp := arr[j], arr[j] := arr[j + 1], arr[j + 1] := tmp
            }
        }
    }
    return arr
}

Gcd(a, b) {
    while b != 0 {
        t := Mod(a, b), a := b, b := t
    }
    return a
}

GuessCheck(guess, target) => guess < target ? "higher" : guess > target ? "lower" : "correct"

MinMax(items) {
    lo := items[1], hi := items[1]
    for v in items {
        if v < lo
            lo := v
        if v > hi
            hi := v
    }
    return {min: lo, max: hi}
}

CharFrequency(text) {
    counts := Map()
    Loop Parse text
        counts[A_LoopField] := counts.Get(A_LoopField, 0) + 1
    return counts
}

CToF(c) => (c * 9 / 5) + 32
EvenOrOdd(n) => Mod(n, 2) = 0 ? "even" : "odd"

Calculate(a, b, op) {
    switch op {
        case "+": return a + b
        case "-": return a - b
        case "*": return a * b
        case "/": return b != 0 ? a / b : 0
    }
    throw ValueError("Unsupported operator", -1, op)
}

OutputDebug("42=" Answer42() " Fib(8)=" Fibonacci(8)[8] " Prime(17)=" IsPrime(17))
