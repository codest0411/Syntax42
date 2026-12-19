From Coq Require Import Arith Bool List Ascii String.
Import ListNotations.

Definition score : nat := 6 * 7.

Fixpoint fib (n : nat) : nat :=
  match n with
  | 0 => 0
  | S n' =>
      match n' with
      | 0 => 1
      | S n'' => fib n' + fib n''
      end
  end.

Fixpoint has_divisor (n d fuel : nat) : bool :=
  match fuel with
  | 0 => false
  | S f =>
      if n <=? d then false
      else if (n mod d) =? 0 then true
      else has_divisor n (S d) f
  end.

Definition is_prime (n : nat) : bool :=
  if n <? 2 then false else negb (has_divisor n 2 n).

Fixpoint factorial (n : nat) : nat :=
  match n with
  | 0 => 1
  | S k => n * factorial k
  end.

Fixpoint rev_str (s : string) : string :=
  match s with
  | EmptyString => EmptyString
  | String c rest => rev_str rest ++ String c EmptyString
  end.

Definition is_palindrome (s : string) : bool :=
  String.eqb s (rev_str s).

Fixpoint bin_to_dec (s : string) (acc : nat) : nat :=
  match s with
  | EmptyString => acc
  | String c rest =>
      let bit := if Ascii.eqb c "1"%char then 1 else 0 in
      bin_to_dec rest (acc * 2 + bit)
  end.

Fixpoint insert_nat (x : nat) (xs : list nat) : list nat :=
  match xs with
  | [] => [x]
  | h :: t => if x <=? h then x :: xs else h :: insert_nat x t
  end.

Fixpoint sort_nat (xs : list nat) : list nat :=
  match xs with
  | [] => []
  | h :: t => insert_nat h (sort_nat t)
  end.

Definition gcd_nat := Nat.gcd.

Inductive GuessHint := Higher | Lower | Correct.

Definition guess_check (guess secret : nat) : GuessHint :=
  if guess <? secret then Higher
  else if secret <? guess then Lower
  else Correct.

Definition min_max (xs : list nat) : option (nat * nat) :=
  match xs with
  | [] => None
  | h :: t => Some (fold_left (fun '(lo, hi) x => (Nat.min lo x, Nat.max hi x)) t (h, h))
  end.

Definition c_to_f_x10 (c : nat) : nat := (c * 18) + 320.
Definition is_even (n : nat) : bool := (n mod 2) =? 0.

Definition calc (a : nat) (op : ascii) (b : nat) : option nat :=
  if Ascii.eqb op "+"%char then Some (a + b)
  else if Ascii.eqb op "-"%char then Some (a - b)
  else if Ascii.eqb op "*"%char then Some (a * b)
  else if Ascii.eqb op "/"%char then if b =? 0 then None else Some (a / b)
  else None.

Theorem score_is_42 : score = 42.
Proof. reflexivity. Qed.

Example bin_42 : bin_to_dec "101010" 0 = 42.
Proof. reflexivity. Qed.

Example gcd_42_30 : gcd_nat 42 30 = 6.
Proof. reflexivity. Qed.

Example prime_29 : is_prime 29 = true.
Proof. reflexivity. Qed.
