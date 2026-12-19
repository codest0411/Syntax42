Option Explicit

Function Answer()
    Answer = 6 * 7
End Function

Function Fibonacci(n)
    Dim seq(), i
    ReDim seq(n - 1)
    For i = 0 To n - 1
        If i < 2 Then seq(i) = i Else seq(i) = seq(i - 1) + seq(i - 2)
    Next
    Fibonacci = seq
End Function

Function IsPrime(n)
    Dim d
    If n < 2 Then IsPrime = False: Exit Function
    d = 2
    Do While d * d <= n
        If n Mod d = 0 Then IsPrime = False: Exit Function
        d = d + 1
    Loop
    IsPrime = True
End Function

Function ReverseStr(s)
    Dim i, res
    res = ""
    For i = Len(s) To 1 Step -1
        res = res & Mid(s, i, 1)
    Next
    ReverseStr = res
End Function

Function IsPalindrome(s)
    IsPalindrome = (LCase(s) = LCase(ReverseStr(s)))
End Function

Function Factorial(n)
    Dim i, acc
    acc = 1
    For i = 2 To n: acc = acc * i: Next
    Factorial = acc
End Function

Function BinToDec(bits)
    Dim i, v
    v = 0
    For i = 1 To Len(bits)
        v = v * 2 + CLng(Mid(bits, i, 1))
    Next
    BinToDec = v
End Function

Function SortArray(arr)
    Dim i, j, tmp
    For i = 0 To UBound(arr)
        For j = i + 1 To UBound(arr)
            If arr(j) < arr(i) Then tmp = arr(i): arr(i) = arr(j): arr(j) = tmp
        Next
    Next
    SortArray = arr
End Function

Function Gcd(a, b)
    Dim t
    a = Abs(a): b = Abs(b)
    Do While b <> 0: t = a Mod b: a = b: b = t: Loop
    Gcd = a
End Function

Function GuessCheck(secret, guess)
    If guess < secret Then
        GuessCheck = "higher"
    ElseIf guess > secret Then
        GuessCheck = "lower"
    Else
        GuessCheck = "correct"
    End If
End Function

Function MinMax(arr)
    Dim i, lo, hi
    lo = arr(0): hi = arr(0)
    For i = 1 To UBound(arr)
        If arr(i) < lo Then lo = arr(i)
        If arr(i) > hi Then hi = arr(i)
    Next
    MinMax = Array(lo, hi)
End Function

Function CharFrequency(s)
    Dim dict, i, ch
    Set dict = CreateObject("Scripting.Dictionary")
    For i = 1 To Len(s)
        ch = Mid(s, i, 1)
        If dict.Exists(ch) Then dict(ch) = dict(ch) + 1 Else dict.Add ch, 1
    Next
    Set CharFrequency = dict
End Function

Function CToF(c): CToF = c * 9 / 5 + 32: End Function
Function FToC(f): FToC = (f - 32) * 5 / 9: End Function
Function EvenOrOdd(n): If n Mod 2 = 0 Then EvenOrOdd = "even" Else EvenOrOdd = "odd": End If: End Function

Function Calc(a, b, op)
    Select Case op
        Case "+": Calc = a + b
        Case "-": Calc = a - b
        Case "*": Calc = a * b
        Case "/": If b <> 0 Then Calc = a / b Else Calc = 0
    End Select
End Function

Dim mm, freq
mm = MinMax(Array(9, 2, 7, 4))
Set freq = CharFrequency("syntax")
WScript.Echo Answer() & " | prime=" & IsPrime(29) & " | pal=" & IsPalindrome("radar") & " | bin=" & BinToDec("101010")
WScript.Echo "fact=" & Factorial(5) & " | gcd=" & Gcd(42, 30) & " | guess=" & GuessCheck(42, 30) & " | mm=" & mm(0) & "," & mm(1)
WScript.Echo "c2f=" & CToF(100) & " | parity=" & EvenOrOdd(42) & " | calc=" & Calc(6, 7, "*") & " | s_cnt=" & freq("s")
