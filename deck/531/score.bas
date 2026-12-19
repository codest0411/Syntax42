Option Explicit

Public Function Answer() As Long
    Answer = 6 * 7
End Function

Public Function Fibonacci(ByVal n As Long) As Variant
    Dim seq() As Long, i As Long
    ReDim seq(0 To n - 1)
    For i = 0 To n - 1
        If i < 2 Then seq(i) = i Else seq(i) = seq(i - 1) + seq(i - 2)
    Next i
    Fibonacci = seq
End Function

Public Function IsPrime(ByVal n As Long) As Boolean
    Dim d As Long
    If n < 2 Then Exit Function
    For d = 2 To Int(Sqr(n))
        If n Mod d = 0 Then Exit Function
    Next d
    IsPrime = True
End Function

Public Function ReverseText(ByVal s As String) As String
    Dim i As Long, outStr As String
    For i = Len(s) To 1 Step -1
        outStr = outStr & Mid$(s, i, 1)
    Next i
    ReverseText = outStr
End Function

Public Function IsPalindrome(ByVal s As String) As Boolean
    IsPalindrome = (LCase$(s) = LCase$(ReverseText(s)))
End Function

Public Function Factorial(ByVal n As Long) As Double
    Dim i As Long, acc As Double
    acc = 1
    For i = 2 To n: acc = acc * i: Next i
    Factorial = acc
End Function

Public Function BinToDec(ByVal bits As String) As Long
    Dim i As Long, valOut As Long
    For i = 1 To Len(bits)
        valOut = valOut * 2 + IIf(Mid$(bits, i, 1) = "1", 1, 0)
    Next i
    BinToDec = valOut
End Function

Public Sub SortArray(ByRef arr() As Long)
    Dim i As Long, j As Long, tmp As Long
    For i = LBound(arr) To UBound(arr)
        For j = i + 1 To UBound(arr)
            If arr(j) < arr(i) Then tmp = arr(i): arr(i) = arr(j): arr(j) = tmp
        Next j
    Next i
End Sub

Public Function Gcd(ByVal a As Long, ByVal b As Long) As Long
    Dim t As Long
    a = Abs(a): b = Abs(b)
    Do While b <> 0: t = a Mod b: a = b: b = t: Loop
    Gcd = a
End Function

Public Function GuessCheck(ByVal secret As Long, ByVal guess As Long) As String
    If guess < secret Then
        GuessCheck = "higher"
    ElseIf guess > secret Then
        GuessCheck = "lower"
    Else
        GuessCheck = "correct"
    End If
End Function

Public Sub MinMax(ByRef arr() As Long, ByRef lo As Long, ByRef hi As Long)
    Dim i As Long
    lo = arr(LBound(arr)): hi = lo
    For i = LBound(arr) + 1 To UBound(arr)
        If arr(i) < lo Then lo = arr(i)
        If arr(i) > hi Then hi = arr(i)
    Next i
End Sub

Public Function CharFrequency(ByVal s As String) As String
    Dim counts(0 To 255) As Long, i As Long, outStr As String
    For i = 1 To Len(s)
        counts(Asc(Mid$(s, i, 1))) = counts(Asc(Mid$(s, i, 1))) + 1
    Next i
    For i = 0 To 255
        If counts(i) > 0 Then outStr = outStr & Chr$(i) & ":" & counts(i) & " "
    Next i
    CharFrequency = Trim$(outStr)
End Function

Public Function CToF(ByVal c As Double) As Double
    CToF = c * 9# / 5# + 32#
End Function

Public Function FToC(ByVal f As Double) As Double
    FToC = (f - 32#) * 5# / 9#
End Function

Public Function EvenOrOdd(ByVal n As Long) As String
    EvenOrOdd = IIf(n Mod 2 = 0, "even", "odd")
End Function

Public Function Calc(ByVal a As Double, ByVal b As Double, ByVal op As String) As Double
    Select Case op
        Case "+": Calc = a + b
        Case "-": Calc = a - b
        Case "*": Calc = a * b
        Case "/": If b <> 0 Then Calc = a / b
    End Select
End Function
