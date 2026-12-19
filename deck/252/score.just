set shell := ["bash", "-euo", "pipefail", "-c"]

default_target := "42"

# Run the full Syntax42 check suite
all: mul fib prime palin fact rev bin2dec sort gcd guess minmax freq temp parity calc

mul a="6" b="7":
    @echo $(( {{a}} * {{b}} ))

fib n="7":
    @awk 'BEGIN{a=0;b=1;for(i=0;i<{{n}};i++){printf "%d ",a;t=a+b;a=b;b=t}print ""}'

prime n="17":
    @awk 'BEGIN{n={{n}};p=(n>=2);for(d=2;d*d<=n;d++)if(n%d==0)p=0;print(p?"true":"false")}'

palin s="racecar":
    @r=$(echo -n "{{s}}" | rev); [ "{{s}}" = "$r" ] && echo "true" || echo "false"

fact n="6":
    @awk 'BEGIN{r=1;for(i=2;i<={{n}};i++)r*=i;print r}'

rev s="syntax":
    @echo -n "{{s}}" | rev; echo

bin2dec bits="101010":
    @echo $((2#{{bits}}))

sort +nums="5 1 4 2 8":
    @printf "%s\n" {{nums}} | sort -n | tr '\n' ' '; echo

gcd a="42" b="18":
    @awk 'BEGIN{a={{a}};b={{b}};while(b!=0){t=a%b;a=b;b=t}print a}'

guess target=default_target g="30":
    @if [ {{g}} -lt {{target}} ]; then echo higher; elif [ {{g}} -gt {{target}} ]; then echo lower; else echo correct; fi

minmax +nums="9 2 7 4":
    @printf "%s\n" {{nums}} | sort -n | awk 'NR==1{mn=$1}{mx=$1}END{print mn, mx}'

freq s="banana":
    @echo -n "{{s}}" | fold -w1 | sort | uniq -c

temp c="100":
    @awk 'BEGIN{printf "%.1fF\n", {{c}} * 9 / 5 + 32}'

parity n="42":
    @awk 'BEGIN{print({{n}}%2==0?"even":"odd")}'

calc a="6" op="*" b="7":
    @awk 'BEGIN{print({{a}} {{op}} {{b}})}'
