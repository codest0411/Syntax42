"Syntax42"

The Lab is a room.

To decide which number is answer-42:
	decide on 6 * 7.

To decide which number is fib of (n - a number):
	let a be 0;
	let b be 1;
	repeat with i running from 1 to n:
		let nxt be a + b;
		now a is b;
		now b is nxt;
	decide on a.

To decide whether (n - a number) is prime-num:
	if n < 2, no;
	let d be 2;
	while d * d <= n:
		if the remainder after dividing n by d is 0, no;
		increase d by 1;
	yes.

To decide which number is factorial of (n - a number):
	let acc be 1;
	repeat with i running from 2 to n:
		now acc is acc * i;
	decide on acc.

To decide which number is gcd of (a - a number) and (b - a number):
	let x be a;
	let y be b;
	while y is not 0:
		let t be the remainder after dividing x by y;
		now x is y;
		now y is t;
	decide on x.

To decide which text is guess-check (g - a number) against (s - a number):
	if g < s, decide on "higher";
	if g > s, decide on "lower";
	decide on "correct".

To decide which number is c-to-f of (c - a number):
	decide on (c * 9) / 5 + 32.

To decide whether (n - a number) is even-num:
	if the remainder after dividing n by 2 is 0, yes;
	no.

When play begins:
	say "Answer: [answer-42], Fib(8): [fib of 8], Fact(6): [factorial of 6], GCD(84,30): [gcd of 84 and 30].";
	say "29 prime? [if 29 is prime-num]yes[else]no[end if]. 42 even? [if 42 is even-num]yes[else]no[end if].";
	say "Guess 30: [guess-check 30 against answer-42]. 20C = [c-to-f of 20]F."
