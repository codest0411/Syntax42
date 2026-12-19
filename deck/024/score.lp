score(6 * 7).

fib(0, 0).
fib(1, 1).
fib(N, F) :- N = 2..10, fib(N - 1, A), fib(N - 2, B), F = A + B.

num(2..30).
composite(N) :- num(N), num(D), D * D <= N, N \ D = 0.
prime(N) :- num(N), not composite(N).

fact(0, 1).
fact(N, F) :- N = 1..7, fact(N - 1, P), F = N * P.

gcd_pair(42, 30).
gcd_step(A, B) :- gcd_pair(A, B).
gcd_step(B, A \ B) :- gcd_step(A, B), B > 0.
gcd(A) :- gcd_step(A, 0).

guess_case(30, 42).
guess_hint(G, T, "higher") :- guess_case(G, T), G < T.
guess_hint(G, T, "lower") :- guess_case(G, T), G > T.
guess_hint(G, T, "correct") :- guess_case(G, T), G = T.

item(42; 7; 19; 3; 25).
min_item(M) :- M = #min { X : item(X) }.
max_item(M) :- M = #max { X : item(X) }.

parity(N, "even") :- score(N), N \ 2 = 0.
parity(N, "odd") :- score(N), N \ 2 != 0.

c_to_f(25, (25 * 9 / 5) + 32).
calc_mul(6, 7, 6 * 7).

#show score/1.
#show fib/2.
#show prime/1.
#show fact/2.
#show gcd/1.
#show guess_hint/3.
#show min_item/1.
#show max_item/1.
#show parity/2.
