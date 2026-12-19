Attribute VB_Name = "Syntax42"
Option Explicit

Private Const SCORE As Integer = 42

Public Function ComputeAnswer() As Integer
    ComputeAnswer = 6 * 7
End Function

Public Sub BuildFibonacci(ByVal n As Integer, ByRef seq() As Long)
    Dim i As Integer
    ReDim seq(0 To n - 1)
    For i = 0 To n - 1
        If i < 2 Then seq(i) = i Else seq(i) = seq(i - 1) + seq(i - 2)
    Next i
End Sub

Public Function IsPrime(ByVal n As Long) As Boolean
    Dim d As Long
    If n < 2 Then IsPrime = False: Exit Function
    For d = 2 To Int(Sqr(n))
        If n Mod d = 0 Then IsPrime = False: Exit Function
    Next d
    IsPrime = True
End Function

Public Function ReverseString(ByVal s As String) As String
    Dim i As Integer, res As String
    For i = Len(s) To 1 Step -1
        res = res & Mid$(s, i, 1)
    Next i
    ReverseString = res
End Function

Public Function IsPalindrome(ByVal s As String) As Boolean
    IsPalindrome = (LCase$(s) = LCase$(ReverseString(s)))
End Function

Public Function Factorial(ByVal n As Integer) As Double
    Dim i As Integer, acc As Double
    acc = 1
    For i = 2 To n: acc = acc * i: Next i
    Factorial = acc
End Function

Public Function BinToDec(ByVal bits As String) As Long
    Dim i As Integer, acc As Long
    For i = 1 To Len(bits)
        acc = acc * 2 + Val(Mid$(bits, i, 1))
    Next i
    BinToDec = acc
End Function

Public Sub BubbleSort(ByRef arr() As Long)
    Dim i As Integer, j As Integer, tmp As Long
    For i = LBound(arr) To UBound(arr) - 1
        For j = i + 1 To UBound(arr)
            If arr(j) < arr(i) Then tmp = arr(i): arr(i) = arr(j): arr(j) = tmp
        Next j
    Next i
End Sub

Public Function Gcd(ByVal a As Long, ByVal b As Long) As Long
    Dim remVal As Long
    a = Abs(a): b = Abs(b)
    While b <> 0: remVal = a Mod b: a = b: b = remVal: Wend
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

Public Sub ArrayMinMax(ByRef arr() As Long, ByRef lo As Long, ByRef hi As Long)
    Dim i As Integer
    lo = arr(LBound(arr)): hi = lo
    For i = LBound(arr) + 1 To UBound(arr)
        If arr(i) < lo Then lo = arr(i)
        If arr(i) > hi Then hi = arr(i)
    Next i
End Sub

Public Function CountChar(ByVal s As String, ByVal target As String) As Integer
    Dim i As Integer, n As Integer
    For i = 1 To Len(s)
        If Mid$(s, i, 1) = target Then n = n + 1
    Next i
    CountChar = n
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
