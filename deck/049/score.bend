def answer42():
  return 6 * 7

def fibonacci(n):
  bend i = 0, a = 0, b = 1:
    when i < n:
      return fork(i + 1, b, a + b)
    else:
      return a

def factorial(n):
  bend i = 1, acc = 1:
    when i <= n:
      return fork(i + 1, acc * i)
    else:
      return acc

def gcd(a, b):
  switch b:
    case 0:
      return a
    case _:
      return gcd(b, a % b)

def is_even(n):
  switch n % 2:
    case 0:
      return 1
    case _:
      return 0

def guess_check(guess, target):
  if guess < target:
    return -1
  elif guess > target:
    return 1
  else:
    return 0

def c_to_f(c):
  return (c * 9.0 / 5.0) + 32.0

def bin_to_dec(bits):
  fold bits with acc = 0:
    case List/Cons:
      return bits.tail(acc * 2 + bits.head)
    case List/Nil:
      return acc

def min_max_list(xs):
  match xs:
    case List/Cons:
      fold xs.tail with lo = xs.head, hi = xs.head:
        case List/Cons:
          new_lo = xs.head if xs.head < lo else lo
          new_hi = xs.head if xs.head > hi else hi
          return xs.tail(new_lo, new_hi)
        case List/Nil:
          return (lo, hi)
    case List/Nil:
      return (0, 0)

def calc(a, b, op):
  switch op:
    case 0:
      return a + b
    case 1:
      return a - b
    case 2:
      return a * b
    case _:
      return a / b

def main():
  bits = [1, 0, 1, 0, 1, 0]
  return (answer42(), fibonacci(8), factorial(6), gcd(42, 30), bin_to_dec(bits))
