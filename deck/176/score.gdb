set $answer = 6 * 7
printf "Answer: %d\n", $answer

define fib_seq
  set $n = $arg0
  set $a = 0
  set $b = 1
  set $i = 0
  while $i < $n
    printf "%d ", $a
    set $nxt = $a + $b
    set $a = $b
    set $b = $nxt
    set $i = $i + 1
  end
  printf "\n"
end

define is_prime
  set $n = $arg0
  set $ok = ($n >= 2)
  set $d = 2
  while $ok && ($d * $d <= $n)
    if ($n % $d) == 0
      set $ok = 0
    end
    set $d = $d + 1
  end
  printf "prime(%d) = %d\n", $n, $ok
end

define gcd_calc
  set $a = $arg0
  set $b = $arg1
  while $b != 0
    set $t = $a % $b
    set $a = $b
    set $b = $t
  end
  printf "gcd = %d\n", $a
end

define guess_check
  if $arg1 < $arg0
    printf "higher\n"
  else
    if $arg1 > $arg0
      printf "lower\n"
    else
      printf "correct\n"
    end
  end
end

define temp_c2f
  set $f = ($arg0 * 9.0 / 5.0) + 32.0
  printf "%.1f C = %.1f F\n", (double)$arg0, $f
end

define even_odd
  if ($arg0 % 2) == 0
    printf "%d is even\n", $arg0
  else
    printf "%d is odd\n", $arg0
  end
end

fib_seq 8
is_prime 29
gcd_calc 84 30
guess_check 42 30
temp_c2f 20
even_odd $answer
