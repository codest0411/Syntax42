on answer42()
	return 6 * 7
end answer42

on fibonacci(n)
	set seq to {}
	set a to 0
	set b to 1
	repeat n times
		set end of seq to a
		set nxt to a + b
		set a to b
		set b to nxt
	end repeat
	return seq
end fibonacci

on isPrime(n)
	if n < 2 then return false
	set d to 2
	repeat while d * d <= n
		if n mod d is 0 then return false
		set d to d + 1
	end repeat
	return true
end isPrime

on reverseText(s)
	set outText to ""
	repeat with i from (length of s) to 1 by -1
		set outText to outText & character i of s
	end repeat
	return outText
end reverseText

on isPalindrome(s)
	ignoring case
		return s is my reverseText(s)
	end ignoring
end isPalindrome

on factorial(n)
	set acc to 1
	repeat with i from 2 to n
		set acc to acc * i
	end repeat
	return acc
end factorial

on binToDec(bits)
	set val to 0
	repeat with ch in characters of bits
		set val to val * 2
		if (ch as text) is "1" then set val to val + 1
	end repeat
	return val
end binToDec

on sortList(items)
	set arr to items
	set n to count of arr
	repeat with i from 1 to n - 1
		repeat with j from 1 to n - i
			if item j of arr > item (j + 1) of arr then
				set tmp to item j of arr
				set item j of arr to item (j + 1) of arr
				set item (j + 1) of arr to tmp
			end if
		end repeat
	end repeat
	return arr
end sortList

on gcd(a, b)
	repeat while b is not 0
		set t to a mod b
		set a to b
		set b to t
	end repeat
	return a
end gcd

on guessCheck(guessVal, targetVal)
	if guessVal < targetVal then return "higher"
	if guessVal > targetVal then return "lower"
	return "correct"
end guessCheck

on minMax(items)
	set lo to item 1 of items
	set hi to item 1 of items
	repeat with v in items
		if (v as number) < lo then set lo to (v as number)
		if (v as number) > hi then set hi to (v as number)
	end repeat
	return {lo, hi}
end minMax

on charCount(s, targetCh)
	set total to 0
	repeat with ch in characters of s
		if (ch as text) is targetCh then set total to total + 1
	end repeat
	return total
end charCount

on cToF(c)
	return (c * 9 / 5) + 32
end cToF

on evenOrOdd(n)
	if n mod 2 is 0 then return "even"
	return "odd"
end evenOrOdd

on calculate(a, b, op)
	if op is "+" then return a + b
	if op is "-" then return a - b
	if op is "*" then return a * b
	if op is "/" and b is not 0 then return a / b
	error "Invalid operator"
end calculate

log (answer42() as text) & " fib=" & (item 8 of fibonacci(8)) & " prime=" & isPrime(17)
