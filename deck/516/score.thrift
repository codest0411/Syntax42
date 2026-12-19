namespace py syntax42
namespace go syntax42
namespace ts syntax42

const i32 TARGET_SCORE = 42

enum GuessHint {
    HIGHER = 1,
    LOWER = 2,
    CORRECT = 3
}

enum CalcOp {
    ADD = 1,
    SUB = 2,
    MUL = 3,
    DIV = 4
}

struct MinMax {
    1: required i32 minVal,
    2: required i32 maxVal
}

exception DivisionByZero {
    1: string message
}

service Syntax42Service {
    i32 computeScore(),
    list<i64> fibonacci(1: i32 count),
    bool isPrime(1: i64 n),
    bool isPalindrome(1: string text),
    i64 factorial(1: i32 n),
    string reverseString(1: string text),
    i64 binToDec(1: string bits),
    list<i32> sortNumbers(1: list<i32> nums),
    i64 gcd(1: i64 a, 2: i64 b),
    GuessHint guessCheck(1: i32 guess, 2: i32 secret = 42),
    MinMax arrayMinMax(1: list<i32> nums),
    map<string, i32> charFrequency(1: string text),
    double celsiusToFahrenheit(1: double c),
    double fahrenheitToCelsius(1: double f),
    string evenOrOdd(1: i64 n),
    double calculate(1: double a, 2: CalcOp op, 3: double b) throws (1: DivisionByZero err)
}
