$ echo $((6 * 7))
42
$ awk 'BEGIN { a=0; b=1; for(i=0;i<8;i++){ printf "%d ", a; t=a+b; a=b; b=t } print "" }'
0 1 1 2 3 5 8 13 
$ factor 29
29: 29
$ word="racecar"; [ "$word" = "$(printf '%s' "$word" | rev)" ] && echo "palindrome"
palindrome
$ seq 1 6 | paste -sd '*' | bc
720
$ printf 'syntax42\n' | rev
24xatnys
$ echo $((2#101010))
42
$ printf '%s\n' 5 1 9 3 7 2 | sort -n | paste -sd ' '
1 2 3 5 7 9
$ awk 'function gcd(a,b){ return b==0?a:gcd(b,a%b) } BEGIN { print gcd(42, 30) }'
6
$ guess=35; secret=42; [ "$guess" -lt "$secret" ] && echo "higher"
higher
$ printf '%s\n' 5 1 9 3 7 2 | sort -n | awk 'NR==1{lo=$1} {hi=$1} END{print lo, hi}'
1 9
$ printf 'syntax42' | fold -w1 | sort | uniq -c | xargs
1 2 1 4 1 a 1 n 1 s 1 t 1 x 1 y
$ awk 'BEGIN { printf "100C=%.1fF 212F=%.1fC\n", 100*9/5+32, (212-32)*5/9 }'
100C=212.0F 212F=100.0C
$ [ $((42 % 2)) -eq 0 ] && echo "even" || echo "odd"
even
$ expr 84 / 2
42
