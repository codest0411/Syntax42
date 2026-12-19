#!/usr/bin/env fish

function answer; math "6 * 7"; end

function fibonacci -a n
    set -l seq 0 1
    for i in (seq 3 $n)
        set -l next (math "$seq[-1] + $seq[-2]")
        set -a seq $next
    end
    echo $seq[1..$n]
end

function is_prime -a n
    test $n -lt 2; and echo false; and return
    set -l d 2
    while test (math "$d * $d") -le $n
        if test (math "$n % $d") -eq 0; echo false; return; end
        set d (math "$d + 1")
    end
    echo true
end

function reverse_str -a s
    string split "" -- $s | tac | string join ""
end

function is_palindrome -a s
    test (string lower -- $s) = (string lower -- (reverse_str $s)); and echo true; or echo false
end

function factorial -a n
    set -l acc 1
    for i in (seq 2 $n); set acc (math "$acc * $i"); end
    echo $acc
end

function bin_to_dec -a bits
    set -l val 0
    for ch in (string split "" -- $bits)
        set val (math "$val * 2 + $ch")
    end
    echo $val
end

function sort_nums
    printf "%s\n" $argv | sort -n
end

function gcd -a a b
    while test $b -ne 0
        set -l t (math "$a % $b"); set a $b; set b $t
    end
    echo $a
end

function guess_check -a secret guess
    if test $guess -lt $secret; echo higher
    else if test $guess -gt $secret; echo lower
    else; echo correct; end
end

function min_max
    set -l sorted (sort_nums $argv)
    echo "$sorted[1] $sorted[-1]"
end

function char_freq -a s
    string split "" -- $s | sort | uniq -c
end

function c_to_f -a c; math "$c * 9 / 5 + 32"; end
function f_to_c -a f; math "($f - 32) * 5 / 9"; end
function even_or_odd -a n; test (math "$n % 2") -eq 0; and echo even; or echo odd; end

function calc -a a b op
    switch $op
        case "+"; math "$a + $b"
        case "-"; math "$a - $b"
        case "*"; math "$a * $b"
        case "/"; test $b -ne 0; and math "$a / $b"; or echo 0
    end
end

echo "score="(answer)" fib="(string join , (fibonacci 7))" prime="(is_prime 29)" pal="(is_palindrome radar)
echo "fact="(factorial 5)" bin="(bin_to_dec 101010)" gcd="(gcd 42 30)" guess="(guess_check 42 30)
echo "mm="(min_max 9 2 7 4)" c2f="(c_to_f 100)" parity="(even_or_odd 42)" calc="(calc 6 7 "*")
