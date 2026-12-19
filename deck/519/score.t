const SCORE : int := 6 * 7

fcn isPrime (n : int) : boolean
    if n < 2 then
        result false
    end if
    var d : int := 2
    loop
        exit when d * d > n
        if n mod d = 0 then
            result false
        end if
        d += 1
    end loop
    result true
end isPrime

fcn reverseStr (s : string) : string
    var out : string := ""
    for decreasing i : length (s) .. 1
        out += s (i)
    end for
    result out
end reverseStr

fcn isPalindrome (s : string) : boolean
    result s = reverseStr (s)
end isPalindrome

fcn factorial (n : int) : int
    var acc : int := 1
    for i : 2 .. n
        acc *= i
    end for
    result acc
end factorial

fcn binToDec (bits : string) : int
    var acc : int := 0
    for i : 1 .. length (bits)
        acc := acc * 2
        if bits (i) = "1" then
            acc += 1
        end if
    end for
    result acc
end binToDec

fcn gcd (a0, b0 : int) : int
    var a : int := a0
    var b : int := b0
    loop
        exit when b = 0
        var t : int := a mod b
        a := b
        b := t
    end loop
    result a
end gcd

fcn guessCheck (guess, secret : int) : string
    if guess < secret then
        result "higher"
    elsif guess > secret then
        result "lower"
    else
        result "correct"
    end if
end guessCheck

fcn cToF (c : real) : real
    result c * 9.0 / 5.0 + 32.0
end cToF

fcn evenOrOdd (n : int) : string
    if n mod 2 = 0 then
        result "even"
    end if
    result "odd"
end evenOrOdd

fcn calc (a : real, op : string, b : real) : real
    case op of
        label "+" : result a + b
        label "-" : result a - b
        label "*" : result a * b
        label "/" : if b not= 0 then result a / b end if
    end case
    result 0.0
end calc

var nums : array 1 .. 6 of int := init (5, 1, 9, 3, 7, 2)
for i : 2 .. 6
    var key := nums (i)
    var j := i - 1
    loop
        exit when j < 1 or nums (j) <= key
        nums (j + 1) := nums (j)
        j -= 1
    end loop
    nums (j + 1) := key
end for

var fibA : int := 0
var fibB : int := 1
for i : 1 .. 7
    var nxt := fibA + fibB
    fibA := fibB
    fibB := nxt
end for

put "score=", SCORE, " fib7=", fibA, " prime=", isPrime (29), " pal=", isPalindrome ("racecar")
put "fact=", factorial (6), " rev=", reverseStr ("syntax42"), " bin=", binToDec ("101010")
put "minmax=", nums (1), "/", nums (6), " gcd=", gcd (42, 30), " guess=", guessCheck (35, SCORE)
put "tempF=", cToF (100.0), " parity=", evenOrOdd (42), " calc=", calc (84.0, "/", 2.0)
