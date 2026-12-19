implement Score;

include "sys.m";
	sys: Sys;
include "draw.m";

Score: module
{
	init: fn(nil: ref Draw->Context, nil: list of string);
};

multiply(a, b: int): int
{
	return a * b;
}

fibonacci(n: int): array of int
{
	out := array[n] of int;
	a := 0;
	b := 1;
	for(i := 0; i < n; i++){
		out[i] = a;
		nxt := a + b;
		a = b;
		b = nxt;
	}
	return out;
}

isprime(n: int): int
{
	if(n < 2)
		return 0;
	for(d := 2; d * d <= n; d++)
		if(n % d == 0)
			return 0;
	return 1;
}

revstr(s: string): string
{
	out := "";
	for(i := len s - 1; i >= 0; i--)
		out[len out] = s[i];
	return out;
}

ispalindrome(s: string): int
{
	return s == revstr(s);
}

factorial(n: int): big
{
	res := big 1;
	for(i := 2; i <= n; i++)
		res *= big i;
	return res;
}

bintodec(bits: string): int
{
	acc := 0;
	for(i := 0; i < len bits; i++)
		acc = acc * 2 + (bits[i] - '0');
	return acc;
}

sortnums(xs: array of int): array of int
{
	arr := array[len xs] of int;
	arr[0:] = xs;
	for(i := 1; i < len arr; i++){
		key := arr[i];
		j := i - 1;
		while(j >= 0 && arr[j] > key){
			arr[j + 1] = arr[j];
			j--;
		}
		arr[j + 1] = key;
	}
	return arr;
}

gcd(a, b: int): int
{
	while(b != 0){
		t := a % b;
		a = b;
		b = t;
	}
	return a;
}

guesscheck(target, guess: int): string
{
	if(guess < target)
		return "higher";
	if(guess > target)
		return "lower";
	return "correct";
}

minmax(xs: array of int): (int, int)
{
	mn := xs[0];
	mx := xs[0];
	for(i := 1; i < len xs; i++){
		if(xs[i] < mn) mn = xs[i];
		if(xs[i] > mx) mx = xs[i];
	}
	return (mn, mx);
}

charfreq(s: string): array of int
{
	counts := array[256] of { * => 0 };
	for(i := 0; i < len s; i++)
		counts[s[i]]++;
	return counts;
}

ctof(c: real): real { return c * 9.0 / 5.0 + 32.0; }
ftoc(f: real): real { return (f - 32.0) * 5.0 / 9.0; }
evenorodd(n: int): string { if(n % 2 == 0) return "even"; return "odd"; }

calc(a: real, op: int, b: real): real
{
	case op {
	'+' => return a + b;
	'-' => return a - b;
	'*' => return a * b;
	'/' => if(b != 0.0) return a / b;
	}
	return 0.0;
}

init(nil: ref Draw->Context, nil: list of string)
{
	sys = load Sys Sys->PATH;
	fib := fibonacci(7);
	sorted := sortnums(array[] of {5, 1, 4, 2, 8});
	(mn, mx) := minmax(sorted);
	freq := charfreq("banana");
	sys->print("mul=%d fib[6]=%d prime=%d pal=%d fact=%bd\n",
		multiply(6, 7), fib[6], isprime(17), ispalindrome("racecar"), factorial(6));
	sys->print("rev=%s bin=%d gcd=%d guess=%s min=%d max=%d a=%d\n",
		revstr("syntax"), bintodec("101010"), gcd(42, 18), guesscheck(42, 30), mn, mx, freq['a']);
	sys->print("temp=%.1f/%.1f parity=%s calc=%.1f\n",
		ctof(100.0), ftoc(212.0), evenorodd(42), calc(6.0, '*', 7.0));
}
