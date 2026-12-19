package Syntax42 {
    private import ScalarValues::*;

    datatype GuessStatus {
        feature label : String;
    }

    function multiply(in a : Integer, in b : Integer) : Integer {
        return a * b;
    }

    function isEven(in n : Integer) : Boolean {
        return (n % 2) == 0;
    }

    function factorial(in n : Integer) : Integer {
        return if n <= 1 ? 1 else n * factorial(n - 1);
    }

    function fib(in n : Integer) : Integer {
        return if n <= 1 ? n else fib(n - 1) + fib(n - 2);
    }

    function gcd(in a : Integer, in b : Integer) : Integer {
        return if b == 0 ? a else gcd(b, a % b);
    }

    function cToF(in c : Real) : Real {
        return c * 9.0 / 5.0 + 32.0;
    }

    function fToC(in f : Real) : Real {
        return (f - 32.0) * 5.0 / 9.0;
    }

    function guessCheck(in target : Integer, in guess : Integer) : String {
        return if guess < target ? "higher" else if guess > target ? "lower" else "correct";
    }

    function calc(in a : Real, in op : String, in b : Real) : Real {
        return if op == "+" ? a + b
          else if op == "-" ? a - b
          else if op == "*" ? a * b
          else if op == "/" ? a / b
          else 0.0;
    }

    classifier ScoreSummary {
        feature answer : Integer = multiply(6, 7);
        feature fact6 : Integer = factorial(6);
        feature fib6 : Integer = fib(6);
        feature gcd42_18 : Integer = gcd(42, 18);
        feature boilingF : Real = cToF(100.0);
        feature even42 : Boolean = isEven(42);
    }
}
