function answer() { 6 * 7 }

function fib(n) {
  recursive function loop(k, a, b) {
    if (k <= 0) a else loop(k - 1, b, a + b)
  }
  loop(n, 0, 1)
}

function is_prime(n) {
  recursive function check(d) {
    if (d * d > n) true
    else if (mod(n, d) == 0) false
    else check(d + 1)
  }
  n >= 2 && check(2)
}

function reverse_str(s) {
  List.fold(function(c, acc) { "{c}{acc}" }, String.explode(s), "")
}

function is_palindrome(s) { s == reverse_str(s) }

function factorial(n) {
  recursive function loop(k, acc) { if (k <= 1) acc else loop(k - 1, acc * k) }
  loop(n, 1)
}

function bin_to_dec(bits) {
  List.fold(function(c, acc) { acc * 2 + (if (c == "1") 1 else 0) },
            String.explode(bits), 0)
}

function sort_nums(xs) { List.sort(xs) }

recursive function gcd(a, b) {
  if (b == 0) Int.abs(a) else gcd(b, mod(a, b))
}

function guess_check(secret, guess) {
  if (guess < secret) "higher" else if (guess > secret) "lower" else "correct"
}

function min_max(xs) {
  match (xs) {
    case []: (0, 0)
    case [h | t]: List.fold(function(x, (mn, mx)) { (min(mn, x), max(mx, x)) }, t, (h, h))
  }
}

function char_freq(s) {
  List.fold(function(c, m) { Map.add(c, Option.default(0, Map.get(c, m)) + 1, m) },
            String.explode(s), Map.empty)
}

function c_to_f(c) { c * 9.0 / 5.0 + 32.0 }
function f_to_c(f) { (f - 32.0) * 5.0 / 9.0 }
function is_even(n) { mod(n, 2) == 0 }

function calc(a, b, op) {
  match (op) {
    case "+": a + b
    case "-": a - b
    case "*": a * b
    case "/": if (b != 0.0) a / b else 0.0
    default: 0.0
  }
}

Server.start(Server.http, [
  {title: "Syntax42", page: function() {
    nums = [9, 3, 7, 1, 5]
    (mn, mx) = min_max(nums)
    _ = char_freq("opa")
    <>Answer: {answer()} | Fib(10): {fib(10)} | Prime(17): {is_prime(17)} |
      Pal: {is_palindrome("radar")} | Fact(6): {factorial(6)} | Rev: {reverse_str("Opa")} |
      Bin: {bin_to_dec("101010")} | Sorted: {List.to_string(sort_nums(nums))} |
      GCD: {gcd(84, 30)} | Guess: {guess_check(42, 40)} | MinMax: {mn}/{mx} |
      25C: {c_to_f(25.0)}F | 77F: {f_to_c(77.0)}C | Even: {is_even(42)} | Calc: {calc(6.0, 7.0, "*")}</>
  }}
])
