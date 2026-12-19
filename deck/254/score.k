module SYNTAX42-SYNTAX
  imports INT-SYNTAX
  imports BOOL-SYNTAX
  imports STRING-SYNTAX

  syntax Exp ::= Int
               | Exp "+" Exp [left, strict]
               | Exp "-" Exp [left, strict]
               | Exp "*" Exp [left, strict]
               | Exp "/" Exp [left, strict]
               | "fib" "(" Int ")"
               | "fact" "(" Int ")"
               | "gcd" "(" Int "," Int ")"
               | "even" "(" Int ")"
               | "guess" "(" Int "," Int ")"
endmodule

module SYNTAX42
  imports SYNTAX42-SYNTAX
  imports INT
  imports BOOL
  imports STRING

  rule A:Int + B:Int => A +Int B
  rule A:Int - B:Int => A -Int B
  rule A:Int * B:Int => A *Int B
  rule A:Int / B:Int => A /Int B requires B =/=Int 0

  rule fib(0) => 0
  rule fib(1) => 1
  rule fib(N) => fib(N -Int 1) +Int fib(N -Int 2) requires N >Int 1

  rule fact(N) => 1 requires N <=Int 1
  rule fact(N) => N *Int fact(N -Int 1) requires N >Int 1

  rule gcd(A, 0) => A
  rule gcd(A, B) => gcd(B, A modInt B) requires B =/=Int 0

  rule even(N) => N modInt 2 ==Int 0

  rule guess(T, G) => "higher"  requires G <Int T
  rule guess(T, G) => "lower"   requires G >Int T
  rule guess(T, G) => "correct" requires G ==Int T
endmodule
