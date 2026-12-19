{ }:
let
  answer = 6 * 7;

  fib = n:
    let
      step = acc: _: { a = acc.b; b = acc.a + acc.b; };
      res = builtins.foldl' step { a = 0; b = 1; } (builtins.genList (i: i) n);
    in res.a;

  isPrime = n:
    n >= 2 && builtins.all (d: (n / d) * d != n)
      (builtins.genList (i: i + 2) (if n > 2 then n - 2 else 0));

  charsOf = s:
    builtins.genList (i: builtins.substring i 1 s) (builtins.stringLength s);

  reverseStr = s:
    let
      len = builtins.stringLength s;
      rev = builtins.genList (i: builtins.substring (len - 1 - i) 1 s) len;
    in builtins.concatStringsSep "" rev;

  isPalindrome = s: s == reverseStr s;

  factorial = n:
    builtins.foldl' (acc: x: acc * x) 1 (builtins.genList (i: i + 1) n);

  binToDec = bits:
    builtins.foldl' (acc: c: acc * 2 + (if c == "1" then 1 else 0)) 0 (charsOf bits);

  sortNums = builtins.sort (a: b: a < b);

  gcd = a: b:
    let rem = a - (a / b) * b;
    in if b == 0 then a else gcd b rem;

  guessCheck = secret: guess:
    if guess < secret then "higher"
    else if guess > secret then "lower"
    else "correct";

  minMax = xs:
    let sorted = sortNums xs;
    in { min = builtins.head sorted; max = builtins.elemAt sorted (builtins.length sorted - 1); };

  cToF = c: c * 9.0 / 5.0 + 32.0;
  fToC = f: (f - 32.0) * 5.0 / 9.0;
  isEven = n: (n / 2) * 2 == n;

  nums = [ 9 3 7 1 5 ];
in
{
  inherit answer;
  fib10 = fib 10;
  prime17 = isPrime 17;
  palindromeRadar = isPalindrome "radar";
  fact6 = factorial 6;
  reversed = reverseStr "Nix";
  bin101010 = binToDec "101010";
  sorted = sortNums nums;
  gcd84_30 = gcd 84 30;
  guess40 = guessCheck 42 40;
  minMaxNums = minMax nums;
  temp25C = cToF 25.0;
  temp77F = fToC 77.0;
  even42 = isEven 42;
}
