Sub Process_Globals
End Sub

Sub AppStart(Args() As String)
	Dim nums As List = Array As Int(42, 7, 19, 3, 25)
	Dim bounds() As Int = MinMax(nums)
	Log($"42=${Answer42} Fib(8)=${Fibonacci(8)} Prime(17)=${IsPrime(17)}"$)
	Log($"Pal=${IsPalindrome("Racecar")} Fact=${Factorial(6)} Bin=${BinToDec("101010")}"$)
	Log($"Min=${bounds(0)} Max=${bounds(1)} GCD=${Gcd(42, 30)} Parity=${EvenOrOdd(42)}"$)
End Sub

Sub Answer42 As Int
	Return 6 * 7
End Sub

Sub Fibonacci(Count As Int) As Int
	Dim a As Int = 0, b As Int = 1
	For i = 1 To Count
		Dim nxt As Int = a + b
		a = b
		b = nxt
	Next
	Return a
End Sub

Sub IsPrime(N As Int) As Boolean
	If N < 2 Then Return False
	Dim d As Int = 2
	Do While d * d <= N
		If N Mod d = 0 Then Return False
		d = d + 1
	Loop
	Return True
End Sub

Sub ReverseStr(Text As String) As String
	Dim sb As StringBuilder
	sb.Initialize
	For i = Text.Length - 1 To 0 Step -1
		sb.Append(Text.CharAt(i))
	Next
	Return sb.ToString
End Sub

Sub IsPalindrome(Text As String) As Boolean
	Dim low As String = Text.ToLowerCase
	Return low = ReverseStr(low)
End Sub

Sub Factorial(N As Int) As Long
	Dim acc As Long = 1
	For i = 2 To N
		acc = acc * i
	Next
	Return acc
End Sub

Sub BinToDec(Bits As String) As Int
	Dim val As Int = 0
	For i = 0 To Bits.Length - 1
		val = val * 2 + IIf(Bits.CharAt(i) = "1", 1, 0)
	Next
	Return val
End Sub

Sub SortList(Items As List) As List
	Dim copy As List
	copy.Initialize
	copy.AddAll(Items)
	copy.Sort(True)
	Return copy
End Sub

Sub Gcd(A As Int, B As Int) As Int
	Do While B <> 0
		Dim t As Int = A Mod B
		A = B
		B = t
	Loop
	Return A
End Sub

Sub GuessCheck(Guess As Int, Target As Int) As String
	If Guess < Target Then Return "higher"
	If Guess > Target Then Return "lower"
	Return "correct"
End Sub

Sub MinMax(Items As List) As Int()
	Dim lo As Int = Items.Get(0), hi As Int = Items.Get(0)
	For Each x As Int In Items
		If x < lo Then lo = x
		If x > hi Then hi = x
	Next
	Return Array As Int(lo, hi)
End Sub

Sub CharFrequency(Text As String) As Map
	Dim counts As Map = CreateMap()
	For i = 0 To Text.Length - 1
		Dim ch As String = Text.SubString2(i, i + 1)
		counts.Put(ch, counts.GetDefault(ch, 0) + 1)
	Next
	Return counts
End Sub

Sub CToF(C As Double) As Double
	Return (C * 9 / 5) + 32
End Sub

Sub EvenOrOdd(N As Int) As String
	Return IIf(N Mod 2 = 0, "even", "odd")
End Sub

Sub Calculate(A As Double, B As Double, Op As String) As Double
	Select Op
		Case "+": Return A + B
		Case "-": Return A - B
		Case "*": Return A * B
		Case "/": If B <> 0 Then Return A / B
	End Select
	Return 0
End Sub
