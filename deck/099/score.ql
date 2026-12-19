import python

int answer() { result = 6 * 7 }

bindingset[n]
int fib(int n) {
  n = 0 and result = 0
  or
  n = 1 and result = 1
  or
  n > 1 and n <= 12 and result = fib(n - 1) + fib(n - 2)
}

bindingset[n]
predicate isPrime(int n) {
  n >= 2 and
  not exists(int d | d in [2 .. n - 1] | d * d <= n and n % d = 0)
}

bindingset[n]
int factorial(int n) {
  n <= 1 and result = 1
  or
  n > 1 and n <= 10 and result = n * factorial(n - 1)
}

bindingset[a, b]
int gcd(int a, int b) {
  b = 0 and result = a
  or
  b != 0 and result = gcd(b, a % b)
}

bindingset[target, guess]
string guessCheck(int target, int guess) {
  guess < target and result = "higher"
  or
  guess > target and result = "lower"
  or
  guess = target and result = "correct"
}

bindingset[c]
float cToF(float c) { result = c * 9.0 / 5.0 + 32.0 }

bindingset[n]
string evenOrOdd(int n) {
  n % 2 = 0 and result = "even"
  or
  n % 2 != 0 and result = "odd"
}

bindingset[op, a, b]
float calc(string op, float a, float b) {
  op = "+" and result = a + b
  or op = "-" and result = a - b
  or op = "*" and result = a * b
  or op = "/" and b != 0.0 and result = a / b
}

from int n
where n in [2, 7, 29, 42]
select n,
  answer() as ans,
  if isPrime(n) then "prime" else "composite" as primality,
  evenOrOdd(n) as parity,
  guessCheck(42, n) as guess,
  gcd(84, n) as gcd84,
  cToF(n) as tempF
