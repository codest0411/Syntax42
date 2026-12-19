mode: command
-
syntax score:
    insert("6 * 7 = 42")

syntax fib <number>:
    user.syntax42_fibonacci(number)

syntax prime <number>:
    user.syntax42_is_prime(number)

syntax palindrome <user.text>:
    user.syntax42_is_palindrome(text)

syntax factorial <number>:
    user.syntax42_factorial(number)

syntax reverse <user.text>:
    user.syntax42_reverse(text)

syntax binary <user.digits>:
    user.syntax42_bin_to_dec(digits)

syntax sort list:
    user.syntax42_sort_selection()

syntax greatest common divisor <number> and <number>:
    user.syntax42_gcd(number_1, number_2)

syntax guess <number>:
    user.syntax42_guess_check(number, 42)

syntax min max:
    user.syntax42_min_max()

syntax frequency <user.text>:
    user.syntax42_char_freq(text)

syntax celsius <number>:
    user.syntax42_c_to_f(number)

syntax parity <number>:
    user.syntax42_even_or_odd(number)

syntax calc <number> (plus|minus|times|over) <number>:
    user.syntax42_calc(number_1, 1, number_2)
