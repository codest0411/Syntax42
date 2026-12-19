import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

class Score {
    static int multiply(int a, int b) {
        return a * b;
    }

    static int[] fibonacci(int n) {
        int[] out = new int[n];
        int a = 0, b = 1;
        for (int i = 0; i < n; i++) {
            out[i] = a;
            int next = a + b;
            a = b;
            b = next;
        }
        return out;
    }

    static boolean isPrime(int n) {
        if (n < 2) return false;
        for (int d = 2; d * d <= n; d++) {
            if (n % d == 0) return false;
        }
        return true;
    }

    static String reverseString(String s) {
        return new StringBuilder(s).reverse().toString();
    }

    static boolean isPalindrome(String s) {
        String lower = s.toLowerCase();
        return lower.equals(reverseString(lower));
    }

    static long factorial(int n) {
        long res = 1;
        for (int i = 2; i <= n; i++) res *= i;
        return res;
    }

    static int binToDec(String bits) {
        int acc = 0;
        for (int i = 0; i < bits.length(); i++) {
            acc = acc * 2 + (bits.charAt(i) - '0');
        }
        return acc;
    }

    static int[] sortNums(int[] xs) {
        int[] arr = Arrays.copyOf(xs, xs.length);
        for (int i = 1; i < arr.length; i++) {
            int key = arr[i];
            int j = i - 1;
            while (j >= 0 && arr[j] > key) {
                arr[j + 1] = arr[j];
                j--;
            }
            arr[j + 1] = key;
        }
        return arr;
    }

    static int gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    static String guessCheck(int target, int guess) {
        if (guess < target) return "higher";
        if (guess > target) return "lower";
        return "correct";
    }

    static int[] minMax(int[] xs) {
        int mn = xs[0], mx = xs[0];
        for (int x : xs) {
            if (x < mn) mn = x;
            if (x > mx) mx = x;
        }
        return new int[] { mn, mx };
    }

    static Map<Character, Integer> charFreq(String s) {
        Map<Character, Integer> counts = new LinkedHashMap<>();
        for (char c : s.toCharArray()) {
            counts.merge(c, 1, Integer::sum);
        }
        return counts;
    }

    static double cToF(double c) { return c * 9.0 / 5.0 + 32.0; }
    static double fToC(double f) { return (f - 32.0) * 5.0 / 9.0; }
    static String evenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }

    static double calc(double a, char op, double b) {
        return switch (op) {
            case '+' -> a + b;
            case '-' -> a - b;
            case '*' -> a * b;
            case '/' -> b == 0 ? Double.NaN : a / b;
            default -> throw new IllegalArgumentException("Unknown op: " + op);
        };
    }

    public static void main(String[] args) {
        System.out.println("mul=" + multiply(6, 7));
        System.out.println("fib=" + Arrays.toString(fibonacci(7)));
        System.out.println("prime=" + isPrime(17) + " palin=" + isPalindrome("racecar") + " fact=" + factorial(6));
        System.out.println("rev=" + reverseString("syntax") + " bin=" + binToDec("101010"));
        System.out.println("sort=" + Arrays.toString(sortNums(new int[] { 5, 1, 4, 2, 8 })));
        System.out.println("gcd=" + gcd(42, 18) + " guess=" + guessCheck(42, 30));
        System.out.println("minmax=" + Arrays.toString(minMax(new int[] { 9, 2, 7, 4 })));
        System.out.println("freq=" + charFreq("banana"));
        System.out.println("temp=" + cToF(100) + "/" + fToC(212) + " parity=" + evenOrOdd(42) + " calc=" + calc(6, '*', 7));
    }
}
