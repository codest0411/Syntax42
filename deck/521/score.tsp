import "@typespec/http";

using Http;

@service(#{
  title: "Syntax42 Challenge API",
})
@route("/syntax42")
namespace Syntax42;

enum GuessHint {
  higher: "higher",
  lower: "lower",
  correct: "correct",
}

enum Parity {
  even: "even",
  odd: "odd",
}

enum CalcOperator {
  add: "+",
  sub: "-",
  mul: "*",
  div: "/",
}

model ScoreResult {
  expression: string = "6 * 7";
  value: int32 = 42;
}

model NumberAnalysis {
  n: int64;
  isPrime: boolean;
  factorial: int64;
  fibonacci: int64[];
  parity: Parity;
}

model TextAnalysis {
  text: string;
  reversed: string;
  isPalindrome: boolean;
  charFrequency: Record<int32>;
}

model ArraySummary {
  sorted: int32[];
  min: int32;
  max: int32;
}

model CalcRequest {
  a: float64;
  op: CalcOperator;
  b: float64;
}

model CalcResponse {
  result: float64;
}

@error
model DivisionByZeroError {
  message: string;
}

@route("/score")
@get
op getScore(): ScoreResult;

@route("/number/{n}")
@get
op analyzeNumber(@path n: int64): NumberAnalysis;

@route("/text")
@post
op analyzeText(@body text: string): TextAnalysis;

@route("/binary/{bits}")
@get
op binToDec(@path bits: string): { decimal: int64 };

@route("/sort")
@post
op sortAndMinMax(@body nums: int32[]): ArraySummary;

@route("/gcd")
@get
op gcd(@query a: int64, @query b: int64): { gcd: int64 };

@route("/guess")
@get
op guessCheck(@query guess: int32, @query secret?: int32): { hint: GuessHint };

@route("/temp")
@get
op convertTemp(@query celsius?: float64, @query fahrenheit?: float64): { celsius: float64; fahrenheit: float64 };

@route("/calc")
@post
op calculate(@body req: CalcRequest): CalcResponse | DivisionByZeroError;
