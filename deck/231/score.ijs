NB. Syntax42 - J

mul =: *

fib =: 3 : 0
  a =. 0 [ b =. 1 [ r =. i. 0
  while. y > 0 do.
    r =. r , a
    t =. a + b [ a =. b [ b =. t
    y =. y - 1
  end.
  r
)

isPrime =: 3 : 0
  if. y < 2 do. 0 return. end.
  1 = # q: y
)

revStr =: |.

isPalin =: -: |.

fact =: !

binToDec =: 2 #. '01' i. ]

sortNums =: 3 : 0
  arr =. y
  for_i. >: i. <: # arr do.
    key =. i { arr
    j =. i - 1
    while. (j >: 0) *. (key < j { arr) do.
      arr =. (j { arr) (j + 1) } arr
      j =. j - 1
    end.
    arr =. key (j + 1) } arr
  end.
  arr
)

gcdEuclid =: 4 : 0
  a =. x [ b =. y
  while. b ~: 0 do.
    t =. b | a [ a =. b [ b =. t
  end.
  a
)

guessCheck =: 4 : 0
  if. y < x do. 'higher'
  elseif. y > x do. 'lower'
  elseif. 1 do. 'correct'
  end.
)

minMax =: <./ , >./

charFreq =: 3 : 0
  u =. ~. y
  u ;"0 +/"1 u =/ y
)

cToF =: 32 + 9 * 5 %~ ]
fToC =: 5 * 9 %~ ] - 32:

evenOrOdd =: 3 : 'if. 0 = 2 | y do. ''even'' else. ''odd'' end.'

calc =: 3 : 0
  'a op b' =. y
  select. op
  case. '+' do. a + b
  case. '-' do. a - b
  case. '*' do. a * b
  case. '/' do. if. b = 0 do. _ else. a % b end.
  end.
)

echo 6 mul 7
echo fib 7
echo isPrime 17
echo isPalin 'racecar'
echo fact 6
echo revStr 'syntax'
echo binToDec '101010'
echo sortNums 5 1 4 2 8
echo 42 gcdEuclid 18
echo 42 guessCheck 30
echo minMax 9 2 7 4
echo charFreq 'banana'
echo (cToF 100) , (fToC 212)
echo evenOrOdd 42
echo calc 6;'*';7
