$version: "2.0"

namespace syntax42.game

service Syntax42Service {
    version: "1.0.0"
    operations: [
        ComputeScore,
        CheckNumber,
        AnalyzeText,
        ProcessArray,
        ConvertTemperature,
        Calculate
    ]
}

@readonly
operation ComputeScore {
    output := {
        @required
        score: Integer
    }
}

@readonly
operation CheckNumber {
    input := {
        @required
        value: Integer
        secret: Integer
    }
    output := {
        @required
        isPrime: Boolean
        @required
        parity: Parity
        @required
        factorial: Long
        @required
        fibonacci: LongList
        guessHint: GuessHint
    }
}

@readonly
operation AnalyzeText {
    input := {
        @required
        text: String
        binaryBits: String
    }
    output := {
        @required
        reversed: String
        @required
        isPalindrome: Boolean
        @required
        charFrequency: CharCountMap
        decimalValue: Long
    }
}

@readonly
operation ProcessArray {
    input := {
        @required
        numbers: IntList
        pairA: Integer
        pairB: Integer
    }
    output := {
        @required
        sorted: IntList
        @required
        min: Integer
        @required
        max: Integer
        gcd: Integer
    }
}

@readonly
operation ConvertTemperature {
    input := {
        celsius: Double
        fahrenheit: Double
    }
    output := {
        celsius: Double
        fahrenheit: Double
    }
}

@readonly
operation Calculate {
    input := {
        @required
        left: Double
        @required
        op: CalcOp
        @required
        right: Double
    }
    output := {
        @required
        result: Double
    }
    errors: [DivisionByZeroError]
}

@error("client")
structure DivisionByZeroError {
    @required
    message: String
}

enum GuessHint { HIGHER, LOWER, CORRECT }
enum Parity { EVEN, ODD }
enum CalcOp { ADD, SUB, MUL, DIV }

list IntList { member: Integer }
list LongList { member: Long }
map CharCountMap { key: String, value: Integer }
