Scriptname Syntax42Quest extends Quest

Int Property Score = 42 Auto

Int Function Fib(Int n)
  Int a = 0
  Int b = 1
  Int i = 0
  While i < n
    Int t = a + b
    a = b
    b = t
    i += 1
  EndWhile
  Return a
EndFunction

Bool Function IsPrime(Int n)
  If n < 2
    Return False
  EndIf
  Int d = 2
  While d * d <= n
    If n % d == 0
      Return False
    EndIf
    d += 1
  EndWhile
  Return True
EndFunction

String Function ReverseStr(String s)
  String r = ""
  Int i = StringUtil.GetLength(s) - 1
  While i >= 0
    r += StringUtil.GetNthChar(s, i)
    i -= 1
  EndWhile
  Return r
EndFunction

Int Function Factorial(Int n)
  Int r = 1
  Int i = 2
  While i <= n
    r *= i
    i += 1
  EndWhile
  Return r
EndFunction

Int Function Gcd(Int a, Int b)
  While b != 0
    Int t = a % b
    a = b
    b = t
  EndWhile
  Return a
EndFunction

String Function GuessCheck(Int g, Int target)
  If g < target
    Return "higher"
  ElseIf g > target
    Return "lower"
  EndIf
  Return "correct"
EndFunction

Float Function Calc(Float a, Float b, String op)
  If op == "+"
    Return a + b
  ElseIf op == "-"
    Return a - b
  ElseIf op == "*"
    Return a * b
  EndIf
  Return a / b
EndFunction

Event OnInit()
  Score = 6 * 7
  Debug.Trace("score=" + Score + " fib=" + Fib(10) + " prime=" + IsPrime(29))
  Debug.Trace("fact=" + Factorial(6) + " rev=" + ReverseStr("skyrim") + " gcd=" + Gcd(48, 18))
  Debug.Trace("guess=" + GuessCheck(40, Score) + " c2f=" + (100.0 * 9.0 / 5.0 + 32.0) + " calc=" + Calc(21.0, 2.0, "*"))
EndEvent
