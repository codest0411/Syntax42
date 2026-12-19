score:6*7
fib:{[n] $[n<=0; `long$(); n=1; ,0; (n-2){x,sum -2#x}/0 1]}
isPrime:{[n] $[n<2; 0b; not any 0=n mod 2+til max(0; floor sqrt[n]-1)]}
revStr:{[s] reverse s}
isPalin:{[s] (lower s)~lower reverse s}
fact:{[n] prd 1+til n}
bin2dec:{[b] 2 sv "J"$'b}
sortArr:{[x] asc x}
gcd:{[a;b] {$[0=y; abs x; .z.s[y; x mod y]]}[a;b]}
guess:{[s;g] $[g<s; `higher; g>s; `lower; `correct]}
minMax:{[x] (min x; max x)}
charFreq:{[s] count each group s}
c2f:{[c] 32+c*9%5}
f2c:{[f] (f-32)*5%9}
evenOdd:{[n] $[0=n mod 2; `even; `odd]}
calc:{[a;b;op] $[op="+"; a+b; op="-"; a-b; op="*"; a*b; (op="/") and b<>0; a%b; 0n]}

show (score; fib 7; isPrime 29; isPalin "radar"; fact 5; revStr "syntax"; bin2dec "101010")
show (sortArr 9 2 7 4; gcd[42;30]; guess[42;30]; minMax 9 2 7 4; charFreq "syntax"; c2f 100; evenOdd 42; calc[6;7;"*"])
