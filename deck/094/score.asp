<%
Option Explicit

Function Answer()
    Answer = 6 * 7
End Function

Function Fib(n)
    Dim seq(), a, b, i, t
    ReDim seq(n - 1)
    a = 0 : b = 1
    For i = 0 To n - 1
        seq(i) = a
        t = a + b : a = b : b = t
    Next
    Fib = Join(seq, ",")
End Function

Function IsPrime(n)
    Dim d
    If n < 2 Then IsPrime = False : Exit Function
    d = 2
    Do While d * d <= n
        If n Mod d = 0 Then IsPrime = False : Exit Function
        d = d + 1
    Loop
    IsPrime = True
End Function

Function ReverseStr(s)
    ReverseStr = StrReverse(s)
End Function

Function IsPalindrome(s)
    IsPalindrome = (s = StrReverse(s))
End Function

Function Factorial(n)
    Dim acc, i
    acc = 1
    For i = 2 To n : acc = acc * i : Next
    Factorial = acc
End Function

Function BinToDec(bits)
    Dim v, i
    v = 0
    For i = 1 To Len(bits)
        v = v * 2 + CLng(Mid(bits, i, 1))
    Next
    BinToDec = v
End Function

Function SortArray(arr)
    Dim i, j, tmp
    For i = 0 To UBound(arr) - 1
        For j = i + 1 To UBound(arr)
            If arr(j) < arr(i) Then
                tmp = arr(i) : arr(i) = arr(j) : arr(j) = tmp
            End If
        Next
    Next
    SortArray = Join(arr, ",")
End Function

Function Gcd(a, b)
    Dim t
    Do While b <> 0 : t = a Mod b : a = b : b = t : Loop
    Gcd = a
End Function

Function GuessCheck(target, g)
    If g < target Then
        GuessCheck = "higher"
    ElseIf g > target Then
        GuessCheck = "lower"
    Else
        GuessCheck = "correct"
    End If
End Function

Function MinMax(arr)
    Dim mn, mx, x
    mn = arr(0) : mx = arr(0)
    For Each x In arr
        If x < mn Then mn = x
        If x > mx Then mx = x
    Next
    MinMax = mn & ".." & mx
End Function

Function CharFreq(s)
    Dim d, i, ch
    Set d = CreateObject("Scripting.Dictionary")
    For i = 1 To Len(s)
        ch = Mid(s, i, 1)
        If d.Exists(ch) Then d(ch) = d(ch) + 1 Else d.Add ch, 1
    Next
    Set CharFreq = d
End Function

Function CToF(c) : CToF = c * 9 / 5 + 32 : End Function
Function FToC(f) : FToC = (f - 32) * 5 / 9 : End Function
Function EvenOrOdd(n) : EvenOrOdd = IIf(n Mod 2 = 0, "even", "odd") : End Function

Function Calc(op, a, b)
    Select Case op
        Case "+" : Calc = a + b
        Case "-" : Calc = a - b
        Case "*" : Calc = a * b
        Case "/" : If b <> 0 Then Calc = a / b Else Calc = 0
    End Select
End Function

Dim nums
nums = Array(9, 2, 7, 4, 1)
Response.Write "42=" & Answer() & " fib=" & Fib(7) & " prime=" & IsPrime(29) & "<br>"
Response.Write "pal=" & IsPalindrome("radar") & " fact=" & Factorial(6) & " bin=" & BinToDec("101010") & "<br>"
Response.Write "minmax=" & MinMax(nums) & " sort=" & SortArray(nums) & " gcd=" & Gcd(84, 30) & "<br>"
Response.Write "guess=" & GuessCheck(42, 42) & " f=" & CToF(100) & " calc=" & Calc("*", 6, 7)
%>
