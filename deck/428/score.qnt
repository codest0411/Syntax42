module syntax42 {
  pure val score: int = 6 * 7

  pure def fib(n: int): int = {
    1.to(n).foldl((0, 1), (p, _) => (p._2, p._1 + p._2))._1
  }

  pure def isPrime(n: int): bool = {
    n >= 2 and 2.to(n - 1).forall(d => d * d > n or n % d != 0)
  }

  pure def factorial(n: int): int = {
    1.to(n).foldl(1, (acc, x) => acc * x)
  }

  pure def binToDec(bits: List[int]): int = {
    bits.foldl(0, (acc, b) => acc * 2 + b)
  }

  pure def guessCheck(g: int, target: int): str = {
    if (g < target) "higher" else if (g > target) "lower" else "correct"
  }

  pure def minMax(xs: List[int]): (int, int) = {
    xs.foldl((xs[0], xs[0]), (mm, x) => (
      if (x < mm._1) x else mm._1,
      if (x > mm._2) x else mm._2
    ))
  }

  pure def cToF(c: int): int = c * 9 / 5 + 32
  pure def evenOrOdd(n: int): str = if (n % 2 == 0) "even" else "odd"

  pure def calc(a: int, b: int, op: str): int = {
    if (op == "+") a + b
    else if (op == "-") a - b
    else if (op == "*") a * b
    else a / b
  }

  var guess: int

  action init = {
    guess' = 38
  }

  action step = all {
    guess != score,
    guess' = if (guess < score) guess + 1 else guess - 1,
  }

  val inv = score == 42 and fib(10) == 55 and isPrime(29) and factorial(6) == 720
    and binToDec([1, 0, 1, 0, 1, 0]) == 42 and evenOrOdd(score) == "even"
    and calc(21, 2, "*") == 42 and minMax([9, 2, 7, 4, 1]) == (1, 9)
}
