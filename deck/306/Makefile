SHELL := /bin/sh
.PHONY: all score fib prime palindrome factorial reverse bin2dec sort gcd guess minmax charfreq temp evenodd calc

SECRET := 42
NUMS := 9 3 7 1 5

all: score fib prime palindrome factorial reverse bin2dec sort gcd guess minmax charfreq temp evenodd calc

score:
	@echo $$((6 * 7))

fib:
	@a=0; b=1; i=0; while [ $$i -lt 10 ]; do t=$$((a + b)); a=$$b; b=$$t; i=$$((i + 1)); done; echo $$a

prime:
	@n=17; i=2; p=1; while [ $$((i * i)) -le $$n ]; do [ $$((n % i)) -eq 0 ] && p=0; i=$$((i + 1)); done; echo $$p

palindrome:
	@s=radar; r=$$(printf '%s' "$$s" | rev); [ "$$s" = "$$r" ] && echo true || echo false

factorial:
	@n=6; r=1; i=2; while [ $$i -le $$n ]; do r=$$((r * i)); i=$$((i + 1)); done; echo $$r

reverse:
	@printf '%s\n' "Syntax42" | rev

bin2dec:
	@echo $$((2#101010))

sort:
	@printf '%s\n' $(NUMS) | sort -n | tr '\n' ' '; echo

gcd:
	@a=84; b=30; while [ $$b -ne 0 ]; do t=$$((a % b)); a=$$b; b=$$t; done; echo $$a

guess:
	@g=40; if [ $$g -lt $(SECRET) ]; then echo higher; elif [ $$g -gt $(SECRET) ]; then echo lower; else echo correct; fi

minmax:
	@printf '%s\n' $(NUMS) | sort -n | awk 'NR==1{min=$$1} {max=$$1} END{print min, max}'

charfreq:
	@printf '%s' "syntax42" | fold -w1 | sort | uniq -c

temp:
	@awk 'BEGIN { printf "%.1fF %.1fC\n", 25*9/5+32, (77-32)*5/9 }'

evenodd:
	@n=42; [ $$((n % 2)) -eq 0 ] && echo even || echo odd

calc:
	@echo $$((6 * 7))
