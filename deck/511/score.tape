Output syntax42.gif

Set Shell "bash"
Set FontSize 18
Set Width 1000
Set Height 600
Set Padding 20

Type "echo $((6 * 7))"
Enter
Sleep 400ms

Type "echo $((2#101010))"
Enter
Sleep 400ms

Type "printf '%s\n' 5 1 9 3 7 2 | sort -n | xargs"
Enter
Sleep 400ms

Type "printf 'syntax42\n' | rev"
Enter
Sleep 400ms

Type "awk 'BEGIN{a=0;b=1;for(i=0;i<8;i++){printf \"%d \",a;t=a+b;a=b;b=t};print \"\"}'"
Enter
Sleep 400ms

Type "awk 'BEGIN{printf \"fact=%d gcd=%d f=%.1f\n\", 720, 6, 100*9/5+32}'"
Enter
Sleep 400ms

Type "[ $((42 % 2)) -eq 0 ] && echo even || echo odd"
Enter
Sleep 1s
