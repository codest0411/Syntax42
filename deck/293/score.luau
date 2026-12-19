--!strict
-- Syntax42 - Luau

local function multiply(a: number, b: number): number
	return a * b
end

local function fibonacci(n: number): {number}
	local out: {number} = {}
	local a, b = 0, 1
	for _ = 1, n do
		table.insert(out, a)
		a, b = b, a + b
	end
	return out
end

local function isPrime(n: number): boolean
	if n < 2 then return false end
	local d = 2
	while d * d <= n do
		if n % d == 0 then return false end
		d += 1
	end
	return true
end

local function revStr(s: string): string
	return string.reverse(s)
end

local function isPalindrome(s: string): boolean
	local lower = string.lower(s)
	return lower == string.reverse(lower)
end

local function factorial(n: number): number
	local res = 1
	for i = 2, n do res *= i end
	return res
end

local function binToDec(bits: string): number
	local acc = 0
	for i = 1, #bits do
		acc = acc * 2 + (string.sub(bits, i, i) == "1" and 1 or 0)
	end
	return acc
end

local function sortNums(xs: {number}): {number}
	local arr = table.clone(xs)
	for i = 2, #arr do
		local key = arr[i]
		local j = i - 1
		while j >= 1 and arr[j] > key do
			arr[j + 1] = arr[j]
			j -= 1
		end
		arr[j + 1] = key
	end
	return arr
end

local function gcd(a: number, b: number): number
	while b ~= 0 do
		a, b = b, a % b
	end
	return a
end

local function guessCheck(target: number, guess: number): string
	if guess < target then return "higher"
	elseif guess > target then return "lower"
	else return "correct" end
end

local function minMax(xs: {number}): (number, number)
	local mn, mx = xs[1], xs[1]
	for i = 2, #xs do
		if xs[i] < mn then mn = xs[i] end
		if xs[i] > mx then mx = xs[i] end
	end
	return mn, mx
end

local function charFreq(s: string): {[string]: number}
	local counts: {[string]: number} = {}
	for i = 1, #s do
		local ch = string.sub(s, i, i)
		counts[ch] = (counts[ch] or 0) + 1
	end
	return counts
end

local function cToF(c: number): number return c * 9 / 5 + 32 end
local function fToC(f: number): number return (f - 32) * 5 / 9 end
local function evenOrOdd(n: number): string return if n % 2 == 0 then "even" else "odd" end

local function calc(a: number, op: string, b: number): number?
	if op == "+" then return a + b
	elseif op == "-" then return a - b
	elseif op == "*" then return a * b
	elseif op == "/" then return if b == 0 then nil else a / b end
	return nil
end

local mn, mx = minMax({9, 2, 7, 4})
print(multiply(6, 7), fibonacci(7), isPrime(17), isPalindrome("racecar"), factorial(6))
print(revStr("syntax"), binToDec("101010"), sortNums({5, 1, 4, 2, 8}), gcd(42, 18))
print(guessCheck(42, 30), mn, mx, charFreq("banana"), cToF(100), fToC(212), evenOrOdd(42), calc(6, "*", 7))
