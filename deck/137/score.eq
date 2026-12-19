class Syntax42
{
    public int answer() { return 6 * 7; }

    public int fib(int n) {
        int a = 0; int b = 1;
        for (int i = 0; i < n; i++) {
            int t = a + b; a = b; b = t;
        }
        return a;
    }

    public bool isPrime(int n) {
        if (n < 2) return false;
        for (int d = 2; d * d <= n; d++) {
            if (n % d == 0) return false;
        }
        return true;
    }

    public str reverseStr(str s) {
        var sb = new StringBuilder();
        for (int i = String.getLength(s) - 1; i >= 0; i--) {
            sb.appendCharacter(String.getChar(s, i));
        }
        return sb.toString();
    }

    public bool isPalindrome(str s) { return String.equals(s, reverseStr(s)); }

    public int factorial(int n) {
        int acc = 1;
        for (int i = 2; i <= n; i++) acc *= i;
        return acc;
    }

    public int binToDec(str bits) {
        int v = 0;
        for (int i = 0; i < String.getLength(bits); i++) {
            v = v * 2 + (String.getChar(bits, i) == '1' ? 1 : 0);
        }
        return v;
    }

    public int gcd(int a, int b) {
        while (b != 0) { int t = a % b; a = b; b = t; }
        return a;
    }

    public str guessCheck(int target, int g) {
        if (g < target) return "higher";
        if (g > target) return "lower";
        return "correct";
    }

    public double cToF(double c) { return c * 9.0 / 5.0 + 32.0; }
    public double fToC(double f) { return (f - 32.0) * 5.0 / 9.0; }
    public str evenOrOdd(int n) { return n % 2 == 0 ? "even" : "odd"; }

    public double calc(str op, double a, double b) {
        if (String.equals(op, "+")) return a + b;
        if (String.equals(op, "-")) return a - b;
        if (String.equals(op, "*")) return a * b;
        if (String.equals(op, "/") && b != 0.0) return a / b;
        return 0.0;
    }
}

class main
{
    public int main() {
        var s = new Syntax42();
        PRINT "42=" .. String.forInteger(s.answer()) .. " fib=" .. String.forInteger(s.fib(10));
        PRINT "fact=" .. String.forInteger(s.factorial(6)) .. " bin=" .. String.forInteger(s.binToDec("101010"));
        PRINT "gcd=" .. String.forInteger(s.gcd(84, 30)) .. " guess=" .. s.guessCheck(42, 42);
        return 0;
    }
}
