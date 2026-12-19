Dim nums(4)
nums(0) = 42 : nums(1) = 7 : nums(2) = 19 : nums(3) = 3 : nums(4) = 25

Print "42 = " + Str(Answer42())
Print "Fib(8) = " + Str(Fibonacci(8))
Print "Prime(17) = " + Str(IsPrime(17))
Print "Palindrome(racecar) = " + Str(IsPalindrome("racecar"))
Print "Fact(6) = " + Str(Factorial(6))
Print "Rev(syntax) = " + ReverseStr("syntax")
Print "Bin(101010) = " + Str(BinToDec("101010"))
SortArray(5)
Print "Min=" + Str(ArrayMin(5)) + " Max=" + Str(ArrayMax(5))
Print "GCD(42,30) = " + Str(Gcd(42, 30))
Print "Guess(30,42) = " + GuessCheck(30, 42)
Print "Freq(a) = " + Str(CharFreq("banana", "a"))
Print "25C = " + Str(CToF(25)) + "F"
Print "42 is " + EvenOrOdd(42)
Print "Calc(6*7) = " + Str(Calc(6, 7, "*"))

Function Answer42()
	Return 6 * 7
End Function

Function Fibonacci(n)
	Local a = 0, b = 1, i, nxt
	For i = 1 To n
		nxt = a + b : a = b : b = nxt
	Next
	Return a
End Function

Function IsPrime(n)
	If n < 2 Then Return False
	Local d = 2
	While d * d <= n
		If (n Mod d) = 0 Then Return False
		d = d + 1
	Wend
	Return True
End Function

Function ReverseStr$(s$)
	Local i, out$ = ""
	For i = Len(s$) To 1 Step -1
		out$ = out$ + Mid$(s$, i, 1)
	Next
	Return out$
End Function

Function IsPalindrome(s$)
	Local low$ = Lower$(s$)
	Return low$ = ReverseStr$(low$)
End Function

Function Factorial(n)
	Local acc = 1, i
	For i = 2 To n : acc = acc * i : Next
	Return acc
End Function

Function BinToDec(bits$)
	Local v = 0, i
	For i = 1 To Len(bits$)
		v = v * 2
		If Mid$(bits$, i, 1) = "1" Then v = v + 1
	Next
	Return v
End Function

Function SortArray(count)
	Local i, j, tmp
	For i = 0 To count - 2
		For j = 0 To count - i - 2
			If nums(j) > nums(j + 1)
				tmp = nums(j) : nums(j) = nums(j + 1) : nums(j + 1) = tmp
			EndIf
		Next
	Next
End Function

Function Gcd(a, b)
	Local t
	While b <> 0 : t = a Mod b : a = b : b = t : Wend
	Return a
End Function

Function GuessCheck$(guess, target)
	If guess < target Then Return "higher"
	If guess > target Then Return "lower"
	Return "correct"
End Function

Function ArrayMin(count)
	Local lo = nums(0), i
	For i = 1 To count - 1 : If nums(i) < lo Then lo = nums(i)
	Next
	Return lo
End Function

Function ArrayMax(count)
	Local hi = nums(0), i
	For i = 1 To count - 1 : If nums(i) > hi Then hi = nums(i)
	Next
	Return hi
End Function

Function CharFreq(s$, ch$)
	Local c = 0, i
	For i = 1 To Len(s$) : If Mid$(s$, i, 1) = ch$ Then c = c + 1
	Next
	Return c
End Function

Function CToF#(c#)
	Return (c# * 9.0 / 5.0) + 32.0
End Function

Function EvenOrOdd$(n)
	If (n Mod 2) = 0 Then Return "even"
	Return "odd"
End Function

Function Calc#(a#, b#, op$)
	Select op$
		Case "+" : Return a# + b#
		Case "-" : Return a# - b#
		Case "*" : Return a# * b#
		Case "/" : If b# <> 0 Then Return a# / b#
	End Select
	Return 0.0
End Function
