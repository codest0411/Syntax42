package main

import (
	"fmt"
	"sort"
)

func answer() int { return 6 * 7 }

func fibonacci(n int) []int {
	seq := make([]int, 0, n)
	a, b := 0, 1
	for i := 0; i < n; i++ {
		seq = append(seq, a)
		a, b = b, a+b
	}
	return seq
}

func isPrime(n int) bool {
	if n < 2 {
		return false
	}
	for d := 2; d*d <= n; d++ {
		if n%d == 0 {
			return false
		}
	}
	return true
}

func reverseStr(s string) string {
	r := []rune(s)
	for i, j := 0, len(r)-1; i < j; i, j = i+1, j-1 {
		r[i], r[j] = r[j], r[i]
	}
	return string(r)
}

func isPalindrome(s string) bool { return s == reverseStr(s) }

func factorial(n int) int {
	acc := 1
	for i := 2; i <= n; i++ {
		acc *= i
	}
	return acc
}

func binToDec(bits string) int {
	acc := 0
	for _, ch := range bits {
		acc *= 2
		if ch == '1' {
			acc++
		}
	}
	return acc
}

func sortNums(xs []int) []int {
	out := append([]int(nil), xs...)
	sort.Ints(out)
	return out
}

func gcd(a, b int) int {
	for b != 0 {
		a, b = b, a%b
	}
	return a
}

func guessCheck(secret, guess int) string {
	if guess < secret { return "higher" }
	if guess > secret { return "lower" }
	return "correct"
}

func minMax(xs []int) (int, int) {
	lo, hi := xs[0], xs[0]
	for _, v := range xs[1:] {
		if v < lo { lo = v }
		if v > hi { hi = v }
	}
	return lo, hi
}

func charFreq(s string) map[rune]int {
	m := make(map[rune]int)
	for _, ch := range s { m[ch]++ }
	return m
}

func cToF(c float64) float64 { return c*9.0/5.0 + 32.0 }
func fToC(f float64) float64 { return (f - 32.0) * 5.0 / 9.0 }
func evenOrOdd(n int) string { if n%2 == 0 { return "even" }; return "odd" }

func calc(op string, a, b float64) float64 {
	switch op {
	case "+": return a + b
	case "-": return a - b
	case "*": return a * b
	case "/": if b != 0 { return a / b }
	}
	return 0
}

func main() {
	sorted := sortNums([]int{42, 7, 19, 3, 25})
	lo, hi := minMax(sorted)
	fmt.Println(answer(), fibonacci(8), isPrime(29), isPalindrome("racecar"), factorial(6),
		reverseStr("Syntax42"), binToDec("101010"), sorted, gcd(84, 30),
		guessCheck(42, 30), lo, hi, charFreq("syntax42"), cToF(20), fToC(68), evenOrOdd(42), calc("*", 6, 7))
}
