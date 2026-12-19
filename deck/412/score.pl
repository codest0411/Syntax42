:- initialization(main, main).

score(X) :- X is 6 * 7.

fib(N, F) :- fib_acc(N, 0, 1, F).
fib_acc(0, A, _, A) :- !.
fib_acc(N, A, B, F) :- N > 0, N1 is N - 1, AB is A + B, fib_acc(N1, B, AB, F).

is_prime(2) :- !.
is_prime(N) :- N > 2, N mod 2 =\= 0, \+ has_factor(N, 3).
has_factor(N, D) :- D * D =< N, (N mod D =:= 0 ; D2 is D + 2, has_factor(N, D2)).

reverse_str(S, R) :- string_chars(S, Cs), reverse(Cs, Rs), string_chars(R, Rs).
is_palindrome(S) :- reverse_str(S, S).

factorial(0, 1) :- !.
factorial(N, F) :- N > 0, N1 is N - 1, factorial(N1, F1), F is N * F1.

bin_to_dec(B, V) :- string_chars(B, Cs), foldl(bin_step, Cs, 0, V).
bin_step('1', Acc, Next) :- Next is Acc * 2 + 1.
bin_step('0', Acc, Next) :- Next is Acc * 2.

sort_nums(Xs, Sorted) :- msort(Xs, Sorted).

gcd(A, 0, A) :- !.
gcd(A, B, G) :- B > 0, R is A mod B, gcd(B, R, G).

guess_check(G, T, higher) :- G < T, !.
guess_check(G, T, lower) :- G > T, !.
guess_check(_, _, correct).

min_max(Xs, Lo, Hi) :- min_list(Xs, Lo), max_list(Xs, Hi).

char_freq(S, Freq) :-
    string_chars(S, Cs), msort(Cs, Sorted),
    clumped(Sorted, Freq).

c_to_f(C, F) :- F is C * 9 / 5 + 32.
f_to_c(F, C) :- C is (F - 32) * 5 / 9.
even_or_odd(N, even) :- 0 =:= N mod 2, !.
even_or_odd(_, odd).

calc(A, B, '+', R) :- R is A + B.
calc(A, B, '-', R) :- R is A - B.
calc(A, B, '*', R) :- R is A * B.
calc(A, B, '/', R) :- B =\= 0, R is A / B.

main :-
    score(S), fib(10, Fib10), (is_prime(29) -> P = true ; P = false),
    (is_palindrome("radar") -> Pal = true ; Pal = false),
    factorial(6, Fact6), reverse_str("prolog", Rev), bin_to_dec("101010", Bin),
    sort_nums([9,2,7,4,1], Sorted), gcd(48, 18, G), guess_check(40, 42, Guess),
    min_max([9,2,7,4,1], Lo, Hi), char_freq("syntax42", Freq),
    c_to_f(100, F), f_to_c(212, C), even_or_odd(42, Par), calc(21, 2, '*', Prod),
    format("score=~w fib=~w prime=~w pal=~w fact=~w rev=~w~n", [S, Fib10, P, Pal, Fact6, Rev]),
    format("bin=~w sorted=~w gcd=~w guess=~w min=~w max=~w~n", [Bin, Sorted, G, Guess, Lo, Hi]),
    format("freq=~w c2f=~w f2c=~w parity=~w calc=~w~n", [Freq, F, C, Par, Prod]).
