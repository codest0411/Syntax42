SuperStrict

Function Answer42:Int()
	Return 6 * 7
End Function

Function Fibonacci:Int[](count:Int)
	Local seq:Int[count]
	Local a:Int = 0, b:Int = 1
	For Local i:Int = 0 Until count
		seq[i] = a
		Local nxt:Int = a + b
		a = b
		b = nxt
	Next
	Return seq
End Function

Function IsPrime:Int(n:Int)
	If n < 2 Then Return False
	Local d:Int = 2
	While d * d <= n
		If n Mod d = 0 Then Return False
		d :+ 1
	Wend
	Return True
End Function

Function ReverseStr:String(text:String)
	Local out:String = ""
	For Local i:Int = text.Length - 1 To 0 Step -1
		out :+ Chr(text[i])
	Next
	Return out
End Function

Function IsPalindrome:Int(text:String)
	Local low:String = text.ToLower()
	Return low = ReverseStr(low)
End Function

Function Factorial:Long(n:Int)
	Local acc:Long = 1
	For Local i:Int = 2 To n
		acc :* i
	Next
	Return acc
End Function

Function BinToDec:Int(bits:String)
	Local val:Int = 0
	For Local i:Int = 0 Until bits.Length
		val = val * 2 + (bits[i] = Asc("1"))
	Next
	Return val
End Function

Function SortInts:Int[](items:Int[])
	Local copy:Int[] = items[..]
	copy.Sort()
	Return copy
End Function

Function Gcd:Int(a:Int, b:Int)
	While b <> 0
		Local t:Int = a Mod b
		a = b
		b = t
	Wend
	Return a
End Function

Function GuessCheck:String(guess:Int, target:Int)
	If guess < target Then Return "higher"
	If guess > target Then Return "lower"
	Return "correct"
End Function

Function MinMax(items:Int[], lo:Int Var, hi:Int Var)
	lo = items[0]
	hi = items[0]
	For Local v:Int = EachIn items
		If v < lo Then lo = v
		If v > hi Then hi = v
	Next
End Function

Function CharCount:Int(text:String, target:Int)
	Local count:Int = 0
	For Local i:Int = 0 Until text.Length
		If text[i] = target Then count :+ 1
	Next
	Return count
End Function

Function CToF:Double(c:Double)
	Return (c * 9.0 / 5.0) + 32.0
End Function

Function EvenOrOdd:String(n:Int)
	If n Mod 2 = 0 Then Return "even"
	Return "odd"
End Function

Function Calculate:Double(a:Double, b:Double, op:String)
	Select op
		Case "+" Return a + b
		Case "-" Return a - b
		Case "*" Return a * b
		Case "/" If b <> 0 Then Return a / b
	End Select
	Return 0.0
End Function

Local nums:Int[] = [42, 7, 19, 3, 25]
Local lo:Int, hi:Int
MinMax(nums, lo, hi)
Local sorted:Int[] = SortInts(nums)
Print "42=" + Answer42() + " Prime(17)=" + IsPrime(17) + " Fact(6)=" + Factorial(6)
Print "Bin=" + BinToDec("101010") + " GCD=" + Gcd(42, 30) + " Min=" + lo + " Max=" + hi
