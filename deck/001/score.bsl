Function Answer42() Export
	Return 6 * 7;
EndFunction

Function Fibonacci(Count) Export
	Result = New Array;
	A = 0;
	B = 1;
	For Index = 1 To Count Do
		Result.Add(A);
		NextVal = A + B;
		A = B;
		B = NextVal;
	EndDo;
	Return Result;
EndFunction

Function IsPrime(N) Export
	If N < 2 Then
		Return False;
	EndIf;
	D = 2;
	While D * D <= N Do
		If N % D = 0 Then
			Return False;
		EndIf;
		D = D + 1;
	EndDo;
	Return True;
EndFunction

Function ReverseString(Text) Export
	Out = "";
	For Index = StrLen(Text) To 1 Step -1 Do
		Out = Out + Mid(Text, Index, 1);
	EndDo;
	Return Out;
EndFunction

Function IsPalindrome(Text) Export
	Normalized = Lower(Text);
	Return Normalized = ReverseString(Normalized);
EndFunction

Function Factorial(N) Export
	Acc = 1;
	For K = 2 To N Do
		Acc = Acc * K;
	EndDo;
	Return Acc;
EndFunction

Function BinaryToDecimal(Bits) Export
	Value = 0;
	For Index = 1 To StrLen(Bits) Do
		Value = Value * 2 + ?(Mid(Bits, Index, 1) = "1", 1, 0);
	EndDo;
	Return Value;
EndFunction

Function SortArray(Items) Export
	Copy = New Array;
	For Each Item In Items Do
		Copy.Add(Item);
	EndDo;
	For I = 0 To Copy.Count() - 1 Do
		For J = 0 To Copy.Count() - I - 2 Do
			If Copy[J] > Copy[J + 1] Then
				Tmp = Copy[J];
				Copy[J] = Copy[J + 1];
				Copy[J + 1] = Tmp;
			EndIf;
		EndDo;
	EndDo;
	Return Copy;
EndFunction

Function Gcd(A, B) Export
	While B <> 0 Do
		T = A % B;
		A = B;
		B = T;
	EndDo;
	Return A;
EndFunction

Function GuessCheck(Guess, Target) Export
	If Guess < Target Then
		Return "higher";
	ElsIf Guess > Target Then
		Return "lower";
	EndIf;
	Return "correct";
EndFunction

Function MinMax(Items) Export
	MinVal = Items[0];
	MaxVal = Items[0];
	For Each Item In Items Do
		If Item < MinVal Then MinVal = Item; EndIf;
		If Item > MaxVal Then MaxVal = Item; EndIf;
	EndDo;
	Return New Structure("Min,Max", MinVal, MaxVal);
EndFunction

Function CharFrequency(Text) Export
	Counts = New Map;
	For Index = 1 To StrLen(Text) Do
		Ch = Mid(Text, Index, 1);
		Prev = Counts.Get(Ch);
		Counts.Insert(Ch, ?(Prev = Undefined, 1, Prev + 1));
	EndDo;
	Return Counts;
EndFunction

Function CelsiusToFahrenheit(C) Export
	Return (C * 9 / 5) + 32;
EndFunction

Function FahrenheitToCelsius(F) Export
	Return (F - 32) * 5 / 9;
EndFunction

Function EvenOrOdd(N) Export
	Return ?(N % 2 = 0, "even", "odd");
EndFunction

Function Calculate(A, B, Op) Export
	If Op = "+" Then Return A + B;
	ElsIf Op = "-" Then Return A - B;
	ElsIf Op = "*" Then Return A * B;
	ElsIf Op = "/" And B <> 0 Then Return A / B;
	EndIf;
	Raise "Unsupported operation";
EndFunction
