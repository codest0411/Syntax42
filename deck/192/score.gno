package score

import (
	"sort"
	"strconv"
	"strings"
)

const Answer = 6 * 7

func Fibonacci(n int) []int {
	seq := make([]int, 0, n)
	a, b := 0, 1
	for i := 0; i < n; i++ {
		seq = append(seq, a)
		a, b = b, a+b
	}
	return seq
}

func IsPrime(n int) bool {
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

func ReverseStr(s string) string {
	r := []rune(s)
	for i, j := 0, len(r)-1; i < j; i, j = i+1, j-1 {
		r[i], r[j] = r[j], r[i]
	}
	return string(r)
}

func IsPalindrome(s string) bool { return s == ReverseStr(s) }

func Factorial(n int) int {
	acc := 1
	for i := 2; i <= n; i++ {
		acc *= i
	}
	return acc
}

func BinToDec(bits string) int {
	acc := 0
	for i := 0; i < len(bits); i++ {
		acc = acc*2 + int(bits[i]-'0')
	}
	return acc
}

func SortNums(xs []int) []int {
	out := append([]int(nil), xs...)
	sort.Ints(out)
	return out
}

func Gcd(a, b int) int {
	for b != 0 {
		a, b = b, a%b
	}
	return a
}

func GuessCheck(secret, guess int) string {
	if guess < secret {
		return "higher"
	} else if guess > secret {
		return "lower"
	}
	return "correct"
}

func MinMax(xs []int) (int, int) {
	lo, hi := xs[0], xs[0]
	for _, v := range xs[1:] {
		if v < lo { lo = v }
		if v > hi { hi = v }
	}
	return lo, hi
}

func CharFreq(s string) map[rune]int {
	freq := make(map[rune]int)
	for _, ch := range s {
		freq[ch]++
	}
	return freq
}

func CToF(c float64) float64 { return c*9.0/5.0 + 32.0 }
func FToC(f float64) float64 { return (f - 32.0) * 5.0 / 9.0 }
func EvenOrOdd(n int) string { if n%2 == 0 { return "even" }; return "odd" }

func Calc(op string, a, b int) int {
	switch op {
	case "+": return a + b
	case "-": return a - b
	case "*": return a * b
	case "/": if b != 0 { return a / b }
	}
	return 0
}

func Render(_ string) string {
	sorted := SortNums([]int{42, 7, 19, 3, 25})
	lo, hi := MinMax(sorted)
	return strings.Join([]string{
		"# Syntax42 Realm",
		"- Answer: " + strconv.Itoa(Answer),
		"- GCD(84,30): " + strconv.Itoa(Gcd(84, 30)),
		"- Range: " + strconv.Itoa(lo) + ".." + strconv.Itoa(hi),
	}, "\n")
}
