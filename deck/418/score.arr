import lists as L
import string-dict as SD

fun fib(n :: Number) -> Number:
  fun loop(k, a, b): if k == 0: a else: loop(k - 1, b, a + b) end end
  loop(n, 0, 1)
end

fun is-prime(n :: Number) -> Boolean:
  if n < 2: false
  else:
    fun check(d):
      if (d * d) > n: true
      else if num-modulo(n, d) == 0: false
      else: check(d + 1)
      end
    end
    check(2)
  end
end

fun reverse-str(s :: String) -> String:
  string-implode(L.reverse(string-explode(s)))
end

fun is-palindrome(s :: String) -> Boolean: s == reverse-str(s) end
fun factorial(n :: Number) -> Number: if n <= 1: 1 else: n * factorial(n - 1) end end

fun bin-to-dec(b :: String) -> Number:
  L.foldl(lam(acc, ch): (acc * 2) + if ch == "1": 1 else: 0 end end, 0, string-explode(b))
end

fun sort-nums(xs :: List<Number>) -> List<Number>: L.sort(xs) end
fun gcd(a :: Number, b :: Number) -> Number: if b == 0: a else: gcd(b, num-modulo(a, b)) end end

fun guess-check(g :: Number, target :: Number) -> String:
  ask:
    | g < target then: "higher"
    | g > target then: "lower"
    | otherwise: "correct"
  end
end

fun min-max(xs :: List<Number>):
  s = L.sort(xs)
  {s.first, s.last()}
end

fun char-freq(s :: String):
  L.foldl(lam(d, ch): d.set(ch, d.get(ch).or-else(0) + 1) end, [SD.string-dict:], string-explode(s))
end

fun c-to-f(c :: Number) -> Number: ((c * 9) / 5) + 32 end
fun f-to-c(f :: Number) -> Number: ((f - 32) * 5) / 9 end
fun even-or-odd(n :: Number) -> String: if num-modulo(n, 2) == 0: "even" else: "odd" end end

fun calc(a :: Number, b :: Number, op :: String) -> Number:
  ask:
    | op == "+" then: a + b
    | op == "-" then: a - b
    | op == "*" then: a * b
    | op == "/" then: a / b
  end
end

check:
  (6 * 7) is 42
  fib(10) is 55
  is-prime(29) is true
  is-palindrome("radar") is true
  factorial(6) is 720
  reverse-str("pyret") is "teryp"
  bin-to-dec("101010") is 42
  sort-nums([list: 9, 2, 7, 4, 1]) is [list: 1, 2, 4, 7, 9]
  gcd(48, 18) is 6
  guess-check(40, 42) is "higher"
  min-max([list: 9, 2, 7, 4, 1]) is {1, 9}
  char-freq("syntax42").get-value("4") is 1
  c-to-f(100) is 212
  f-to-c(212) is 100
  even-or-odd(42) is "even"
  calc(21, 2, "*") is 42
end
