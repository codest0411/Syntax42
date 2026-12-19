Unicode True
Name "Syntax42"
OutFile "syntax42-installer.exe"
RequestExecutionLevel user
ShowInstDetails show

Function Answer
  IntOp $0 6 * 7
  Push $0
FunctionEnd

Function Fib
  Pop $0 ; n
  StrCpy $1 0
  StrCpy $2 1
  StrCpy $3 0
loop_fib:
  IntCmp $3 $0 done_fib 0 done_fib
  IntOp $4 $1 + $2
  StrCpy $1 $2
  StrCpy $2 $4
  IntOp $3 $3 + 1
  Goto loop_fib
done_fib:
  Push $1
FunctionEnd

Function Factorial
  Pop $0
  StrCpy $1 1
  StrCpy $2 2
loop_fact:
  IntCmp $2 $0 0 0 done_fact
  IntOp $1 $1 * $2
  IntOp $2 $2 + 1
  Goto loop_fact
done_fact:
  Push $1
FunctionEnd

Function Gcd
  Pop $1 ; b
  Pop $0 ; a
loop_gcd:
  IntCmp $1 0 done_gcd
  IntOp $2 $0 % $1
  StrCpy $0 $1
  StrCpy $1 $2
  Goto loop_gcd
done_gcd:
  Push $0
FunctionEnd

Function GuessCheck
  Pop $1 ; guess
  Pop $0 ; secret
  IntCmp $1 $0 exact higher lower
higher: Push "higher" ; Return
lower:  Push "lower"  ; Return
exact:  Push "correct"
FunctionEnd

Section "Syntax42 Checks" SecMain
  Call Answer
  Pop $R0
  Push 10
  Call Fib
  Pop $R1
  Push 6
  Call Factorial
  Pop $R2
  Push 84
  Push 30
  Call Gcd
  Pop $R3
  Push 42
  Push 40
  Call GuessCheck
  Pop $R4
  IntOp $R5 25 * 9
  IntOp $R5 $R5 / 5
  IntOp $R5 $R5 + 32
  IntOp $R6 $R0 % 2
  DetailPrint "42=$R0 fib10=$R1 6!=$R2 gcd=$R3 guess=$R4 25C=${R5}F even_mod=$R6"
SectionEnd
