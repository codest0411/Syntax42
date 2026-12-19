set terminal pngcairo size 800,500 enhanced
set output "syntax42.png"
set title "Syntax42: Fibonacci & Temperature Curves"
set xlabel "Index / Celsius"
set ylabel "Value / Fahrenheit"
set grid

answer = 6 * 7
fib(n) = (n <= 1) ? n : fib(n - 1) + fib(n - 2)
fact(n) = (n <= 1) ? 1 : n * fact(n - 1)
gcd(a, b) = (b == 0) ? a : gcd(b, a % b)
c_to_f(c) = c * 9.0 / 5.0 + 32.0
f_to_c(f) = (f - 32.0) * 5.0 / 9.0
even_odd(n) = (int(n) % 2 == 0) ? "even" : "odd"
guess_check(s, g) = (g < s) ? "higher" : ((g > s) ? "lower" : "correct")
calc(op, a, b) = (op eq "+") ? a + b : (op eq "-") ? a - b : (op eq "*") ? a * b : a / b

arr_min = 3
arr_max = 42
print sprintf("Answer=%d Fact(6)=%d GCD=%d Parity=%s", answer, fact(6), gcd(84, 30), even_odd(answer))
print sprintf("Guess(30)=%s Calc=%g", guess_check(answer, 30), calc("*", 6, 7))

do for [i = 0:8] {
    print sprintf("fib(%d) = %d", i, fib(i))
}

set xrange [0:42]
plot c_to_f(x) title "C -> F" with lines lw 2, f_to_c(x) title "F -> C" with lines lw 2
