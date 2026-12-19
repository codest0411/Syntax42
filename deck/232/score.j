// Syntax42 - JASS

globals
    integer array gSortArr
    integer array gFibArr
    string array gFreqChars
    integer array gFreqCounts
endglobals

function Multiply takes integer a, integer b returns integer
    return a * b
endfunction

function FillFibonacci takes integer n returns nothing
    local integer i = 0
    local integer a = 0
    local integer b = 1
    local integer nxt
    loop
        exitwhen i >= n
        set gFibArr[i] = a
        set nxt = a + b
        set a = b
        set b = nxt
        set i = i + 1
    endloop
endfunction

function ModInt takes integer a, integer b returns integer
    return a - (a / b) * b
endfunction

function IsPrime takes integer n returns boolean
    local integer d = 2
    if n < 2 then
        return false
    endif
    loop
        exitwhen d * d > n
        if ModInt(n, d) == 0 then
            return false
        endif
        set d = d + 1
    endloop
    return true
endfunction

function ReverseString takes string s returns string
    local integer i = StringLength(s) - 1
    local string out = ""
    loop
        exitwhen i < 0
        set out = out + SubString(s, i, i + 1)
        set i = i - 1
    endloop
    return out
endfunction

function IsPalindrome takes string s returns boolean
    return s == ReverseString(s)
endfunction

function Factorial takes integer n returns integer
    local integer res = 1
    local integer i = 2
    loop
        exitwhen i > n
        set res = res * i
        set i = i + 1
    endloop
    return res
endfunction

function BinToDec takes string bits returns integer
    local integer i = 0
    local integer len = StringLength(bits)
    local integer acc = 0
    loop
        exitwhen i >= len
        set acc = acc * 2
        if SubString(bits, i, i + 1) == "1" then
            set acc = acc + 1
        endif
        set i = i + 1
    endloop
    return acc
endfunction

function SortArray takes integer count returns nothing
    local integer i = 1
    local integer j
    local integer key
    loop
        exitwhen i >= count
        set key = gSortArr[i]
        set j = i - 1
        loop
            exitwhen j < 0
            exitwhen gSortArr[j] <= key
            set gSortArr[j + 1] = gSortArr[j]
            set j = j - 1
        endloop
        set gSortArr[j + 1] = key
        set i = i + 1
    endloop
endfunction

function Gcd takes integer a, integer b returns integer
    local integer t
    loop
        exitwhen b == 0
        set t = ModInt(a, b)
        set a = b
        set b = t
    endloop
    return a
endfunction

function GuessCheck takes integer target, integer guess returns string
    if guess < target then
        return "higher"
    elseif guess > target then
        return "lower"
    endif
    return "correct"
endfunction

function ArrayMinMax takes integer count, boolean findMax returns integer
    local integer best = gSortArr[0]
    local integer i = 1
    loop
        exitwhen i >= count
        if findMax and gSortArr[i] > best then
            set best = gSortArr[i]
        elseif not findMax and gSortArr[i] < best then
            set best = gSortArr[i]
        endif
        set i = i + 1
    endloop
    return best
endfunction

function CharFrequency takes string s returns integer
    local integer i = 0
    local integer j
    local integer len = StringLength(s)
    local integer unique = 0
    local string ch
    local boolean found
    loop
        exitwhen i >= len
        set ch = SubString(s, i, i + 1)
        set found = false
        set j = 0
        loop
            exitwhen j >= unique or found
            if gFreqChars[j] == ch then
                set gFreqCounts[j] = gFreqCounts[j] + 1
                set found = true
            endif
            set j = j + 1
        endloop
        if not found then
            set gFreqChars[unique] = ch
            set gFreqCounts[unique] = 1
            set unique = unique + 1
        endif
        set i = i + 1
    endloop
    return unique
endfunction

function CelsiusToFahrenheit takes real c returns real
    return c * 9.0 / 5.0 + 32.0
endfunction

function FahrenheitToCelsius takes real f returns real
    return (f - 32.0) * 5.0 / 9.0
endfunction

function EvenOrOdd takes integer n returns string
    if ModInt(n, 2) == 0 then
        return "even"
    endif
    return "odd"
endfunction

function Calc takes real a, string op, real b returns real
    if op == "+" then
        return a + b
    elseif op == "-" then
        return a - b
    elseif op == "*" then
        return a * b
    elseif op == "/" and b != 0.0 then
        return a / b
    endif
    return 0.0
endfunction
