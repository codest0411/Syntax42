#!/bin/sh
set -eu

score=$((6 * 7))

fibonacci() {
  n=$1; a=0; b=1; i=0; out=""
  while [ "$i" -lt "$n" ]; do
    out="${out:+$out }$a"
    nxt=$((a + b)); a=$b; b=$nxt; i=$((i + 1))
  done
  printf '%s\n' "$out"
}

is_prime() {
  n=$1
  [ "$n" -lt 2 ] && { printf 'false\n'; return; }
  d=2
  while [ $((d * d)) -le "$n" ]; do
    [ $((n % d)) -eq 0 ] && { printf 'false\n'; return; }
    d=$((d + 1))
  done
  printf 'true\n'
}

reverse_str() {
  printf '%s' "$1" | awk '{ for (i = length($0); i >= 1; i--) printf "%s", substr($0, i, 1) }'
}

is_palindrome() {
  clean=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')
  [ "$clean" = "$(reverse_str "$clean")" ] && printf 'true\n' || printf 'false\n'
}

factorial() {
  n=$1; acc=1; i=2
  while [ "$i" -le "$n" ]; do acc=$((acc * i)); i=$((i + 1)); done
  printf '%s\n' "$acc"
}

bin_to_dec() {
  printf '%s\n' "$((2#$1))"
}

sort_nums() {
  printf '%s\n' "$@" | sort -n | tr '\n' ' ' | sed 's/ $/\n/'
}

gcd() {
  a=$1; b=$2
  while [ "$b" -ne 0 ]; do t=$((a % b)); a=$b; b=$t; done
  printf '%s\n' "$a"
}

guess_check() {
  if [ "$1" -lt "$2" ]; then printf 'higher\n'
  elif [ "$1" -gt "$2" ]; then printf 'lower\n'
  else printf 'correct\n'; fi
}

min_max() {
  lo=$1; hi=$1; shift
  for x in "$@"; do
    [ "$x" -lt "$lo" ] && lo=$x
    [ "$x" -gt "$hi" ] && hi=$x
  done
  printf '%s %s\n' "$lo" "$hi"
}

char_freq() {
  printf '%s' "$1" | awk '{ for (i = 1; i <= length($0); i++) c[substr($0, i, 1)]++ } END { for (k in c) printf "%s:%d ", k, c[k] }'
}

c_to_f() { awk -v c="$1" 'BEGIN { printf "%.1f\n", c * 9 / 5 + 32 }'; }
f_to_c() { awk -v f="$1" 'BEGIN { printf "%.1f\n", (f - 32) * 5 / 9 }'; }
even_or_odd() { [ $(($1 % 2)) -eq 0 ] && printf 'even\n' || printf 'odd\n'; }

calc() {
  case "$2" in
    +) printf '%s\n' "$(($1 + $3))" ;;
    -) printf '%s\n' "$(($1 - $3))" ;;
    \*) printf '%s\n' "$(($1 * $3))" ;;
    /) [ "$3" -eq 0 ] && return 1; printf '%s\n' "$(($1 / $3))" ;;
  esac
}

printf 'score=%s fib=%s prime=%s pal=%s\n' "$score" "$(fibonacci 8)" "$(is_prime 29)" "$(is_palindrome RaceCar)"
printf 'fact=%s rev=%s bin=%s sort=%s\n' "$(factorial 6)" "$(reverse_str syntax42)" "$(bin_to_dec 101010)" "$(sort_nums 5 1 9 3 7 2)"
printf 'gcd=%s guess=%s minmax=%s freq=%s\n' "$(gcd 42 30)" "$(guess_check 35 "$score")" "$(min_max 5 1 9 3 7 2)" "$(char_freq syntax42)"
printf 'temp=%s/%s parity=%s calc=%s\n' "$(c_to_f 100)" "$(f_to_c 212)" "$(even_or_odd 42)" "$(calc 84 / 2)"
