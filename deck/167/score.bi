' FreeBASIC Syntax42 declarations and helpers
#ifndef SYNTAX42_BI
#define SYNTAX42_BI

Const ANSWER_42 As Integer = 6 * 7

Function Fib(ByVal n As Integer) As Integer
    Dim As Integer a = 0, b = 1, i, nxt
    For i = 1 To n
        nxt = a + b: a = b: b = nxt
    Next
    Return a
End Function

Function IsPrime(ByVal n As Integer) As Boolean
    If n < 2 Then Return False
    For d As Integer = 2 To Int(Sqr(n))
        If n Mod d = 0 Then Return False
    Next
    Return True
End Function

Function ReverseStr(ByRef s As String) As String
    Dim As String outStr = ""
    For i As Integer = Len(s) To 1 Step -1
        outStr += Mid(s, i, 1)
    Next
    Return outStr
End Function

Function IsPalindrome(ByRef s As String) As Boolean
    Return s = ReverseStr(s)
End Function

Function Factorial(ByVal n As Integer) As LongInt
    Dim As LongInt acc = 1
    For i As Integer = 2 To n: acc *= i: Next
    Return acc
End Function

Function BinToDec(ByRef bits As String) As Integer
    Dim As Integer acc = 0
    For i As Integer = 1 To Len(bits)
        acc = acc * 2 + IIf(Mid(bits, i, 1) = "1", 1, 0)
    Next
    Return acc
End Function

Sub SortArray(arr() As Integer)
    For i As Integer = LBound(arr) To UBound(arr) - 1
        For j As Integer = i + 1 To UBound(arr)
            If arr(j) < arr(i) Then Swap arr(i), arr(j)
        Next
    Next
End Sub

Function Gcd(ByVal a As Integer, ByVal b As Integer) As Integer
    While b <> 0: Dim t As Integer = a Mod b: a = b: b = t: Wend
    Return a
End Function

Function GuessCheck(ByVal secret As Integer, ByVal g As Integer) As String
    If g < secret Then Return "higher"
    If g > secret Then Return "lower"
    Return "correct"
End Function

Sub MinMax(arr() As Integer, ByRef lo As Integer, ByRef hi As Integer)
    lo = arr(LBound(arr)): hi = lo
    For i As Integer = LBound(arr) + 1 To UBound(arr)
        If arr(i) < lo Then lo = arr(i)
        If arr(i) > hi Then hi = arr(i)
    Next
End Sub

Sub CharFreq(ByRef s As String, counts() As Integer)
    For i As Integer = 1 To Len(s): counts(Asc(s, i)) += 1: Next
End Sub

Function CToF(ByVal c As Double) As Double: Return c * 9.0 / 5.0 + 32.0: End Function
Function FToC(ByVal f As Double) As Double: Return (f - 32.0) * 5.0 / 9.0: End Function
Function EvenOrOdd(ByVal n As Integer) As String: Return IIf(n Mod 2 = 0, "even", "odd"): End Function

Function Calc(ByRef op As String, ByVal a As Double, ByVal b As Double) As Double
    Select Case op
        Case "+": Return a + b
        Case "-": Return a - b
        Case "*": Return a * b
        Case "/": Return IIf(b <> 0, a / b, 0.0)
    End Select
    Return 0.0
End Function

#endif
