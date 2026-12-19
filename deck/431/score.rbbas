#tag Module
Protected Module Syntax42
	Sub Run()
	  Dim nums() As Integer = Array(9, 2, 7, 4, 1)
	  Dim lo, hi As Integer
	  MinMax(nums, lo, hi)
	  Dim sorted() As Integer = SortNums(nums)
	  Dim freq As Dictionary = CharFreq("syntax42")
	  Print "score=" + Str(6 * 7) + " fib=" + Str(Fib(10)) + " prime=" + Str(IsPrime(29))
	  Print "pal=" + Str(IsPalindrome("radar")) + " fact=" + Str(Factorial(6)) + " rev=" + ReverseStr("realbasic")
	  Print "bin=" + Str(BinToDec("101010")) + " sorted0=" + Str(sorted(0)) + " gcd=" + Str(Gcd(48, 18))
	  Print "guess=" + GuessCheck(40, 42) + " min=" + Str(lo) + " max=" + Str(hi) + " freq4=" + Str(freq.Value("4"))
	  Print "c2f=" + Str(CtoF(100)) + " f2c=" + Str(FtoC(212)) + " parity=" + EvenOrOdd(42) + " calc=" + Str(Calc(21, 2, "*"))
	End Sub

	Function Fib(n As Integer) As Integer
	  Dim a, b, i, t As Integer
	  b = 1
	  For i = 1 To n : t = a + b : a = b : b = t : Next
	  Return a
	End Function

	Function IsPrime(n As Integer) As Boolean
	  If n < 2 Then Return False
	  Dim d As Integer = 2
	  While d * d <= n
	    If n Mod d = 0 Then Return False
	    d = d + 1
	  Wend
	  Return True
	End Function

	Function ReverseStr(s As String) As String
	  Dim r As String
	  For i As Integer = Len(s) DownTo 1 : r = r + Mid(s, i, 1) : Next
	  Return r
	End Function

	Function IsPalindrome(s As String) As Boolean : Return s = ReverseStr(s) : End Function

	Function Factorial(n As Integer) As Int64
	  Dim r As Int64 = 1
	  For i As Integer = 2 To n : r = r * i : Next
	  Return r
	End Function

	Function BinToDec(b As String) As Integer
	  Dim v As Integer
	  For i As Integer = 1 To Len(b) : v = v * 2 + Val(Mid(b, i, 1)) : Next
	  Return v
	End Function

	Function SortNums(arr() As Integer) As Integer()
	  Dim res() As Integer = arr
	  res.Sort
	  Return res
	End Function

	Function Gcd(a As Integer, b As Integer) As Integer
	  While b <> 0 : Dim t As Integer = a Mod b : a = b : b = t : Wend
	  Return a
	End Function

	Function GuessCheck(g As Integer, target As Integer) As String
	  If g < target Then Return "higher"
	  If g > target Then Return "lower"
	  Return "correct"
	End Function

	Sub MinMax(arr() As Integer, ByRef lo As Integer, ByRef hi As Integer)
	  lo = arr(0) : hi = arr(0)
	  For Each x As Integer In arr
	    If x < lo Then lo = x
	    If x > hi Then hi = x
	  Next
	End Sub

	Function CharFreq(s As String) As Dictionary
	  Dim d As New Dictionary
	  For i As Integer = 1 To Len(s)
	    Dim ch As String = Mid(s, i, 1)
	    d.Value(ch) = d.Lookup(ch, 0) + 1
	  Next
	  Return d
	End Function

	Function CtoF(c As Double) As Double : Return c * 9.0 / 5.0 + 32.0 : End Function
	Function FtoC(f As Double) As Double : Return (f - 32.0) * 5.0 / 9.0 : End Function
	Function EvenOrOdd(n As Integer) As String : If n Mod 2 = 0 Then Return "even" Else Return "odd" : End Function

	Function Calc(a As Double, b As Double, op As String) As Double
	  Select Case op
	    Case "+" : Return a + b
	    Case "-" : Return a - b
	    Case "*" : Return a * b
	    Case "/" : If b <> 0 Then Return a / b
	  End Select
	  Return 0.0
	End Function
End Module
#tag EndModule
