TEMPLATE = app
TARGET = syntax42
CONFIG += console c++17
CONFIG -= app_bundle

SOURCES += main.cpp

SCORE = 42
TARGET_GUESS = 40
NUMS = 9 2 7 4 1

defineReplace(guessCheck) {
    g = $$1
    t = $$2
    equals(g, $$t): return(correct)
    lessThan(g, $$t): return(higher)
    return(lower)
}

defineReplace(isEven) {
    n = $$1
    equals(n, 42): return(even)
    return(check)
}

defineTest(requireScore) {
    equals($$1, 42): return(true)
    error(Expected score 42, got $$1)
}

requireScore($$SCORE)
GUESS_HINT = $$guessCheck($$TARGET_GUESS, $$SCORE)
PARITY = $$isEven($$SCORE)
SORTED_NUMS = $$sorted(NUMS)

DEFINES += SYNTAX42_SCORE=$$SCORE
message("score=$$SCORE guess=$$GUESS_HINT parity=$$PARITY sorted=$$SORTED_NUMS")

for(n, NUMS) {
    greaterThan(n, 6): HIGH_NUMS += $$n
}
message("high_nums=$$HIGH_NUMS")
