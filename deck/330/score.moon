answer = -> 6 * 7

fib = (n) ->
  a, b = 0, 1
  for _ = 1, n
    a, b = b, a + b
  a

is_prime = (n) ->
  return false if n < 2
  d = 2
  while d * d <= n
    return false if n % d == 0
    d += 1
  true

reverse_str = (s) -> string.reverse s
is_palindrome = (s) -> s == string.reverse s

factorial = (n) ->
  r = 1
  for i = 2, n
    r *= i
  r

bin_to_dec = (bits) -> tonumber bits, 2

sort_list = (xs) ->
  copy = [v for v in *xs]
  table.sort copy
  copy

gcd = (a, b) ->
  while b != 0
    a, b = b, a % b
  math.abs a

guess_check = (secret, guess) ->
  if guess < secret then "higher"
  elseif guess > secret then "lower"
  else "correct"

min_max = (xs) ->
  mn, mx = xs[1], xs[1]
  for v in *xs
    mn = v if v < mn
    mx = v if v > mx
  mn, mx

char_freq = (s) ->
  counts = {}
  for i = 1, #s
    ch = s\sub i, i
    counts[ch] = (counts[ch] or 0) + 1
  counts

c_to_f = (c) -> c * 9 / 5 + 32
f_to_c = (f) -> (f - 32) * 5 / 9
is_even = (n) -> n % 2 == 0

calc = (a, b, op) ->
  switch op
    when "+" then a + b
    when "-" then a - b
    when "*" then a * b
    when "/" then if b != 0 then a / b else nil

nums = {9, 3, 7, 1, 5}
mn, mx = min_max nums
cf = char_freq "moonscript"
print answer!, fib(10), is_prime(17), is_palindrome("radar"), factorial(6)
print reverse_str("Moon"), bin_to_dec("101010"), table.concat(sort_list(nums), ","), gcd(84, 30)
print guess_check(42, 40), mn, mx, cf.o, c_to_f(25), f_to_c(77), is_even(42), calc(6, 7, "*")
