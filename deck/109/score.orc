sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

opcode Answer42, i, 0
  xout 6 * 7
endop

opcode FibN, i, i
  iN xin
  iA = 0
  iB = 1
  iCnt = 0
  while iCnt < iN do
    iNext = iA + iB
    iA = iB
    iB = iNext
    iCnt += 1
  od
  xout iA
endop

opcode IsPrime, i, i
  iN xin
  if iN < 2 then
    xout 0
  endif
  iD = 2
  while iD * iD <= iN do
    if (iN % iD) == 0 then
      xout 0
    endif
    iD += 1
  od
  xout 1
endop

opcode Factorial, i, i
  iN xin
  iAcc = 1
  iI = 2
  while iI <= iN do
    iAcc *= iI
    iI += 1
  od
  xout iAcc
endop

opcode Gcd, i, ii
  iA, iB xin
  while iB != 0 do
    iT = iA % iB
    iA = iB
    iB = iT
  od
  xout iA
endop

opcode TempCtoF, i, i
  iC xin
  xout iC * 9 / 5 + 32
endop

instr 1
  iAns  Answer42
  iFib  FibN 10
  iPrm  IsPrime 29
  iFac  Factorial 6
  iGcd  Gcd 84, 30
  iFahr TempCtoF 100
  prints "ans=%d fib=%d prime=%d fact=%d gcd=%d f=%.1f\n", iAns, iFib, iPrm, iFac, iGcd, iFahr
  kEnv linen p4, 0.02, p3, 0.08
  aSig oscili kEnv, cpsmidinn(p5)
  outs aSig, aSig
endin
