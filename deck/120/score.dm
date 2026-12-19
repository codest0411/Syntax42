/proc/answer()
	return 6 * 7

/proc/fib(n)
	var/list/seq = list()
	var/a = 0
	var/b = 1
	for(var/i = 1 to n)
		seq += a
		var/t = a + b
		a = b
		b = t
	return seq

/proc/is_prime(n)
	if(n < 2) return FALSE
	for(var/d = 2, d * d <= n, d++)
		if(n % d == 0) return FALSE
	return TRUE

/proc/reverse_str(s)
	var/out = ""
	for(var/i = length(s) to 1 step -1)
		out += copytext(s, i, i + 1)
	return out

/proc/is_palindrome(s)
	return s == reverse_str(s)

/proc/factorial(n)
	var/acc = 1
	for(var/i = 2 to n) acc *= i
	return acc

/proc/bin_to_dec(bits)
	var/val = 0
	for(var/i = 1 to length(bits))
		val = val * 2 + (copytext(bits, i, i + 1) == "1" ? 1 : 0)
	return val

/proc/sort_nums(list/arr)
	var/list/copy = arr.Copy()
	for(var/i = 2 to copy.len)
		var/key = copy[i]
		var/j = i - 1
		while(j >= 1 && copy[j] > key)
			copy[j + 1] = copy[j]
			j--
		copy[j + 1] = key
	return copy

/proc/gcd(a, b)
	while(b != 0)
		var/t = a % b
		a = b
		b = t
	return a

/proc/guess_check(target, g)
	if(g < target) return "higher"
	if(g > target) return "lower"
	return "correct"

/proc/min_max(list/arr)
	var/mn = arr[1], mx = arr[1]
	for(var/v in arr)
		if(v < mn) mn = v
		if(v > mx) mx = v
	return list("min" = mn, "max" = mx)

/proc/char_freq(s)
	var/list/freq = list()
	for(var/i = 1 to length(s))
		var/ch = copytext(s, i, i + 1)
		freq[ch] = (freq[ch] || 0) + 1
	return freq

/proc/c_to_f(c) return c * 9 / 5 + 32
/proc/f_to_c(f) return (f - 32) * 5 / 9
/proc/even_or_odd(n) return (n % 2 == 0) ? "even" : "odd"

/proc/calc(op, a, b)
	switch(op)
		if("+") return a + b
		if("-") return a - b
		if("*") return a * b
		if("/") return b != 0 ? a / b : 0

/world/New()
	var/list/nums = list(9, 2, 7, 4, 1)
	world.log << "42=[answer()] prime=[is_prime(29)] pal=[is_palindrome("radar")] fact=[factorial(6)]"
	world.log << "rev=[reverse_str("hello")] bin=[bin_to_dec("101010")] gcd=[gcd(84, 30)] calc=[calc("*", 6, 7)]"
	..()
