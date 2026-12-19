package syntax42;

import java.util.*;

public aspect ScoreAuditAspect {
    pointcut challengeCall(): execution(public static * ScoreEngine.*(..));

    Object around(): challengeCall() {
        long start = System.nanoTime();
        Object result = proceed();
        long elapsed = System.nanoTime() - start;
        System.out.println("[AOJ] " + thisJoinPoint.getSignature().getName()
            + " -> " + result + " (" + elapsed + " ns)");
        return result;
    }

    before(int guess, int target):
        execution(* ScoreEngine.guessCheck(int, int)) && args(guess, target) {
        if (target < 0) {
            throw new IllegalArgumentException("Target must be non-negative");
        }
    }

    public static class ScoreEngine {
        public static int answer42() { return 6 * 7; }

        public static List<Integer> fibonacci(int n) {
            List<Integer> seq = new ArrayList<>();
            int a = 0, b = 1;
            for (int i = 0; i < n; i++) {
                seq.add(a);
                int next = a + b; a = b; b = next;
            }
            return seq;
        }

        public static boolean isPrime(int n) {
            if (n < 2) return false;
            for (int d = 2; d * d <= n; d++) if (n % d == 0) return false;
            return true;
        }

        public static String reverseStr(String s) {
            return new StringBuilder(s).reverse().toString();
        }

        public static boolean isPalindrome(String s) {
            String low = s.toLowerCase();
            return low.equals(reverseStr(low));
        }

        public static long factorial(int n) {
            long acc = 1;
            for (int i = 2; i <= n; i++) acc *= i;
            return acc;
        }

        public static int binToDec(String bits) { return Integer.parseInt(bits, 2); }

        public static int[] sortArray(int[] arr) {
            int[] copy = arr.clone();
            Arrays.sort(copy);
            return copy;
        }

        public static int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }

        public static String guessCheck(int guess, int target) {
            return guess < target ? "higher" : guess > target ? "lower" : "correct";
        }

        public static int[] minMax(int[] arr) {
            int lo = arr[0], hi = arr[0];
            for (int x : arr) { if (x < lo) lo = x; if (x > hi) hi = x; }
            return new int[]{lo, hi};
        }

        public static Map<Character, Integer> charFreq(String s) {
            Map<Character, Integer> m = new LinkedHashMap<>();
            for (char c : s.toCharArray()) m.merge(c, 1, Integer::sum);
            return m;
        }

        public static double cToF(double c) { return (c * 9.0 / 5.0) + 32.0; }
        public static String evenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

        public static double calc(double a, double b, char op) {
            return switch (op) {
                case '+' -> a + b;
                case '-' -> a - b;
                case '*' -> a * b;
                case '/' -> b != 0 ? a / b : 0;
                default -> throw new IllegalArgumentException("Bad op");
            };
        }
    }
}
