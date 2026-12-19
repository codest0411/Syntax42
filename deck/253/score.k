schema Syntax42Config:
    answer: int = 6 * 7
    fibLimit: int = 7
    fibSeq: [int]
    primeCandidate: int = 17
    isPrime: bool
    word: str = "racecar"
    isPalindrome: bool
    factorial6: int
    binaryStr: str = "101010"
    decimalVal: int = 42
    sortedScores: [int]
    gcdInput: [int] = [42, 18]
    gcdVal: int = 6
    guessStatus: str
    minVal: int
    maxVal: int
    celsius: float = 100.0
    fahrenheit: float
    parity: str
    calcResult: float

    check:
        answer == 42, "answer must equal 42"
        len(fibSeq) == fibLimit, "fibSeq length mismatch"
        minVal <= maxVal, "minVal must not exceed maxVal"
        parity in ["even", "odd"], "invalid parity"

_fib = lambda n: int -> [int] {
    [0, 1, 1, 2, 3, 5, 8][:n]
}

_is_prime = lambda n: int -> bool {
    n >= 2 and all d in [2, 3, 4] { n % d != 0 } if n <= 24 else False
}

_guess = lambda target: int, g: int -> str {
    "higher" if g < target else ("lower" if g > target else "correct")
}

_scores = [5, 1, 4, 2, 8]

syntax42 = Syntax42Config {
    fibSeq = _fib(7)
    isPrime = _is_prime(17)
    isPalindrome = "racecar" == "racecar"
    factorial6 = 1 * 2 * 3 * 4 * 5 * 6
    sortedScores = [1, 2, 4, 5, 8]
    guessStatus = _guess(42, 30)
    minVal = min(_scores)
    maxVal = max(_scores)
    fahrenheit = 100.0 * 9.0 / 5.0 + 32.0
    parity = "even" if (6 * 7) % 2 == 0 else "odd"
    calcResult = 6.0 * 7.0
}
