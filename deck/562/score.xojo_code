#tag Module
Protected Module Syntax42
	Public Const Score As Integer = 6 * 7

	Public Function Fibonacci(n As Integer) As Integer()
		Var seq() As Integer
		For i As Integer = 0 To n - 1
			seq.Add(If(i < 2, i, seq(i - 1) + seq(i - 2)))
		Next
		Return seq
	End Function

	Public Function IsPrime(n As Integer) As Boolean
		If n < 2 Then Return False
		Var d As Integer = 2
		While d * d <= n
			If n Mod d = 0 Then Return False
			d = d + 1
		Wend
		Return True
	End Function

	Public Function ReverseString(s As String) As String
		Var res As String = ""
		For i As Integer = s.Length - 1 DownTo 0
			res = res + s.Middle(i, 1)
		Next
		Return res
	End Function

	Public Function IsPalindrome(s As String) As Boolean
		Return s.Lowercase = ReverseString(s).Lowercase
	End Function

	Public Function Factorial(n As Integer) As Int64
		Var acc As Int64 = 1
		For i As Integer = 2 To n
			acc = acc * i
		Next
		Return acc
	End Function

	Public Function BinToDec(bits As String) As Integer
		Var valOut As Integer = 0
		For i As Integer = 0 To bits.Length - 1
			valOut = valOut * 2 + If(bits.Middle(i, 1) = "1", 1, 0)
		Next
		Return valOut
	End Function

	Public Function SortArray(nums() As Integer) As Integer()
		Var arr() As Integer
		For Each v As Integer In nums
			arr.Add(v)
		Next
		arr.Sort
		Return arr
	End Function

	Public Function Gcd(a As Integer, b As Integer) As Integer
		Var x As Integer = Abs(a)
		Var y As Integer = Abs(b)
		While y <> 0
			Var t As Integer = x Mod y
			x = y
			y = t
		Wend
		Return x
	End Function

	Public Function GuessCheck(secret As Integer, guess As Integer) As String
		If guess < secret Then Return "higher"
		If guess > secret Then Return "lower"
		Return "correct"
	End Function

	Public Function MinMax(nums() As Integer) As Pair
		Var lo As Integer = nums(0)
		Var hi As Integer = nums(0)
		For Each v As Integer In nums
			If v < lo Then lo = v
			If v > hi Then hi = v
		Next
		Return lo : hi
	End Function

	Public Function CharFrequency(s As String) As Dictionary
		Var freq As New Dictionary
		For i As Integer = 0 To s.Length - 1
			Var ch As String = s.Middle(i, 1)
			freq.Value(ch) = freq.Lookup(ch, 0).IntegerValue + 1
		Next
		Return freq
	End Function

	Public Function CToF(c As Double) As Double
		Return c * 9.0 / 5.0 + 32.0
	End Function

	Public Function FToC(f As Double) As Double
		Return (f - 32.0) * 5.0 / 9.0
	End Function

	Public Function EvenOrOdd(n As Integer) As String
		Return If(n Mod 2 = 0, "even", "odd")
	End Function

	Public Function Calc(a As Double, b As Double, op As String) As Double
		Select Case op
		Case "+" : Return a + b
		Case "-" : Return a - b
		Case "*" : Return a * b
		Case "/" : Return If(b <> 0.0, a / b, 0.0)
		Else : Return 0.0
		End Select
	End Function
End Module
#tag EndModule
