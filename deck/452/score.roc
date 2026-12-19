app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.19.0/Hj-JRn95i6g_Y463g4d2x2J8k1Z2yG5wL7eS9oQ0K8E.tar.br",
}

import pf.Stdout

score : U64
score = 6 * 7

fib : U64 -> List U64
fib = |n|
    go = |rem, a, b, acc|
        if rem == 0 then acc
        else go(rem - 1, b, a + b, List.append(acc, a))
    go(n, 0, 1, [])

is_prime : U64 -> Bool
is_prime = |n|
    if n < 2 then Bool.false
    else
        check = |d|
            if d * d > n then Bool.true
            else if n % d == 0 then Bool.false
            else check(d + 1)
        check(2)

reverse_str : Str -> Str
reverse_str = |s|
    s |> Str.to_utf8 |> List.reverse |> Str.from_utf8 |> Result.with_default("")

is_palindrome : Str -> Bool
is_palindrome = |s| s == reverse_str(s)

factorial : U64 -> U64
factorial = |n|
    if n <= 1 then 1 else n * factorial(n - 1)

bin_to_dec : Str -> U64
bin_to_dec = |bits|
    List.walk(Str.to_utf8(bits), 0, |acc, b| acc * 2 + (if b == '1' then 1 else 0))

sort_nums : List I64 -> List I64
sort_nums = |xs| List.sort_asc(xs)

gcd : U64, U64 -> U64
gcd = |a, b| if b == 0 then a else gcd(b, a % b)

guess_check : I64, I64 -> Str
guess_check = |guess, secret|
    if guess < secret then "higher"
    else if guess > secret then "lower"
    else "correct"

min_max : List I64 -> Result (I64, I64) [Empty]
min_max = |xs|
    when xs is
        [] -> Err(Empty)
        [first, .. as rest] ->
            Ok(List.walk(rest, (first, first), |(lo, hi), x| (Num.min(lo, x), Num.max(hi, x))))

char_freq : Str -> Dict U8 U64
char_freq = |s|
    List.walk(Str.to_utf8(s), Dict.empty({}), |d, ch|
        Dict.update(d, ch, |cur|
            when cur is
                Ok(n) -> Ok(n + 1)
                Err(Missing) -> Ok(1)
        )
    )

c_to_f : F64 -> F64
c_to_f = |c| c * 9.0 / 5.0 + 32.0

f_to_c : F64 -> F64
f_to_c = |f| (f - 32.0) * 5.0 / 9.0

even_or_odd : I64 -> Str
even_or_odd = |n| if n % 2 == 0 then "even" else "odd"

calc : F64, Str, F64 -> Result F64 [DivZero, BadOp]
calc = |a, op, b|
    when op is
        "+" -> Ok(a + b)
        "-" -> Ok(a - b)
        "*" -> Ok(a * b)
        "/" -> if b == 0.0 then Err(DivZero) else Ok(a / b)
        _ -> Err(BadOp)

main! = |_args|
    nums = [5, 1, 9, 3, 7]
    _ = (fib(8), is_prime(29), is_palindrome("level"), factorial(6))
    _ = (bin_to_dec("101010"), sort_nums(nums), gcd(42, 30), guess_check(35, 42))
    _ = (min_max(nums), char_freq("syntax42"), c_to_f(100.0), f_to_c(212.0), even_or_odd(42), calc(84.0, "/", 2.0))
    Stdout.line!("score=${Num.to_str(score)}")
