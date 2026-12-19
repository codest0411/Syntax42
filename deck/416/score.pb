EnableExplicit

Procedure.i Fib(n.i)
  Protected a.i = 0, b.i = 1, i.i, t.i
  For i = 1 To n : t = a + b : a = b : b = t : Next
  ProcedureReturn a
EndProcedure

Procedure.i IsPrime(n.i)
  Protected d.i = 2
  If n < 2 : ProcedureReturn #False : EndIf
  While d * d <= n
    If n % d = 0 : ProcedureReturn #False : EndIf
    d + 1
  Wend
  ProcedureReturn #True
EndProcedure

Procedure.i IsPalindrome(s$)
  ProcedureReturn Bool(s$ = ReverseString(s$))
EndProcedure

Procedure.q Factorial(n.i)
  Protected r.q = 1, i.i
  For i = 2 To n : r * i : Next
  ProcedureReturn r
EndProcedure

Procedure.i BinToDec(b$)
  ProcedureReturn Val("%" + b$)
EndProcedure

Procedure.i Gcd(a.i, b.i)
  Protected t.i
  While b <> 0 : t = a % b : a = b : b = t : Wend
  ProcedureReturn a
EndProcedure

Procedure.s GuessCheck(g.i, target.i)
  If g < target : ProcedureReturn "higher"
  ElseIf g > target : ProcedureReturn "lower"
  Else : ProcedureReturn "correct" : EndIf
EndProcedure

Procedure.d CtoF(c.d) : ProcedureReturn c * 9.0 / 5.0 + 32.0 : EndProcedure
Procedure.d FtoC(f.d) : ProcedureReturn (f - 32.0) * 5.0 / 9.0 : EndProcedure
Procedure.s EvenOrOdd(n.i) : If n % 2 = 0 : ProcedureReturn "even" : Else : ProcedureReturn "odd" : EndIf : EndProcedure

Procedure.d Calc(a.d, b.d, op$)
  Select op$
    Case "+" : ProcedureReturn a + b
    Case "-" : ProcedureReturn a - b
    Case "*" : ProcedureReturn a * b
    Case "/" : If b <> 0 : ProcedureReturn a / b : EndIf
  EndSelect
  ProcedureReturn 0.0
EndProcedure

Dim nums.i(4)
nums(0) = 9 : nums(1) = 2 : nums(2) = 7 : nums(3) = 4 : nums(4) = 1
SortArray(nums(), #PB_Sort_Ascending)
NewMap freq.i()
Define i.i, txt$ = "syntax42", ch$
For i = 1 To Len(txt$)
  ch$ = Mid(txt$, i, 1)
  freq(ch$) + 1
Next

Debug "score=" + Str(6 * 7) + " fib=" + Str(Fib(10)) + " prime=" + Str(IsPrime(29))
Debug "pal=" + Str(IsPalindrome("radar")) + " fact=" + Str(Factorial(6)) + " rev=" + ReverseString("purebasic")
Debug "bin=" + Str(BinToDec("101010")) + " min=" + Str(nums(0)) + " max=" + Str(nums(4)) + " gcd=" + Str(Gcd(48, 18))
Debug "guess=" + GuessCheck(40, 42) + " freq4=" + Str(freq("4")) + " c2f=" + StrD(CtoF(100), 1)
Debug "parity=" + EvenOrOdd(42) + " calc=" + StrD(Calc(21, 2, "*"), 1)
