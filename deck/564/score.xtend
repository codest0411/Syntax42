import java.util.List
import java.util.Map

class Syntax42 {
    static val SCORE = 6 * 7

    static def List<Integer> fibonacci(int n) {
        val seq = newArrayList
        for (i : 0 ..< n) {
            seq.add(if (i < 2) i else seq.get(i - 1) + seq.get(i - 2))
        }
        seq
    }

    static def boolean isPrime(int n) {
        if (n < 2) return false
        for (var d = 2; d * d <= n; d++) {
            if (n % d == 0) return false
        }
        true
    }

    static def String reverseStr(String s) { new StringBuilder(s).reverse.toString }
    static def boolean isPalindrome(String s) { s.equalsIgnoreCase(reverseStr(s)) }

    static def long factorial(int n) {
        var acc = 1L
        for (i : 2 .. n) acc *= i
        acc
    }

    static def int binToDec(String bits) { Integer.parseInt(bits, 2) }
    static def List<Integer> sortNums(List<Integer> nums) { nums.sort }

    static def int gcd(int a, int b) {
        if (b == 0) Math.abs(a) else gcd(b, a % b)
    }

    static def String guessCheck(int secret, int guess) {
        if (guess < secret) "higher" else if (guess > secret) "lower" else "correct"
    }

    static def Pair<Integer, Integer> minMax(List<Integer> nums) {
        nums.min -> nums.max
    }

    static def Map<Character, Integer> charFreq(String s) {
        val freq = newHashMap
        for (ch : s.toCharArray) {
            freq.put(ch, freq.getOrDefault(ch, 0) + 1)
        }
        freq
    }

    static def double cToF(double c) { c * 9.0 / 5.0 + 32.0 }
    static def double fToC(double f) { (f - 32.0) * 5.0 / 9.0 }
    static def String evenOrOdd(int n) { if (n % 2 == 0) "even" else "odd" }

    static def double calc(double a, double b, String op) {
        switch (op) {
            case "+": a + b
            case "-": a - b
            case "*": a * b
            case "/": if (b != 0.0) a / b else 0.0
            default: 0.0
        }
    }

    def static void main(String[] args) {
        println('''«SCORE» fib=«fibonacci(7)» prime=«isPrime(29)» pal=«isPalindrome("radar")» bin=«binToDec("101010")»''')
        println('''gcd=«gcd(42, 30)» guess=«guessCheck(42, 30)» mm=«minMax(#[9, 2, 7, 4])» calc=«calc(6, 7, "*")»''')
    }
}
