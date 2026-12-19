#include <Array.au3>

Func Answer42()
    Return 6 * 7
EndFunc

Func Fibonacci($count)
    Local $seq[$count]
    Local $a = 0, $b = 1
    For $i = 0 To $count - 1
        $seq[$i] = $a
        Local $next = $a + $b
        $a = $b
        $b = $next
    Next
    Return $seq
EndFunc

Func IsPrime($n)
    If $n < 2 Then Return False
    Local $d = 2
    While $d * $d <= $n
        If Mod($n, $d) = 0 Then Return False
        $d += 1
    WEnd
    Return True
EndFunc

Func ReverseStr($text)
    Local $out = ""
    For $i = StringLen($text) To 1 Step -1
        $out &= StringMid($text, $i, 1)
    Next
    Return $out
EndFunc

Func IsPalindrome($text)
    Local $low = StringLower($text)
    Return $low == ReverseStr($low)
EndFunc

Func Factorial($n)
    Local $acc = 1
    For $i = 2 To $n
        $acc *= $i
    Next
    Return $acc
EndFunc

Func BinToDec($bits)
    Local $val = 0
    For $i = 1 To StringLen($bits)
        $val = $val * 2 + (StringMid($bits, $i, 1) = "1" ? 1 : 0)
    Next
    Return $val
EndFunc

Func SortNumbers($arr)
    Local $copy = $arr
    _ArraySort($copy)
    Return $copy
EndFunc

Func Gcd($a, $b)
    While $b <> 0
        Local $t = Mod($a, $b)
        $a = $b
        $b = $t
    WEnd
    Return $a
EndFunc

Func GuessCheck($guess, $target)
    If $guess < $target Then Return "higher"
    If $guess > $target Then Return "lower"
    Return "correct"
EndFunc

Func MinMax($arr)
    Local $lo = $arr[0], $hi = $arr[0]
    For $v In $arr
        If $v < $lo Then $lo = $v
        If $v > $hi Then $hi = $v
    Next
    Local $res[2] = [$lo, $hi]
    Return $res
EndFunc

Func CharFreq($text)
    Local $counts = ObjCreate("Scripting.Dictionary")
    For $i = 1 To StringLen($text)
        Local $ch = StringMid($text, $i, 1)
        $counts.Item($ch) = $counts.Exists($ch) ? $counts.Item($ch) + 1 : 1
    Next
    Return $counts
EndFunc

Func CToF($c)
    Return ($c * 9 / 5) + 32
EndFunc

Func EvenOrOdd($n)
    Return Mod($n, 2) = 0 ? "even" : "odd"
EndFunc

Func Calculate($a, $b, $op)
    Switch $op
        Case "+"
            Return $a + $b
        Case "-"
            Return $a - $b
        Case "*"
            Return $a * $b
        Case "/"
            Return $b <> 0 ? $a / $b : 0
    EndSwitch
    Return 0
EndFunc

ConsoleWrite("42=" & Answer42() & " Fact(6)=" & Factorial(6) & " Bin=" & BinToDec("101010") & @CRLF)
