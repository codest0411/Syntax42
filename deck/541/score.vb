Option Strict On
Imports System
Imports System.Collections.Generic

Module Syntax42
    Function Answer() As Integer
        Return 6 * 7
    End Function

    Function Fibonacci(n As Integer) As Integer()
        Dim seq(n - 1) As Integer
        For i As Integer = 0 To n - 1
            seq(i) = If(i < 2, i, seq(i - 1) + seq(i - 2))
        Next
        Return seq
    End Function

    Function IsPrime(n As Integer) As Boolean
        If n < 2 Then Return False
        Dim d As Integer = 2
        While d * d <= n
            If n Mod d = 0 Then Return False
            d += 1
        End While
        Return True
    End Function

    Function ReverseText(s As String) As String
        Dim chars() As Char = s.ToCharArray()
        Array.Reverse(chars)
        Return New String(chars)
    End Function

    Function IsPalindrome(s As String) As Boolean
        Return String.Equals(s, ReverseText(s), StringComparison.OrdinalIgnoreCase)
    End Function

    Function Factorial(n As Integer) As Long
        Dim acc As Long = 1
        For i As Integer = 2 To n : acc *= i : Next
        Return acc
    End Function

    Function BinToDec(bits As String) As Integer
        Dim value As Integer = 0
        For Each ch As Char In bits
            value = value * 2 + If(ch = "1"c, 1, 0)
        Next
        Return value
    End Function

    Function SortNumbers(nums As Integer()) As Integer()
        Dim copy() As Integer = CType(nums.Clone(), Integer())
        Array.Sort(copy)
        Return copy
    End Function

    Function Gcd(a As Integer, b As Integer) As Integer
        Dim x As Integer = Math.Abs(a)
        Dim y As Integer = Math.Abs(b)
        While y <> 0
            Dim t As Integer = x Mod y : x = y : y = t
        End While
        Return x
    End Function

    Function GuessCheck(secret As Integer, guess As Integer) As String
        If guess < secret Then Return "higher"
        If guess > secret Then Return "lower"
        Return "correct"
    End Function

    Function MinMax(nums As Integer()) As (Min As Integer, Max As Integer)
        Dim lo As Integer = nums(0), hi As Integer = nums(0)
        For Each v As Integer In nums
            If v < lo Then lo = v
            If v > hi Then hi = v
        Next
        Return (lo, hi)
    End Function

    Function CharFrequency(s As String) As Dictionary(Of Char, Integer)
        Dim freq As New Dictionary(Of Char, Integer)()
        For Each ch As Char In s
            freq(ch) = If(freq.ContainsKey(ch), freq(ch) + 1, 1)
        Next
        Return freq
    End Function

    Function CToF(c As Double) As Double
        Return c * 9.0 / 5.0 + 32.0
    End Function

    Function FToC(f As Double) As Double
        Return (f - 32.0) * 5.0 / 9.0
    End Function

    Function EvenOrOdd(n As Integer) As String
        Return If(n Mod 2 = 0, "even", "odd")
    End Function

    Function Calc(a As Double, b As Double, op As Char) As Double
        Select Case op
            Case "+"c : Return a + b
            Case "-"c : Return a - b
            Case "*"c : Return a * b
            Case "/"c : Return If(b <> 0.0, a / b, 0.0)
            Case Else : Return 0.0
        End Select
    End Function

    Sub Main()
        Dim mm = MinMax({9, 2, 7, 4})
        Dim freq = CharFrequency("syntax")
        Console.WriteLine($"{Answer()} fib={String.Join(",", Fibonacci(7))} prime={IsPrime(29)} pal={IsPalindrome("radar")} bin={BinToDec("101010")}")
        Console.WriteLine($"fact={Factorial(5)} sort={String.Join(",", SortNumbers({5, 1, 4, 2}))} gcd={Gcd(42, 30)} guess={GuessCheck(42, 30)} mm={mm.Min},{mm.Max}")
        Console.WriteLine($"c2f={CToF(100)} f2c={FToC(212)} parity={EvenOrOdd(42)} calc={Calc(6, 7, "*"c)} s={freq("s"c)}")
    End Sub
End Module
