:- object(syntax42).

    :- public([
        multiply/3, fibonacci/2, is_prime/1, is_palindrome/1,
        factorial/2, rev_chars/2, bin_to_dec/2, isort/2,
        gcd/3, guess_check/3, min_max/3, char_freq/2,
        c_to_f/2, f_to_c/2, even_or_odd/2, calc/4
    ]).

    multiply(A, B, R) :- R is A * B.

    fibonacci(N, Seq) :- fib_loop(N, 0, 1, Seq).
    fib_loop(0, _, _, []) :- !.
    fib_loop(N, A, B, [A|Rest]) :-
        N > 0, N1 is N - 1, Next is A + B,
        fib_loop(N1, B, Next, Rest).

    is_prime(N) :- N >= 2, \+ has_divisor(N, 2).
    has_divisor(N, D) :- D * D =< N, (N mod D =:= 0 ; D1 is D + 1, has_divisor(N, D1)).

    rev_chars(Xs, Rev) :- rev_acc(Xs, [], Rev).
    rev_acc([], Acc, Acc).
    rev_acc([H|T], Acc, Rev) :- rev_acc(T, [H|Acc], Rev).

    is_palindrome(Xs) :- rev_chars(Xs, Xs).

    factorial(0, 1) :- !.
    factorial(N, F) :- N > 0, N1 is N - 1, factorial(N1, F1), F is N * F1.

    bin_to_dec(Bits, Dec) :- bin_acc(Bits, 0, Dec).
    bin_acc([], Acc, Acc).
    bin_acc([B|Bs], Acc, Dec) :- Acc1 is Acc * 2 + B, bin_acc(Bs, Acc1, Dec).

    isort([], []).
    isort([H|T], Sorted) :- isort(T, S), insert_ord(H, S, Sorted).
    insert_ord(X, [], [X]).
    insert_ord(X, [Y|Ys], [X,Y|Ys]) :- X =< Y, !.
    insert_ord(X, [Y|Ys], [Y|Zs]) :- X > Y, insert_ord(X, Ys, Zs).

    gcd(A, 0, G) :- !, G is abs(A).
    gcd(A, B, G) :- B =\= 0, R is A mod B, gcd(B, R, G).

    guess_check(Target, Guess, higher) :- Guess < Target, !.
    guess_check(Target, Guess, lower) :- Guess > Target, !.
    guess_check(_, _, correct).

    min_max([X|Xs], Min, Max) :- min_max_acc(Xs, X, X, Min, Max).
    min_max_acc([], Mn, Mx, Mn, Mx).
    min_max_acc([H|T], Mn0, Mx0, Mn, Mx) :-
        Mn1 is min(H, Mn0), Mx1 is max(H, Mx0),
        min_max_acc(T, Mn1, Mx1, Mn, Mx).

    char_freq(Chars, Freq) :-
        msort(Chars, Sorted),
        run_length(Sorted, Freq).
    run_length([], []).
    run_length([C|Cs], [C-Count|Rest]) :-
        take_same(C, Cs, 1, Count, Rem),
        run_length(Rem, Rest).
    take_same(_, [], N, N, []).
    take_same(C, [C|T], N0, N, Rem) :- !, N1 is N0 + 1, take_same(C, T, N1, N, Rem).
    take_same(_, List, N, N, List).

    c_to_f(C, F) :- F is C * 9.0 / 5.0 + 32.0.
    f_to_c(F, C) :- C is (F - 32.0) * 5.0 / 9.0.
    even_or_odd(N, even) :- N mod 2 =:= 0, !.
    even_or_odd(_, odd).

    calc(A, '+', B, R) :- R is A + B.
    calc(A, '-', B, R) :- R is A - B.
    calc(A, '*', B, R) :- R is A * B.
    calc(A, '/', B, R) :- B =\= 0, R is A / B.

:- end_object.
