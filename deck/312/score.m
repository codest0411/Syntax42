:- module score.
:- interface.
:- import_module io.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module bool, char, float, int, list, map, string.

:- func answer = int.
answer = 6 * 7.

:- func fib(int) = int.
fib(N) = fib_loop(N, 0, 1).

:- func fib_loop(int, int, int) = int.
fib_loop(N, A, B) = (if N =< 0 then A else fib_loop(N - 1, B, A + B)).

:- func is_prime(int) = bool.
is_prime(N) = (if N < 2 then no else check_div(N, 2)).

:- func check_div(int, int) = bool.
check_div(N, D) =
    (if D * D > N then yes else if N mod D = 0 then no else check_div(N, D + 1)).

:- func reverse_str(string) = string.
reverse_str(S) = string.from_char_list(list.reverse(string.to_char_list(S))).

:- func is_palindrome(string) = bool.
is_palindrome(S) = (if S = reverse_str(S) then yes else no).

:- func factorial(int) = int.
factorial(N) = (if N =< 1 then 1 else N * factorial(N - 1)).

:- func bin_to_dec(string) = int.
bin_to_dec(S) =
    list.foldl(func(C, Acc) = Acc * 2 + (if C = '1' then 1 else 0),
               string.to_char_list(S), 0).

:- func sort_ints(list(int)) = list(int).
sort_ints(Xs) = list.sort(Xs).

:- func gcd(int, int) = int.
gcd(A, B) = (if B = 0 then int.abs(A) else gcd(B, A mod B)).

:- func guess_check(int, int) = string.
guess_check(S, G) = (if G < S then "higher" else if G > S then "lower" else "correct").

:- func min_max(list(int)) = {int, int}.
min_max(Xs) =
    (if Xs = [H | T] then
        list.foldl(func(X, {Mn, Mx}) = {int.min(Mn, X), int.max(Mx, X)}, T, {H, H})
    else {0, 0}).

:- func char_freq(string) = map(char, int).
char_freq(S) =
    list.foldl(func(C, M) =
        (if map.search(M, C, K) then map.det_update(M, C, K + 1) else map.det_insert(M, C, 1)),
        string.to_char_list(S), map.init).

:- func c_to_f(float) = float.
c_to_f(C) = C * 9.0 / 5.0 + 32.0.

:- func f_to_c(float) = float.
f_to_c(F) = (F - 32.0) * 5.0 / 9.0.

:- func is_even(int) = bool.
is_even(N) = (if N mod 2 = 0 then yes else no).

:- func calc(float, float, string) = float.
calc(A, B, Op) =
    (if Op = "+" then A + B else if Op = "-" then A - B
     else if Op = "*" then A * B else if Op = "/", B \= 0.0 then A / B else 0.0).

main(!IO) :-
    {Mn, Mx} = min_max([9, 3, 7, 1, 5]),
    _ = char_freq("mercury"),
    io.format("42=%d fib=%d prime=%s pal=%s fact=%d rev=%s bin=%d gcd=%d %s %d..%d %.1f %s %.1f\n",
        [i(answer), i(fib(10)), s(string(is_prime(17))), s(string(is_palindrome("radar"))),
         i(factorial(6)), s(reverse_str("Mercury")), i(bin_to_dec("101010")),
         i(gcd(84, 30)), s(guess_check(42, 40)), i(Mn), i(Mx), f(c_to_f(25.0)),
         s(string(is_even(42))), f(calc(6.0, 7.0, "*"))], !IO),
    _ = sort_ints([9, 3, 7, 1, 5]),
    _ = f_to_c(77.0).
