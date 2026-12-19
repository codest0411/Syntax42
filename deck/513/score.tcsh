#!/bin/tcsh

@ score = 6 * 7

set a = 0
set b = 1
set fib = ()
set i = 0
while ($i < 8)
    set fib = ($fib $a)
    @ nxt = $a + $b
    set a = $b
    set b = $nxt
    @ i++
end

set target = 29
set is_prime = 1
if ($target < 2) then
    set is_prime = 0
else
    set d = 2
    while ($d * $d <= $target)
        @ rem = $target % $d
        if ($rem == 0) then
            set is_prime = 0
            break
        endif
        @ d++
    end
endif

@ fact = 1
set k = 2
while ($k <= 6)
    @ fact *= $k
    @ k++
end

set word = "racecar"
set rev_word = `printf '%s' "$word" | rev`
set is_pal = ($word == $rev_word)
set rev_str = `printf '%s' "syntax42" | rev`

set nums = (5 1 9 3 7 2)
set sorted = (`printf '%s\n' $nums | sort -n`)
set min_val = $sorted[1]
set max_val = $sorted[$#sorted]

@ x = 42
@ y = 30
while ($y != 0)
    @ t = $x % $y
    set x = $y
    set y = $t
end

set guess = 35
if ($guess < $score) then
    set hint = "higher"
else if ($guess > $score) then
    set hint = "lower"
else
    set hint = "correct"
endif

@ temp_f = (100 * 9) / 5 + 32
@ mod2 = $score % 2
set parity = "odd"
if ($mod2 == 0) set parity = "even"

@ calc_res = 84 / 2
echo "score=$score fib=($fib) prime=$is_prime pal=$is_pal fact=$fact rev=$rev_str"
echo "sort=($sorted) minmax=$min_val/$max_val gcd=$x guess=$hint tempF=$temp_f parity=$parity calc=$calc_res"
