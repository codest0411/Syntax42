#pragma rtGlobals=3

Function Answer42()
	return 6 * 7
End

Function Fib(n)
	Variable n
	Variable a = 0, b = 1, i, nxt
	for(i = 0; i < n; i += 1)
		nxt = a + b; a = b; b = nxt
	endfor
	return a
End

Function IsPrime(n)
	Variable n, d
	if(n < 2)
		return 0
	endif
	for(d = 2; d * d <= n; d += 1)
		if(mod(n, d) == 0)
			return 0
		endif
	endfor
	return 1
End

Function/S ReverseStr(s)
	String s
	String out = ""
	Variable i
	for(i = strlen(s) - 1; i >= 0; i -= 1)
		out += s[i]
	endfor
	return out
End

Function IsPalindrome(s)
	String s
	return cmpstr(s, ReverseStr(s)) == 0
End

Function Factorial(n)
	Variable n, acc = 1, i
	for(i = 2; i <= n; i += 1)
		acc *= i
	endfor
	return acc
End

Function BinToDec(bits)
	String bits
	Variable acc = 0, i
	for(i = 0; i < strlen(bits); i += 1)
		acc = acc * 2 + (cmpstr(bits[i], "1") == 0 ? 1 : 0)
	endfor
	return acc
End

Function Gcd(a, b)
	Variable a, b, t
	do
		if(b == 0)
			break
		endif
		t = mod(a, b); a = b; b = t
	while(1)
	return a
End

Function/S GuessCheck(secret, guess)
	Variable secret, guess
	if(guess < secret)
		return "higher"
	elseif(guess > secret)
		return "lower"
	endif
	return "correct"
End

Function CToF(c)
	Variable c
	return c * 9.0 / 5.0 + 32.0
End

Function FToC(f)
	Variable f
	return (f - 32.0) * 5.0 / 9.0
End

Function/S EvenOrOdd(n)
	Variable n
	return mod(n, 2) == 0 ? "even" : "odd"
End

Function Calc(op, a, b)
	String op
	Variable a, b
	strswitch(op)
		case "+":
			return a + b
		case "-":
			return a - b
		case "*":
			return a * b
		case "/":
			return b != 0 ? a / b : NaN
	endswitch
	return 0
End

Function RunSyntax42()
	Make/O/N=5 nums = {42, 7, 19, 3, 25}
	Sort nums, nums
	WaveStats/Q nums
	Print "Answer=", Answer42(), "Min=", V_min, "Max=", V_max, "GCD=", Gcd(84, 30), "Parity=", EvenOrOdd(42)
End
