require import AllCore IntDiv List.

op answer : int = 6 * 7.

op fib_step (p : int * int) : int * int = (p.`2, p.`1 + p.`2).
op fib (n : int) : int = (iter n fib_step (0, 1)).`1.

op factorial (n : int) : int =
  foldl (fun acc i => acc * i) 1 (iota_ 1 n).

op bin_to_dec (bits : int list) : int =
  foldl (fun acc b => acc * 2 + b) 0 bits.

op is_even (n : int) : bool = n %% 2 = 0.
op c_to_f (c : int) : int = (c * 9) %/ 5 + 32.
op f_to_c (f : int) : int = ((f - 32) * 5) %/ 9.

op guess_check (target g : int) : int =
  if g < target then -1 else if g > target then 1 else 0.

op min_list (xs : int list) : int =
  foldl min (head 0 xs) xs.

op max_list (xs : int list) : int =
  foldl max (head 0 xs) xs.

module Syntax42 = {
  proc gcd(a0 b0 : int) : int = {
    var a, b, t : int;
    a <- a0;
    b <- b0;
    while (b <> 0) {
      t <- a %% b;
      a <- b;
      b <- t;
    }
    return a;
  }

  proc calc(op a b : int) : int = {
    var r : int;
    if (op = 0) { r <- a + b; }
    else { if (op = 1) { r <- a - b; }
    else { if (op = 2) { r <- a * b; }
    else { r <- if b <> 0 then a %/ b else 0; } } }
    return r;
  }
}.

lemma answer_is_42 : answer = 42.
proof. smt. qed.

lemma even_42 : is_even answer.
proof. smt. qed.
