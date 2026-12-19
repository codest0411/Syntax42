local multiply(a, b) = a * b;

local fibonacci(n) =
  local step(acc, rem) =
    if rem <= 0 then acc
    else
      local len = std.length(acc);
      local nxt = if len == 0 then 0 else if len == 1 then 1 else acc[len - 1] + acc[len - 2];
      step(acc + [nxt], rem - 1);
  step([], n);

local isPrime(n) =
  if n < 2 then false
  else std.length([d for d in std.range(2, std.floor(std.sqrt(n))) if n % d == 0]) == 0;

local revStr(s) =
  local chars = std.stringChars(s);
  std.join('', std.reverse(chars));

local isPalindrome(s) =
  local lower = std.asciiLower(s);
  lower == revStr(lower);

local factorial(n) =
  if n <= 1 then 1 else n * factorial(n - 1);

local binToDec(bits) =
  std.foldl(function(acc, ch) acc * 2 + (if ch == '1' then 1 else 0), std.stringChars(bits), 0);

local sortNums(xs) = std.sort(xs);

local gcd(a, b) =
  if b == 0 then a else gcd(b, a % b);

local guessCheck(target, guess) =
  if guess < target then 'higher'
  else if guess > target then 'lower'
  else 'correct';

local minMax(xs) = {
  min: std.foldl(std.min, xs[1:], xs[0]),
  max: std.foldl(std.max, xs[1:], xs[0]),
};

local charFreq(s) =
  local chars = std.stringChars(s);
  local uniq = std.set(chars);
  { [c]: std.length([x for x in chars if x == c]) for c in uniq };

local cToF(c) = c * 9 / 5 + 32;
local fToC(f) = (f - 32) * 5 / 9;
local evenOrOdd(n) = if n % 2 == 0 then 'even' else 'odd';

local calc(a, op, b) =
  if op == '+' then a + b
  else if op == '-' then a - b
  else if op == '*' then a * b
  else if op == '/' then (if b == 0 then null else a / b)
  else error 'Unsupported operator: ' + op;

{
  mul: multiply(6, 7),
  fib: fibonacci(7),
  prime17: isPrime(17),
  palindrome: isPalindrome('racecar'),
  factorial6: factorial(6),
  reverse: revStr('syntax'),
  binToDec: binToDec('101010'),
  sorted: sortNums([5, 1, 4, 2, 8]),
  gcd: gcd(42, 18),
  guess: guessCheck(42, 30),
  minMax: minMax([9, 2, 7, 4]),
  charFreq: charFreq('banana'),
  temp: { cToF: cToF(100), fToC: fToC(212) },
  parity: evenOrOdd(42),
  calc: calc(6, '*', 7),
}
