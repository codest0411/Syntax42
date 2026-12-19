<CsoundSynthesizer>
<CsOptions>
-n -d -m0
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode CalcOp, i, iii
  iOp, iA, iB xin
  if iOp == 0 then
    xout iA + iB
  elseif iOp == 1 then
    xout iA - iB
  elseif iOp == 2 then
    xout iA * iB
  else
    xout (iB != 0 ? iA / iB : 0)
  endif
endop

instr 1
  iAns = 6 * 7
  iEven = (iAns % 2 == 0) ? 1 : 0
  iF = 100 * 9 / 5 + 32
  iMul CalcOp 2, 6, 7
  prints "Syntax42 ans=%d even=%d tempF=%.1f calc=%d\n", iAns, iEven, iF, iMul
  kEnv expseg 0.001, 0.05, p4, p3 - 0.05, 0.001
  aOut oscili kEnv, p5
  outs aOut, aOut
endin
</CsInstruments>
<CsScore>
i 1 0.0 0.25 0.3 261.63
i 1 0.3 0.25 0.3 329.63
i 1 0.6 0.42 0.3 392.00
e
</CsScore>
</CsoundSynthesizer>
