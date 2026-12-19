symbol ℕ : TYPE;
symbol zero : ℕ;
symbol succ : ℕ → ℕ;

symbol add : ℕ → ℕ → ℕ;
rule add zero $y ↪ $y
with add (succ $x) $y ↪ succ (add $x $y);

symbol mul : ℕ → ℕ → ℕ;
rule mul zero _ ↪ zero
with mul (succ $x) $y ↪ add $y (mul $x $y);

symbol fact : ℕ → ℕ;
rule fact zero ↪ succ zero
with fact (succ $x) ↪ mul (succ $x) (fact $x);

symbol fib : ℕ → ℕ;
rule fib zero ↪ zero
with fib (succ zero) ↪ succ zero
with fib (succ (succ $n)) ↪ add (fib (succ $n)) (fib $n);

symbol 𝔹 : TYPE;
symbol true : 𝔹;
symbol false : 𝔹;

symbol even : ℕ → 𝔹;
rule even zero ↪ true
with even (succ zero) ↪ false
with even (succ (succ $n)) ↪ even $n;

symbol le : ℕ → ℕ → 𝔹;
rule le zero _ ↪ true
with le (succ _) zero ↪ false
with le (succ $x) (succ $y) ↪ le $x $y;

symbol sub : ℕ → ℕ → ℕ;
rule sub $x zero ↪ $x
with sub zero _ ↪ zero
with sub (succ $x) (succ $y) ↪ sub $x $y;

symbol n6 : ℕ ≔ succ (succ (succ (succ (succ (succ zero)))));
symbol n7 : ℕ ≔ succ n6;
symbol answer : ℕ ≔ mul n6 n7;

opaque symbol add_zero_r (n : ℕ) : π (eq (add n zero) n) ≔
begin
  induction
  { reflexivity }
  { assume x ih; simplify; rewrite ih; reflexivity }
end;
