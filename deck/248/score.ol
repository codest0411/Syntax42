include "console.iol"
include "string_utils.iol"

define runMultiply {
  mulRes = a * b
}

define runFibonacci {
  fa = 0
  fb = 1
  fibOut = ""
  for ( i = 0, i < fibN, i++ ) {
    if ( i > 0 ) { fibOut += "," }
    fibOut += string( fa )
    fnxt = fa + fb
    fa = fb
    fb = fnxt
  }
}

define runIsPrime {
  primeFlag = true
  if ( primeN < 2 ) {
    primeFlag = false
  } else {
    d = 2
    while ( d * d <= primeN && primeFlag ) {
      if ( primeN % d == 0 ) { primeFlag = false }
      d++
    }
  }
}

define runReverseString {
  length@StringUtils( revIn )( revLen )
  revOut = ""
  for ( i = revLen - 1, i >= 0, i-- ) {
    substring@StringUtils( revIn { begin = i, end = i + 1 } )( ch )
    revOut += ch
  }
}

define runIsPalindrome {
  revIn = palIn
  runReverseString
  palFlag = ( palIn == revOut )
}

define runFactorial {
  factRes = 1L
  for ( i = 2, i <= factN, i++ ) { factRes = factRes * i }
}

define runBinToDec {
  length@StringUtils( binIn )( binLen )
  binDec = 0
  for ( i = 0, i < binLen, i++ ) {
    substring@StringUtils( binIn { begin = i, end = i + 1 } )( bit )
    binDec = binDec * 2 + int( bit )
  }
}

define runSort {
  for ( i = 1, i < arrLen, i++ ) {
    key = arr[i]
    j = i - 1
    while ( j >= 0 && arr[j] > key ) {
      arr[j + 1] = arr[j]
      j--
    }
    arr[j + 1] = key
  }
}

define runGcd {
  ga = gcdA
  gb = gcdB
  while ( gb != 0 ) {
    gt = ga % gb
    ga = gb
    gb = gt
  }
  gcdRes = ga
}

define runGuessCheck {
  if ( guessVal < targetVal ) { guessMsg = "higher" }
  else if ( guessVal > targetVal ) { guessMsg = "lower" }
  else { guessMsg = "correct" }
}

define runMinMax {
  arrMin = arr[0]
  arrMax = arr[0]
  for ( i = 1, i < arrLen, i++ ) {
    if ( arr[i] < arrMin ) { arrMin = arr[i] }
    if ( arr[i] > arrMax ) { arrMax = arr[i] }
  }
}

define runCharFreq {
  length@StringUtils( freqIn )( freqLen )
  undef( freqMap )
  for ( i = 0, i < freqLen, i++ ) {
    substring@StringUtils( freqIn { begin = i, end = i + 1 } )( c )
    if ( is_defined( freqMap.(c) ) ) { freqMap.(c) = freqMap.(c) + 1 }
    else { freqMap.(c) = 1 }
  }
}

define runTempConvert {
  outF = inC * 9.0 / 5.0 + 32.0
  outC = ( inF - 32.0 ) * 5.0 / 9.0
}

define runEvenOrOdd {
  if ( parityN % 2 == 0 ) { parityMsg = "even" } else { parityMsg = "odd" }
}

define runCalc {
  if ( calcOp == "+" ) { calcRes = calcA + calcB }
  else if ( calcOp == "-" ) { calcRes = calcA - calcB }
  else if ( calcOp == "*" ) { calcRes = calcA * calcB }
  else if ( calcOp == "/" && calcB != 0.0 ) { calcRes = calcA / calcB }
}

main {
  a = 6; b = 7; runMultiply
  fibN = 7; runFibonacci
  primeN = 17; runIsPrime
  palIn = "racecar"; runIsPalindrome
  factN = 6; runFactorial
  revIn = "syntax"; runReverseString
  binIn = "101010"; runBinToDec
  arr[0] = 5; arr[1] = 1; arr[2] = 4; arr[3] = 2; arr[4] = 8; arrLen = 5
  runSort
  runMinMax
  gcdA = 42; gcdB = 18; runGcd
  targetVal = 42; guessVal = 30; runGuessCheck
  freqIn = "banana"; runCharFreq
  inC = 100.0; inF = 212.0; runTempConvert
  parityN = 42; runEvenOrOdd
  calcA = 6.0; calcOp = "*"; calcB = 7.0; runCalc
  println@Console( "mul=" + mulRes + " fib=" + fibOut + " prime=" + primeFlag )()
  println@Console( "pal=" + palFlag + " fact=" + factRes + " rev=" + revOut )()
  println@Console( "bin=" + binDec + " gcd=" + gcdRes + " guess=" + guessMsg )()
  println@Console( "min=" + arrMin + " max=" + arrMax + " parity=" + parityMsg + " calc=" + calcRes )()
}
