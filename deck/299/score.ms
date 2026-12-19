-- Syntax42 - MAXScript

fn multiply a b = a * b

fn fibonacci n = (
    local out = #()
    local a = 0
    local b = 1
    for i = 1 to n do (
        append out a
        local nxt = a + b
        a = b
        b = nxt
    )
    out
)

fn isPrime n = (
    if n < 2 do return false
    local d = 2
    while d * d <= n do (
        if (mod n d) == 0 do return false
        d += 1
    )
    true
)

fn revStr s = (
    local out = ""
    for i = s.count to 1 by -1 do out += s[i]
    out
)

fn isPalindrome s = (
    local lower = toLower s
    lower == (revStr lower)
)

fn factorial n = (
    local res = 1
    for i = 2 to n do res *= i
    res
)

fn binToDec bits = (
    local acc = 0
    for i = 1 to bits.count do (
        acc = acc * 2 + (if bits[i] == "1" then 1 else 0)
    )
    acc
)

fn sortNums xs = (
    local arr = deepCopy xs
    for i = 2 to arr.count do (
        local key = arr[i]
        local j = i - 1
        while j >= 1 and arr[j] > key do (
            arr[j + 1] = arr[j]
            j -= 1
        )
        arr[j + 1] = key
    )
    arr
)

fn gcdEuclid a b = (
    while b != 0 do (
        local t = mod a b
        a = b
        b = t
    )
    a
)

fn guessCheck target guess = (
    if guess < target then "higher"
    else if guess > target then "lower"
    else "correct"
)

fn minMax xs = #(amin xs, amax xs)

fn charFreq s = (
    local keys = #()
    local vals = #()
    for i = 1 to s.count do (
        local ch = s[i]
        local idx = findItem keys ch
        if idx == 0 then (
            append keys ch
            append vals 1
        ) else (
            vals[idx] += 1
        )
    )
    #(keys, vals)
)

fn cToF c = c * 9.0 / 5.0 + 32.0
fn fToC f = (f - 32.0) * 5.0 / 9.0
fn evenOrOdd n = if (mod n 2) == 0 then "even" else "odd"

fn calc a op b = (
    case op of (
        "+": a + b
        "-": a - b
        "*": a * b
        "/": if b == 0.0 then undefined else a / b
        default: undefined
    )
)

format "mul=% fib=% prime=% pal=% fact=%\n" (multiply 6 7) (fibonacci 7) (isPrime 17) (isPalindrome "racecar") (factorial 6)
format "rev=% bin=% sort=% gcd=% guess=%\n" (revStr "syntax") (binToDec "101010") (sortNums #(5, 1, 4, 2, 8)) (gcdEuclid 42 18) (guessCheck 42 30)
format "minmax=% temp=%/% parity=% calc=%\n" (minMax #(9, 2, 7, 4)) (cToF 100) (fToC 212) (evenOrOdd 42) (calc 6 "*" 7)
