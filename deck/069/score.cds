namespace syntax42;

using { cuid, managed } from '@sap/cds/common';

type CalcOperator : String(1) enum {
  add = '+';
  sub = '-';
  mul = '*';
  div = '/';
}

type GuessOutcome : String enum {
  higher;
  lower;
  correct;
}

entity ChallengeRuns : cuid, managed {
  challengeName : String(64) not null;
  points        : Integer default 42;
  celsius       : Decimal(6, 2);
  fahrenheit    : Decimal(6, 2) = (celsius * 9 / 5) + 32;
  isEven        : Boolean = (points mod 2 = 0);
  bits          : String(64);
  notes         : String(255);
}

entity ScoreSamples : cuid {
  value : Integer not null;
  run   : Association to ChallengeRuns;
}

view ScoreSummary as select from ScoreSamples {
  run.ID       as runId,
  min(value)   as minValue : Integer,
  max(value)   as maxValue : Integer,
  count(value) as sampleCount : Integer
} group by run.ID;

service Syntax42Service @(path: '/syntax42') {
  entity Runs as projection on ChallengeRuns;
  @readonly entity Summary as projection on ScoreSummary;

  function answer42() returns Integer;
  function fibonacci(count: Integer) returns array of Integer;
  function isPrime(n: Integer) returns Boolean;
  function isPalindrome(text: String) returns Boolean;
  function factorial(n: Integer) returns Integer64;
  function reverseText(text: String) returns String;
  function binaryToDecimal(bits: String) returns Integer;
  function sortNumbers(values: array of Integer) returns array of Integer;
  function gcd(a: Integer, b: Integer) returns Integer;
  function guessCheck(guess: Integer, target: Integer) returns GuessOutcome;
  function minMax(values: array of Integer) returns { min: Integer; max: Integer };
  function charFrequency(text: String) returns array of { ch: String(1); count: Integer };
  function celsiusToFahrenheit(c: Decimal(6, 2)) returns Decimal(6, 2);
  function evenOrOdd(n: Integer) returns String;
  action calculate(a: Decimal(10, 2), b: Decimal(10, 2), op: CalcOperator) returns Decimal(10, 2);
}
