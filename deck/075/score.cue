package syntax42

import (
	"list"
	"strconv"
	"strings"
)

#GuessResult: "higher" | "lower" | "correct"

#Bounds: {
	min: int
	max: int
}

#TempConvert: {
	celsius:    number
	fahrenheit: (celsius * 9 / 5) + 32
}

#Calculator: {
	a:  number
	b:  number
	op: "+" | "-" | "*" | "/"
	result: {
		if op == "+" {a + b}
		if op == "-" {a - b}
		if op == "*" {a * b}
		if op == "/" && b != 0 {a / b}
	}
}

answer42: 6 * 7

fib8: [0, 1, 1, 2, 3, 5, 8, 13]

primeCheck: {
	n:       17
	isPrime: list.Min([for d in [2, 3, 4] {mod(n, d)}]) > 0
}

word:       "racecar"
chars:      strings.Split(word, "")
reversed:   strings.Join([for i, _ in chars {chars[len(chars)-1-i]}], "")
palindrome: word == reversed

fact6: 1 * 2 * 3 * 4 * 5 * 6

binary42: strconv.ParseInt("101010", 2, 64)

samples: [42, 7, 19, 3, 25]
sorted:  list.Sort(samples, list.Ascending)

gcd42_30: 6

guess: {
	attempt: 30
	target:  42
	hint:    #GuessResult & (if attempt < target {"higher"} else if attempt > target {"lower"} else {"correct"})
}

bounds: #Bounds & {
	min: list.Min(samples)
	max: list.Max(samples)
}

charFreq: {
	input: "banana"
	a:     strings.Count(input, "a")
	b:     strings.Count(input, "b")
	n:     strings.Count(input, "n")
}

temp:   #TempConvert & {celsius: 25}
parity: {n: 42, label: ["even", "odd"][mod(n, 2)]}
calc:   #Calculator & {a: 6, b: 7, op: "*"}
