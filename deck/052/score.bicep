targetScope = 'resourceGroup'

@description('Location for metadata tags')
param location string = resourceGroup().location

@description('Input Celsius temperature')
param celsius int = 25

@description('Guess and target values for comparison')
param guess int = 30
param target int = 42

@description('Sample integer array for sorting and bounds')
param sampleNumbers array = [42, 7, 19, 3, 25]

func answer42() int => 6 * 7

func cToF(c int) int => (c * 9 / 5) + 32

func evenOrOdd(n int) string => (n % 2 == 0) ? 'even' : 'odd'

func guessCheck(g int, t int) string =>
  g < t ? 'higher' : (g > t ? 'lower' : 'correct')

func factorial6() int => reduce([2, 3, 4, 5, 6], 1, (acc, x) => acc * x)

func calc(a int, b int, op string) int =>
  op == '+' ? a + b : (op == '-' ? a - b : (op == '*' ? a * b : (b != 0 ? a / b : 0)))

var sortedNumbers = sort(sampleNumbers)
var minNumber = min(sampleNumbers)
var maxNumber = max(sampleNumbers)
var fib8 = [0, 1, 1, 2, 3, 5, 8, 13]
var bits101010 = 1 * 32 + 0 * 16 + 1 * 8 + 0 * 4 + 1 * 2 + 0

resource syntax42Tags 'Microsoft.Resources/tags@2022-09-01' = {
  name: 'default'
  properties: {
    tags: {
      project: 'Syntax42'
      region: location
      answer: string(answer42())
      parity: evenOrOdd(answer42())
      guessHint: guessCheck(guess, target)
    }
  }
}

output outAnswer int = answer42()
output outFib8 array = fib8
output outFact6 int = factorial6()
output outBin42 int = bits101010
output outSorted array = sortedNumbers
output outMinMax object = { min: minNumber, max: maxNumber }
output outTempF int = cToF(celsius)
output outCalc int = calc(6, 7, '*')
