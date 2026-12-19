type storage = {
  score: int,
  fib_val: int,
  gcd_val: int,
  guess_hint: string,
  temp_f: int,
  parity: string,
};

type action =
  | ComputeScore
  | Fib(int)
  | Guess(int)
  | Gcd((int, int))
  | CtoF(int)
  | Calc((int, int, string));

let rec fib_loop = ((n, a, b): (int, int, int)): int =>
  if (n <= 0) { a; } else { fib_loop((n - 1, b, a + b)); };

let rec gcd = ((a, b): (int, int)): int =>
  if (b == 0) { a; } else { gcd((b, int(a mod b))); };

let even_or_odd = (n: int): string =>
  if (n mod 2 == 0n) { "even"; } else { "odd"; };

let guess_check = ((g, tgt): (int, int)): string =>
  if (g < tgt) { "higher"; } else if (g > tgt) { "lower"; } else { "correct"; };

let calc = ((a, b, op): (int, int, string)): int =>
  if (op == "+") { a + b; }
  else if (op == "-") { a - b; }
  else if (op == "*") { a * b; }
  else { a / b; };

let main = ((p, s): (action, storage)): (list(operation), storage) => {
  let next = switch (p) {
  | ComputeScore => { ...s, score: 6 * 7, parity: even_or_odd(6 * 7) }
  | Fib(n) => { ...s, fib_val: fib_loop((n, 0, 1)) }
  | Guess(g) => { ...s, guess_hint: guess_check((g, s.score)) }
  | Gcd((a, b)) => { ...s, gcd_val: gcd((a, b)) }
  | CtoF(c) => { ...s, temp_f: (c * 9) / 5 + 32 }
  | Calc((a, b, op)) => { ...s, score: calc((a, b, op)) }
  };
  (([] : list(operation)), next);
};
