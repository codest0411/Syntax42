cwlVersion: v1.2
class: ExpressionTool
label: Syntax42 Challenge Suite in CWL

requirements:
  InlineJavascriptRequirement: {}

inputs:
  n: { type: int, default: 10 }
  primeCandidate: { type: int, default: 29 }
  word: { type: string, default: "radar" }
  bits: { type: string, default: "101010" }
  numbers: { type: "int[]", default: [9, 2, 7, 4, 1] }
  celsius: { type: float, default: 100.0 }

outputs:
  answer: int
  fibonacci: "int[]"
  isPrime: boolean
  isPalindrome: boolean
  factorial: int
  reversed: string
  decimal: int
  sorted: "int[]"
  gcd: int
  guessResult: string
  minVal: int
  maxVal: int
  fahrenheit: float
  parity: string
  calcProduct: float

expression: |
  ${
    var fib = [0, 1];
    for (var i = 2; i < inputs.n; i++) fib.push(fib[i - 1] + fib[i - 2]);
    var p = inputs.primeCandidate, prime = p >= 2;
    for (var d = 2; d * d <= p; d++) if (p % d === 0) { prime = false; break; }
    var rev = inputs.word.split("").reverse().join("");
    var fact = 1;
    for (var k = 2; k <= 6; k++) fact *= k;
    var sorted = inputs.numbers.slice().sort(function(a, b) { return a - b; });
    var a = 84, b = 30;
    while (b !== 0) { var t = a % b; a = b; b = t; }
    return {
      answer: 6 * 7,
      fibonacci: fib.slice(0, inputs.n),
      isPrime: prime,
      isPalindrome: inputs.word === rev,
      factorial: fact,
      reversed: "hello".split("").reverse().join(""),
      decimal: parseInt(inputs.bits, 2),
      sorted: sorted,
      gcd: a,
      guessResult: (42 < 42) ? "higher" : ((42 > 42) ? "lower" : "correct"),
      minVal: sorted[0],
      maxVal: sorted[sorted.length - 1],
      fahrenheit: inputs.celsius * 9.0 / 5.0 + 32.0,
      parity: (42 % 2 === 0) ? "even" : "odd",
      calcProduct: 6 * 7
    };
  }
