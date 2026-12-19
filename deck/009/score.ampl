param answer42 := 6 * 7;

param n_fib := 10;
param fib {i in 0..n_fib} :=
    if i <= 1 then i else fib[i - 1] + fib[i - 2];

param fact_n := 6;
param fact {i in 0..fact_n} :=
    if i = 0 then 1 else i * fact[i - 1];

param test_prime := 17;
param is_prime :=
    if test_prime < 2 then 0
    else if exists {d in 2..floor(sqrt(test_prime))} (test_prime mod d = 0) then 0
    else 1;

param temp_c := 25;
param temp_f := (temp_c * 9 / 5) + 32;
param parity symbolic := if answer42 mod 2 = 0 then "even" else "odd";

param guess := 30;
param target := 42;
param guess_hint symbolic :=
    if guess < target then "higher"
    else if guess > target then "lower"
    else "correct";

set CHALLENGES := {"fib", "prime", "palindrome", "factorial", "sort", "gcd", "calc"};
param points {CHALLENGES};
param effort {CHALLENGES};
param max_effort := 14;

var solve_it {c in CHALLENGES} binary;

maximize Total_Score:
    sum {c in CHALLENGES} points[c] * solve_it[c];

subject to Effort_Budget:
    sum {c in CHALLENGES} effort[c] * solve_it[c] <= max_effort;

data;
param: points effort :=
    fib        10 3
    prime      12 3
    palindrome  8 2
    factorial   9 2
    sort       15 4
    gcd        11 2
    calc        7 1;

solve;
display answer42, fib[8], fact[6], is_prime, temp_f, parity, guess_hint;
display min {c in CHALLENGES} points[c], max {c in CHALLENGES} points[c];
display solve_it, Total_Score;
