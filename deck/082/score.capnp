@0x9a2c4b7e1d3f5081;

const answer :Int32 = 42;

enum GuessOutcome {
  higher @0;
  lower @1;
  correct @2;
}

enum Parity {
  even @0;
  odd @1;
}

enum MathOp {
  add @0;
  sub @1;
  mul @2;
  div @3;
}

struct MinMax {
  min @0 :Int64;
  max @1 :Int64;
}

struct CharCount {
  char @0 :Text;
  count @1 :UInt32;
}

struct TempReading {
  celsius @0 :Float64;
  fahrenheit @1 :Float64;
}

struct ChallengeSnapshot {
  score @0 :Int32 = 42;
  fibonacci @1 :List(UInt64);
  sorted @2 :List(Int64);
  freqs @3 :List(CharCount);
  bounds @4 :MinMax;
  parity @5 :Parity;
}

interface Syntax42 {
  getAnswer @0 () -> (value :Int32);
  fibonacci @1 (count :UInt32) -> (seq :List(UInt64));
  isPrime @2 (n :UInt64) -> (prime :Bool);
  isPalindrome @3 (text :Text) -> (palindrome :Bool);
  factorial @4 (n :UInt32) -> (result :UInt64);
  reverseString @5 (text :Text) -> (reversed :Text);
  binaryToDecimal @6 (bits :Text) -> (decimal :UInt64);
  sortNumbers @7 (values :List(Int64)) -> (sorted :List(Int64));
  gcd @8 (a :UInt64, b :UInt64) -> (divisor :UInt64);
  checkGuess @9 (target :Int32, guess :Int32) -> (outcome :GuessOutcome);
  arrayBounds @10 (values :List(Int64)) -> (bounds :MinMax);
  charFrequency @11 (text :Text) -> (counts :List(CharCount));
  convertTemp @12 (value :Float64, toFahrenheit :Bool) -> (reading :TempReading);
  checkParity @13 (n :Int64) -> (parity :Parity);
  calculate @14 (op :MathOp, lhs :Float64, rhs :Float64) -> (result :Float64);
}
