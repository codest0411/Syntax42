def answer = { -> 6 * 7 }

def fibonacci = { int n ->
    def seq = []
    def (a, b) = [0, 1]
    n.times { seq << a; (a, b) = [b, a + b] }
    seq
}

def isPrime = { int n ->
    n >= 2 && (2..Math.max(2, (int) Math.sqrt(n))).every { d -> n == d || n % d != 0 }
}

def reverseStr = { String s -> s.reverse() }
def isPalindrome = { String s -> s == s.reverse() }
def factorial = { int n -> (1..Math.max(1, n)).inject(1L) { acc, i -> acc * i } }
def binToDec = { String bits -> Integer.parseInt(bits, 2) }
def sortNums = { List<Integer> xs -> xs.toSorted() }

def gcd
gcd = { int a, int b -> b == 0 ? a : gcd(b, a % b) }

def guessCheck = { int secret, int guess ->
    guess < secret ? 'higher' : (guess > secret ? 'lower' : 'correct')
}

def minMax = { List<Integer> xs -> [xs.min(), xs.max()] }
def charFreq = { String s -> s.toList().countBy { it } }
def cToF = { double c -> c * 9.0 / 5.0 + 32.0 }
def fToC = { double f -> (f - 32.0) * 5.0 / 9.0 }
def evenOrOdd = { int n -> n % 2 == 0 ? 'even' : 'odd' }

def calc = { String op, double a, double b ->
    switch (op) {
        case '+': return a + b
        case '-': return a - b
        case '*': return a * b
        case '/': return b != 0 ? a / b : Double.NaN
        default: throw new IllegalArgumentException("Unknown op: $op")
    }
}

println([
    answer: answer(),
    fib: fibonacci(8),
    prime: isPrime(29),
    pal: isPalindrome('racecar'),
    fact: factorial(6),
    rev: reverseStr('Syntax42'),
    dec: binToDec('101010'),
    sorted: sortNums([42, 7, 19, 3, 25]),
    gcd: gcd(84, 30),
    guess: guessCheck(42, 30),
    minMax: minMax([42, 7, 19, 3, 25]),
    freq: charFreq('syntax42'),
    tempF: cToF(20),
    tempC: fToC(68),
    parity: evenOrOdd(42),
    calc: calc('*', 6, 7)
])
