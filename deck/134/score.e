def answer() :int { return 6 * 7 }

def fib(n :int) :any {
    var seq := [].diverge()
    var a := 0
    var b := 1
    for _ in 0..!n {
        seq.push(a)
        def next := a + b
        a := b
        b := next
    }
    return seq.snapshot()
}

def isPrime(n :int) :boolean {
    if (n < 2) { return false }
    var d := 2
    while (d * d <= n) {
        if (n % d == 0) { return false }
        d += 1
    }
    return true
}

def reverseStr(s :String) :String {
    var out := ""
    var i := s.size() - 1
    while (i >= 0) { out += s(i, i + 1); i -= 1 }
    return out
}

def isPalindrome(s :String) :boolean { return s == reverseStr(s) }

def factorial(n :int) :int {
    var acc := 1
    for i in 2..n { acc *= i }
    return acc
}

def binToDec(bits :String) :int {
    var val := 0
    for ch in bits { val := val * 2 + (if (ch == '1') { 1 } else { 0 }) }
    return val
}

def sortNums(arr) {
    def copy := arr.diverge()
    copy.sort()
    return copy.snapshot()
}

def gcd(var a :int, var b :int) :int {
    while (b != 0) { def t := a % b; a := b; b := t }
    return a
}

def guessCheck(target :int, g :int) :String {
    return if (g < target) { "higher" } else if (g > target) { "lower" } else { "correct" }
}

def minMax(arr) {
    var mn := arr[0]; var mx := arr[0]
    for v in arr { if (v < mn) { mn := v }; if (v > mx) { mx := v } }
    return [mn, mx]
}

def charFreq(s :String) {
    def freq := [].asMap().diverge()
    for ch in s { freq[ch] := freq.fetch(ch, fn { 0 }) + 1 }
    return freq.snapshot()
}

def cToF(c :float64) :float64 { return c * 9.0 / 5.0 + 32.0 }
def fToC(f :float64) :float64 { return (f - 32.0) * 5.0 / 9.0 }
def evenOrOdd(n :int) :String { return if (n % 2 == 0) { "even" } else { "odd" } }

def calc(op :String, a :float64, b :float64) {
    switch (op) {
        match =="+" { return a + b }
        match =="-" { return a - b }
        match =="*" { return a * b }
        match =="/" { return if (b != 0.0) { a / b } else { null } }
    }
}

def nums := [9, 2, 7, 4, 1]
println(`42=${answer()} fib=${fib(8)} prime=${isPrime(29)} pal=${isPalindrome("radar")}`)
println(`fact=${factorial(6)} rev=${reverseStr("hello")} bin=${binToDec("101010")} sort=${sortNums(nums)}`)
println(`gcd=${gcd(84, 30)} guess=${guessCheck(42, 42)} minmax=${minMax(nums)} freq=${charFreq("syntax42")}`)
println(`f=${cToF(100.0)} c=${fToC(212.0)} parity=${evenOrOdd(42)} calc=${calc("*", 6.0, 7.0)}`)
