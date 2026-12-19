def answer do 6 * 7

def fibonacci n
	let seq = []
	let a = 0
	let b = 1
	for i in [0 ... n]
		seq.push(a)
		let nxt = a + b
		a = b
		b = nxt
	seq

def isPrime n
	return false if n < 2
	let d = 2
	while d * d <= n
		return false if n % d == 0
		d += 1
	true

def reverseStr s do s.split('').reverse().join('')
def isPalindrome s do s == reverseStr(s)

def factorial n
	let acc = 1
	for i in [2 .. n]
		acc *= i
	acc

def binToDec bits
	let acc = 0
	for ch in bits.split('')
		acc = acc * 2 + (ch == '1' ? 1 : 0)
	acc

def sortNums xs do [...xs].sort do |a, b| a - b

def gcd a, b
	while b != 0
		let t = a % b
		a = b
		b = t
	a

def guessCheck secret, guess
	if guess < secret
		'higher'
	elif guess > secret
		'lower'
	else
		'correct'

def minMax xs do [Math.min(...xs), Math.max(...xs)]

def charFreq s
	let counts = {}
	for ch in s.split('')
		counts[ch] = (counts[ch] or 0) + 1
	counts

def cToF c do c * 9 / 5 + 32
def fToC f do (f - 32) * 5 / 9
def evenOrOdd n do n % 2 == 0 ? 'even' : 'odd'

def calc op, a, b
	if op == '+' then a + b
	elif op == '-' then a - b
	elif op == '*' then a * b
	elif op == '/' then (b != 0 ? a / b : NaN)
	else NaN

let sorted = sortNums([42, 7, 19, 3, 25])
console.log "Answer={answer()} Fib={fibonacci(8)} Prime29={isPrime(29)} MinMax={minMax(sorted)}"
