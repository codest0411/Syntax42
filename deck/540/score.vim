vim9script

const SCORE: number = 6 * 7

def Fibonacci(n: number): list<number>
  var seq: list<number> = []
  for i in range(n)
    seq->add(i < 2 ? i : seq[i - 1] + seq[i - 2])
  endfor
  return seq
enddef

def IsPrime(n: number): bool
  if n < 2 | return false | endif
  var d = 2
  while d * d <= n
    if n % d == 0 | return false | endif
    d += 1
  endwhile
  return true
enddef

def ReverseStr(s: string): string
  return s->split('\zs')->reverse()->join('')
enddef

def IsPalindrome(s: string): bool
  return s ==# ReverseStr(s)
enddef

def Factorial(n: number): number
  var acc = 1
  for i in range(2, n + 1) | acc *= i | endfor
  return acc
enddef

def BinToDec(bits: string): number
  var val = 0
  for ch in bits->split('\zs')
    val = val * 2 + str2nr(ch)
  endfor
  return val
enddef

def SortList(nums: list<number>): list<number>
  return copy(nums)->sort((a, b) => a - b)
enddef

def Gcd(a: number, b: number): number
  var x = abs(a)
  var y = abs(b)
  while y != 0
    [x, y] = [y, x % y]
  endwhile
  return x
enddef

def GuessCheck(secret: number, guess: number): string
  return guess < secret ? 'higher' : (guess > secret ? 'lower' : 'correct')
enddef

def MinMax(nums: list<number>): list<number>
  return [min(nums), max(nums)]
enddef

def CharFreq(s: string): dict<number>
  var freq: dict<number> = {}
  for ch in s->split('\zs')
    freq[ch] = freq->get(ch, 0) + 1
  endfor
  return freq
enddef

def CToF(c: float): float
  return c * 9.0 / 5.0 + 32.0
enddef

def FToC(f: float): float
  return (f - 32.0) * 5.0 / 9.0
enddef

def EvenOrOdd(n: number): string
  return n % 2 == 0 ? 'even' : 'odd'
enddef

def Calc(a: float, b: float, op: string): float
  if op ==# '+' | return a + b
  elseif op ==# '-' | return a - b
  elseif op ==# '*' | return a * b
  elseif op ==# '/' && b != 0.0 | return a / b
  endif
  return 0.0
enddef

echowindow $'{SCORE} {Fibonacci(7)} {IsPrime(29)} {IsPalindrome("radar")} {BinToDec("101010")}'
