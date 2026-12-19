-module(score).
-export([main/0]).

answer() -> 6 * 7.

fib(N) -> fib(N, 0, 1, []).
fib(0, _, _, Acc) -> lists:reverse(Acc);
fib(N, A, B, Acc) -> fib(N - 1, B, A + B, [A | Acc]).

is_prime(N) when N < 2 -> false;
is_prime(N) -> is_prime(N, 2).
is_prime(N, D) when D * D > N -> true;
is_prime(N, D) when N rem D =:= 0 -> false;
is_prime(N, D) -> is_prime(N, D + 1).

reverse_str(S) -> lists:reverse(S).
is_palindrome(S) -> S =:= lists:reverse(S).

factorial(N) when N =< 1 -> 1;
factorial(N) -> N * factorial(N - 1).

bin_to_dec(Bits) -> list_to_integer(Bits, 2).
sort_nums(Xs) -> lists:sort(Xs).

gcd(A, 0) -> A;
gcd(A, B) -> gcd(B, A rem B).

guess_check(Target, G) when G < Target -> "higher";
guess_check(Target, G) when G > Target -> "lower";
guess_check(_, _) -> "correct".

min_max(Xs) -> {lists:min(Xs), lists:max(Xs)}.

char_freq(S) ->
    lists:foldl(fun(C, M) -> maps:update_with(C, fun(V) -> V + 1 end, 1, M) end, #{}, S).

c_to_f(C) -> C * 9.0 / 5.0 + 32.0.
f_to_c(F) -> (F - 32.0) * 5.0 / 9.0.
even_or_odd(N) when N rem 2 =:= 0 -> "even";
even_or_odd(_) -> "odd".

calc($+, A, B) -> A + B;
calc($-, A, B) -> A - B;
calc($*, A, B) -> A * B;
calc($/, A, B) when B /= 0 -> A / B.

main() ->
    Nums = [9, 2, 7, 4, 1],
    io:format("42=~p fib=~p prime=~p pal=~p fact=~p rev=~s bin=~p~n",
              [answer(), fib(8), is_prime(29), is_palindrome("radar"), factorial(6), reverse_str("hello"), bin_to_dec("101010")]),
    io:format("sort=~p gcd=~p guess=~s minmax=~p freq=~p f=~p parity=~s calc=~p~n",
              [sort_nums(Nums), gcd(84, 30), guess_check(42, 42), min_max(Nums), char_freq("syntax42"), c_to_f(100), even_or_odd(42), calc($*, 6, 7)]).
