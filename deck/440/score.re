let fib = n => {
  let rec aux = (k, a, b) => k == 0 ? a : aux(k - 1, b, a + b);
  aux(n, 0, 1);
};

let isPrime = n => {
  let rec check = d => d * d > n ? true : n mod d == 0 ? false : check(d + 1);
  n >= 2 && check(2);
};

let reverseStr = s => {
  let len = String.length(s);
  String.init(len, i => s.[len - 1 - i]);
};

let isPalindrome = s => s == reverseStr(s);
let rec factorial = n => n <= 1 ? 1 : n * factorial(n - 1);

let binToDec = b => {
  let acc = ref(0);
  String.iter(c => acc := acc^ * 2 + (c == '1' ? 1 : 0), b);
  acc^;
};

let sortNums = xs => List.sort(compare, xs);
let rec gcd = (a, b) => b == 0 ? a : gcd(b, a mod b);
let guessCheck = (g, target) => g < target ? "higher" : g > target ? "lower" : "correct";

let minMax = xs => {
  let s = sortNums(xs);
  (List.hd(s), List.hd(List.rev(s)));
};

let charFreq = s => {
  let tbl = Hashtbl.create(16);
  String.iter(c => {
    let n = try (Hashtbl.find(tbl, c)) { | Not_found => 0 };
    Hashtbl.replace(tbl, c, n + 1);
  }, s);
  tbl;
};

let cToF = c => c *. 9.0 /. 5.0 +. 32.0;
let fToC = f => (f -. 32.0) *. 5.0 /. 9.0;
let evenOrOdd = n => n mod 2 == 0 ? "even" : "odd";

let calc = (a, b, op) =>
  switch (op) {
  | '+' => a +. b
  | '-' => a -. b
  | '*' => a *. b
  | '/' => b != 0.0 ? a /. b : 0.0
  | _ => 0.0
  };

let () = {
  let nums = [9, 2, 7, 4, 1];
  let (lo, hi) = minMax(nums);
  let freq = charFreq("syntax42");
  Printf.printf("score=%d fib=%d prime=%B pal=%B\n", 6 * 7, fib(10), isPrime(29), isPalindrome("radar"));
  Printf.printf("fact=%d rev=%s bin=%d sorted0=%d\n", factorial(6), reverseStr("reason"), binToDec("101010"), List.hd(sortNums(nums)));
  Printf.printf("gcd=%d guess=%s min=%d max=%d freq4=%d\n", gcd(48, 18), guessCheck(40, 42), lo, hi, Hashtbl.find(freq, '4'));
  Printf.printf("c2f=%.1f f2c=%.1f parity=%s calc=%.1f\n", cToF(100.0), fToC(212.0), evenOrOdd(42), calc(21.0, 2.0, '*'));
};
