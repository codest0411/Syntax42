script "Syntax42"

function multiply pA, pB
   return pA * pB
end multiply

function fibonacci pN
   local tA, tB, tNext, tOut
   put 0 into tA
   put 1 into tB
   put empty into tOut
   repeat with i = 1 to pN
      put tA & comma after tOut
      put tA + tB into tNext
      put tB into tA
      put tNext into tB
   end repeat
   delete char -1 of tOut
   return tOut
end fibonacci

function isPrime pN
   if pN < 2 then return false
   local tD
   put 2 into tD
   repeat while tD * tD <= pN
      if pN mod tD = 0 then return false
      add 1 to tD
   end repeat
   return true
end isPrime

function revStr pStr
   local tOut
   put empty into tOut
   repeat with i = length(pStr) down to 1
      put char i of pStr after tOut
   end repeat
   return tOut
end revStr

function isPalindrome pStr
   local tLower
   put toLower(pStr) into tLower
   return tLower = revStr(tLower)
end isPalindrome

function factorial pN
   local tRes
   put 1 into tRes
   repeat with i = 2 to pN
      multiply tRes by i
   end repeat
   return tRes
end factorial

function binToDec pBits
   local tAcc
   put 0 into tAcc
   repeat for each char tCh in pBits
      put tAcc * 2 + (tCh + 0) into tAcc
   end repeat
   return tAcc
end binToDec

function sortNums pList
   sort items of pList ascending numeric
   return pList
end sortNums

function gcdEuclid pA, pB
   local tTemp
   repeat while pB <> 0
      put pA mod pB into tTemp
      put pB into pA
      put tTemp into pB
   end repeat
   return pA
end gcdEuclid

function guessCheck pTarget, pGuess
   if pGuess < pTarget then return "higher"
   if pGuess > pTarget then return "lower"
   return "correct"
end guessCheck

function minMax pList
   return min(pList) & comma & max(pList)
end minMax

function charFreq pStr
   local tCounts
   repeat for each char tCh in pStr
      add 1 to tCounts[tCh]
   end repeat
   return tCounts
end charFreq

function cToF pC
   return pC * 9 / 5 + 32
end cToF

function fToC pF
   return (pF - 32) * 5 / 9
end fToC

function evenOrOdd pN
   if pN mod 2 = 0 then return "even"
   return "odd"
end evenOrOdd

function calc pA, pOp, pB
   switch pOp
      case "+"
         return pA + pB
      case "-"
         return pA - pB
      case "*"
         return pA * pB
      case "/"
         if pB = 0 then return empty
         return pA / pB
   end switch
   return empty
end calc
