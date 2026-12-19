settings {
    "main": {
        "description": "Syntax42 Overwatch Workshop Suite",
        "modeName": "Syntax42"
    }
}

globalvar answer = 0
globalvar fib10 = 0
globalvar prime17 = false
globalvar fact6 = 1
globalvar gcdVal = 1
globalvar sortedNums = [9, 3, 7, 1, 5]
globalvar tempF = 0

playervar lastGuess = 40
playervar guessHint = ""

def fib(n):
    a = 0
    b = 1
    for i in range(n):
        t = a + b
        a = b
        b = t
    return a

def isPrime(n):
    if n < 2:
        return false
    d = 2
    while d * d <= n:
        if n % d == 0:
            return false
        d += 1
    return true

def factorial(n):
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r

def gcd(a, b):
    while b != 0:
        t = a % b
        a = b
        b = t
    return abs(a)

def cToF(c):
    return c * 9 / 5 + 32

rule "Initialize Syntax42":
    @Event global
    answer = 6 * 7
    fib10 = fib(10)
    prime17 = isPrime(17)
    fact6 = factorial(6)
    gcdVal = gcd(84, 30)
    sortedNums = sorted(sortedNums)
    tempF = cToF(25)

rule "Evaluate Player Guess":
    @Event eachPlayer
    @Condition eventPlayer.hasSpawned()
    if eventPlayer.lastGuess < answer:
        eventPlayer.guessHint = "higher"
    elif eventPlayer.lastGuess > answer:
        eventPlayer.guessHint = "lower"
    else:
        eventPlayer.guessHint = "correct"
    smallMessage(eventPlayer, "42={0} Fib={1} Min={2} Max={3} {4}".format(
        answer, fib10, min(sortedNums), max(sortedNums), eventPlayer.guessHint))
