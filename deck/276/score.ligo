type action is
| Multiply of int * int
| Fib of int
| Factorial of int
| Gcd of int * int
| Parity of int
| TempCtoF of int

type storage is record [
  last_answer : int;
  parity_flag : string;
  fib_list    : list (int);
]

function fib_seq (const n : int) : list (int) is
block {
  var out : list (int) := list [];
  var a : int := 0;
  var b : int := 1;
  for i := 1 to n block {
    out := a # out;
    const nxt : int = a + b;
    a := b;
    b := nxt;
  }
} with out

function factorial (const n : int) : int is
block {
  var acc : int := 1;
  for i := 2 to n block {
    acc := acc * i;
  }
} with acc

function gcd (const x0 : int; const y0 : int) : int is
block {
  var a : int := x0;
  var b : int := y0;
  while b =/= 0 block {
    const r : int = int (a mod b);
    a := b;
    b := r;
  }
} with a

function main (const act : action; var store : storage) : list (operation) * storage is
block {
  case act of [
  | Multiply (p) -> store.last_answer := p.0 * p.1
  | Fib (n) -> store.fib_list := fib_seq (n)
  | Factorial (n) -> store.last_answer := factorial (n)
  | Gcd (p) -> store.last_answer := gcd (p.0, p.1)
  | Parity (n) -> store.parity_flag := if (n mod 2) = 0n then "even" else "odd"
  | TempCtoF (c) -> store.last_answer := (c * 9) / 5 + 32
  ];
} with ((nil : list (operation)), store)
