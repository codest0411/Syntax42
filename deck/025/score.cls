public with sharing class Score {
    public static Integer answer42() {
        return 6 * 7;
    }

    public static List<Integer> fibonacci(Integer count) {
        List<Integer> seq = new List<Integer>();
        Integer a = 0, b = 1;
        for (Integer i = 0; i < count; i++) {
            seq.add(a);
            Integer next = a + b;
            a = b;
            b = next;
        }
        return seq;
    }

    public static Boolean isPrime(Integer n) {
        if (n < 2) return false;
        for (Integer d = 2; d * d <= n; d++) {
            if (Math.mod(n, d) == 0) return false;
        }
        return true;
    }

    public static String reverseString(String text) {
        String out = '';
        for (Integer i = text.length() - 1; i >= 0; i--) {
            out += text.substring(i, i + 1);
        }
        return out;
    }

    public static Boolean isPalindrome(String text) {
        String norm = text.toLowerCase();
        return norm == reverseString(norm);
    }

    public static Long factorial(Integer n) {
        Long acc = 1;
        for (Integer i = 2; i <= n; i++) acc *= i;
        return acc;
    }

    public static Integer binaryToDecimal(String bits) {
        Integer val = 0;
        for (Integer i = 0; i < bits.length(); i++) {
            val = val * 2 + (bits.substring(i, i + 1) == '1' ? 1 : 0);
        }
        return val;
    }

    public static List<Integer> sortNumbers(List<Integer> items) {
        List<Integer> copy = new List<Integer>(items);
        copy.sort();
        return copy;
    }

    public static Integer gcd(Integer a, Integer b) {
        while (b != 0) {
            Integer t = Math.mod(a, b);
            a = b;
            b = t;
        }
        return a;
    }

    public static String guessCheck(Integer guess, Integer target) {
        if (guess < target) return 'higher';
        if (guess > target) return 'lower';
        return 'correct';
    }

    public static Map<String, Integer> minMax(List<Integer> items) {
        Integer lo = items[0], hi = items[0];
        for (Integer x : items) {
            if (x < lo) lo = x;
            if (x > hi) hi = x;
        }
        return new Map<String, Integer>{ 'min' => lo, 'max' => hi };
    }

    public static Map<String, Integer> charFrequency(String text) {
        Map<String, Integer> counts = new Map<String, Integer>();
        for (Integer i = 0; i < text.length(); i++) {
            String ch = text.substring(i, i + 1);
            Integer cur = counts.containsKey(ch) ? counts.get(ch) : 0;
            counts.put(ch, cur + 1);
        }
        return counts;
    }

    public static Decimal cToF(Decimal c) { return (c * 9 / 5) + 32; }
    public static String evenOrOdd(Integer n) { return Math.mod(n, 2) == 0 ? 'even' : 'odd'; }

    public static Decimal calculate(Decimal a, Decimal b, String op) {
        if (op == '+') return a + b;
        if (op == '-') return a - b;
        if (op == '*') return a * b;
        if (op == '/' && b != 0) return a / b;
        throw new IllegalArgumentException('Unsupported operator: ' + op);
    }

    public static void runDemo() {
        System.debug('42=' + answer42() + ' fib=' + fibonacci(8) + ' prime=' + isPrime(17));
    }
}
