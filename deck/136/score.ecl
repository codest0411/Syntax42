:- lib(ic).

answer(X) :- X #= 6 * 7.

fib(0, []) :- !.
fib(N, Seq) :- fib_acc(N, 0, 1, Seq).
fib_acc(0, _, _, []) :- !.
fib_acc(N, A, B, [A|Rest]) :-
    N1 is N - 1, AB is A + B,
    fib_acc(N1, B, AB, Rest).

is_prime(N) :-
    N >= 2,
    \+ (between(2, N - 1, D), D * D =< N, 0 =:= N mod D).

reverse_str(S, Rev) :-
    string_list(S, Cs),
    reverse(Cs, RCs),
    string_list(Rev, RCs).

is_palindrome(S) :- reverse_str(S, S).

factorial(0, 1) :- !.
factorial(N, F) :- N > 0, N1 is N - 1, factorial(N1, F1), F is N * F1.

bin_to_dec(Bits, Dec) :-
    string_list(Bits, Cs),
    foldl_bin(Cs, 0, Dec).
foldl_bin([], Acc, Acc).
foldl_bin([C|Cs], Acc, Dec) :-
    (C =:= 49 -> B = 1 ; B = 0),
    Acc1 is Acc * 2 + B,
    foldl_bin(Cs, Acc1, Dec).

sort_nums(Xs, Sorted) :- msort(Xs, Sorted).

gcd_val(A, 0, A) :- !.
gcd_val(A, B, G) :- B > 0, R is A mod B, gcd_val(B, R, G).

guess_check(Target, G, higher)  :- G < Target, !.
guess_check(Target, G, lower)   :- G > Target, !.
guess_check(_, _, correct).

min_max([X|Xs], Mn, Mx) :- min_max_loop(Xs, X, X, Mn, Mx).
min_max_loop([], Mn, Mx, Mn, Mx).
min_max_loop([X|Xs], Mn0, Mx0, Mn, Mx) :-
    Mn1 is min(Mn0, X), Mx1 is max(Mx0, X),
    min_max_loop(Xs, Mn1, Mx1, Mn, Mx).

c_to_f(C, F) :- F is C * 9.0 / 5.0 + 32.0.
f_to_c(F, C) :- C is (F - 32.0) * 5.0 / 9.0.
even_or_odd(N, even) :- 0 =:= N mod 2, !.
even_or_odd(_, odd).

calc('+', A, B, R) :- R is A + B.
calc('-', A, B, R) :- R is A - B.
calc('*', A, B, R) :- R is A * B.
calc('/', A, B, R) :- B =\= 0, R is A / B.
