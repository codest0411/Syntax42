Strict

Function Answer:Int()
	Return 6 * 7
End Function

Function Fib:Int(n:Int)
	Local a:Int = 0, b:Int = 1
	For Local i:Int = 1 To n
		Local t:Int = a + b
		a = b; b = t
	Next
	Return a
End Function

Function IsPrime:Bool(n:Int)
	If n < 2 Return False
	Local d:Int = 2
	While d * d <= n
		If n Mod d = 0 Return False
		d += 1
	Wend
	Return True
End Function

Function ReverseStr:String(s:String)
	Local out:String = ""
	For Local i:Int = s.Length() - 1 To 0 Step -1
		out += s[i..i + 1]
	Next
	Return out
End Function

Function IsPalindrome:Bool(s:String)
	Return s = ReverseStr(s)
End Function

Function Factorial:Int(n:Int)
	Local r:Int = 1
	For Local i:Int = 2 To n
		r *= i
	Next
	Return r
End Function

Function BinToDec:Int(bits:String)
	Local acc:Int = 0
	For Local i:Int = 0 Until bits.Length()
		acc = acc * 2 + (bits[i] - 48)
	Next
	Return acc
End Function

Function SortArray:Void(arr:Int[])
	For Local i:Int = 0 Until arr.Length() - 1
		For Local j:Int = 0 Until arr.Length() - 1 - i
			If arr[j] > arr[j + 1]
				Local t:Int = arr[j]; arr[j] = arr[j + 1]; arr[j + 1] = t
			End If
		Next
	Next
End Function

Function Gcd:Int(a:Int, b:Int)
	While b <> 0
		Local t:Int = a Mod b; a = b; b = t
	Wend
	Return Abs(a)
End Function

Function GuessCheck:String(secret:Int, guess:Int)
	If guess < secret Return "higher"
	If guess > secret Return "lower"
	Return "correct"
End Function

Function MinMax:Int[](arr:Int[])
	Local mn:Int = arr[0], mx:Int = arr[0]
	For Local v:Int = Eachin arr
		If v < mn mn = v
		If v > mx mx = v
	Next
	Return [mn, mx]
End Function

Function CharFreq:IntMap<Int>(s:String)
	Local m := New IntMap<Int>()
	For Local i:Int = 0 Until s.Length()
		Local ch:Int = s[i]
		m.Set(ch, m.Get(ch) + 1)
	Next
	Return m
End Function

Function CtoF:Float(c:Float) Return c * 9.0 / 5.0 + 32.0 End Function
Function FtoC:Float(f:Float) Return (f - 32.0) * 5.0 / 9.0 End Function
Function IsEven:Bool(n:Int) Return (n Mod 2) = 0 End Function

Function Calc:Float(a:Float, b:Float, op:String)
	Select op
		Case "+" Return a + b
		Case "-" Return a - b
		Case "*" Return a * b
		Case "/" If b <> 0.0 Return a / b
	End Select
	Return 0.0
End Function

Function Main:Int()
	Local nums:Int[] = [9, 3, 7, 1, 5]
	SortArray(nums)
	Local mm:Int[] = MinMax(nums)
	Local cf := CharFreq("monkey")
	Print Answer() + " " + Fib(10) + " " + Int(IsPrime(17)) + " " + Int(IsPalindrome("radar"))
	Print Factorial(6) + " " + ReverseStr("Monkey") + " " + BinToDec("101010") + " " + Gcd(84, 30)
	Print GuessCheck(42, 40) + " " + mm[0] + "/" + mm[1] + " " + cf.Get(109) + " " + CtoF(25.0) + " " + Calc(6.0, 7.0, "*")
	Return 0
End Function
