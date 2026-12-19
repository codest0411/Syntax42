const answer42: int;
axiom answer42 == 6 * 7;

function fib(n: int): int;
axiom fib(0) == 0;
axiom fib(1) == 1;
axiom (forall n: int :: n >= 2 ==> fib(n) == fib(n - 1) + fib(n - 2));

function fact(n: int): int;
axiom fact(0) == 1;
axiom (forall n: int :: n >= 1 ==> fact(n) == n * fact(n - 1));

function isEven(n: int): bool { n mod 2 == 0 }
function cToF(c: int): int { (c * 9) div 5 + 32 }

procedure ComputeAnswer() returns (res: int)
  ensures res == 42;
{
  res := 6 * 7;
  assert isEven(res);
}

procedure Factorial(n: int) returns (acc: int)
  requires n >= 0;
  ensures acc == fact(n);
{
  var i: int;
  acc := 1;
  i := 1;
  while (i <= n)
    invariant 1 <= i && i <= n + 1;
    invariant acc == fact(i - 1);
  {
    acc := acc * i;
    i := i + 1;
  }
}

procedure Gcd(x: int, y: int) returns (g: int)
  requires x > 0 && y >= 0;
  ensures g > 0;
{
  var a: int;
  var b: int;
  var t: int;
  a := x;
  b := y;
  while (b != 0)
    invariant a > 0 && b >= 0;
  {
    t := a mod b;
    a := b;
    b := t;
  }
  g := a;
}

procedure GuessCheck(guess: int, target: int) returns (hint: int)
  ensures (guess < target ==> hint == -1)
       && (guess > target ==> hint == 1)
       && (guess == target ==> hint == 0);
{
  if (guess < target) {
    hint := -1;
  } else if (guess > target) {
    hint := 1;
  } else {
    hint := 0;
  }
}

procedure ArrayMinMax(a: [int]int, n: int) returns (lo: int, hi: int)
  requires n > 0;
  ensures (forall k: int :: 0 <= k && k < n ==> lo <= a[k] && a[k] <= hi);
{
  var i: int;
  lo := a[0];
  hi := a[0];
  i := 1;
  while (i < n)
    invariant 1 <= i && i <= n;
    invariant (forall k: int :: 0 <= k && k < i ==> lo <= a[k] && a[k] <= hi);
  {
    if (a[i] < lo) { lo := a[i]; }
    if (a[i] > hi) { hi := a[i]; }
    i := i + 1;
  }
}
