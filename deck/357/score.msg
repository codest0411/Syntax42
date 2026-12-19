// Syntax42 Telemetry & Challenge Messages in OMNeT++ MSG
cplusplus {{
#include <string>
}}

enum GuessVerdict {
    GUESS_HIGHER = 1;
    GUESS_CORRECT = 0;
    GUESS_LOWER = -1;
};

enum CalcOperator {
    OP_ADD = 0;
    OP_SUB = 1;
    OP_MUL = 2;
    OP_DIV = 3;
};

struct MinMaxStats {
    int minValue;
    int maxValue;
};

packet Syntax42Challenge {
    int answer = 42;
    int fibIndex = 10;
    int fibResult = 55;
    bool isPrime = true;
    bool isPalindrome = true;
    long factorial = 720;
    string binaryInput = "101010";
    int sortedValues[];
    int gcdResult = 6;
    int verdict @enum(GuessVerdict) = GUESS_CORRECT;
    MinMaxStats bounds;
    double tempCelsius = 25.0;
    double tempFahrenheit = 77.0;
    bool evenFlag = true;
}

message CalcRequest {
    double lhs;
    double rhs;
    int op @enum(CalcOperator);
}

message CalcResponse extends CalcRequest {
    double result;
    bool valid = true;
}
