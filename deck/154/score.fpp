module Syntax42 {

  @ Core challenge constant: 6 * 7 = 42
  constant answer42 = 6 * 7

  @ Bounds for Fibonacci and factorial telemetry
  constant maxSequenceLen = 16

  enum GuessHint {
    HIGHER = 0
    LOWER = 1
    CORRECT = 2
  }

  enum CalcOp {
    ADD = 0
    SUB = 1
    MUL = 2
    DIV = 3
  }

  struct MinMaxPair {
    minVal: I32
    maxVal: I32
  }

  port ComputeCalc(
    op: CalcOp
    a: F64
    b: F64
  ) -> F64

  port CheckGuess(
    secret: I32
    guess: I32
  ) -> GuessHint

  port ConvertTempCtoF(
    celsius: F64
  ) -> F64

  passive component ChallengeRunner {
    sync input port runCalc: ComputeCalc
    sync input port runGuess: CheckGuess
    sync input port runTemp: ConvertTempCtoF

    command EVALUATE_ANSWER opcode 0x01
    command COMPUTE_FIB(n: U32) opcode 0x02
    command CHECK_PRIME(n: U32) opcode 0x03
    command COMPUTE_GCD(a: U32, b: U32) opcode 0x04

    telemetry AnswerValue: U32 id 0 update always
    telemetry LatestFib: U32 id 1 update on change
    telemetry PrimeFlag: bool id 2 update on change
    telemetry RangeStats: MinMaxPair id 3 update on change
    telemetry EvenFlag: bool id 4 update always

    event AnswerComputed(val: U32) severity activity high id 0 format "6 * 7 = {}"
    event GuessEvaluated(hint: GuessHint) severity activity low id 1 format "Guess hint: {}"
  }

}
