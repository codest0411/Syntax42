import x10.util.HashMap;

public class Syntax42 {
    public static val SCORE:Long = 6 * 7;

    public static def fibonacci(n:Long):Rail[Long] {
        return new Rail[Long](n, (i:Long) => i < 2 ? i : 0);
    }

    public static def fibSeq(n:Long):Rail[Long] {
        val seq = new Rail[Long](n);
        for (var i:Long = 0; i < n; i++) {
            seq(i) = i < 2 ? i : seq(i - 1) + seq(i - 2);
        }
        return seq;
    }

    public static def isPrime(n:Long):Boolean {
        if (n < 2) return false;
        for (var d:Long = 2; d * d <= n; d++) {
            if (n % d == 0) return false;
        }
        return true;
    }

    public static def reverseStr(s:String):String {
        var out:String = "";
        for (var i:Int = s.length() - 1n; i >= 0n; i--) {
            out += s.charAt(i);
        }
        return out;
    }

    public static def isPalindrome(s:String):Boolean {
        return s.equalsIgnoreCase(reverseStr(s));
    }

    public static def factorial(n:Long):Long {
        return n <= 1 ? 1 : n * factorial(n - 1);
    }

    public static def binToDec(bits:String):Long {
        var v:Long = 0;
        for (var i:Int = 0n; i < bits.length(); i++) {
            v = v * 2 + (bits.charAt(i) == '1' ? 1 : 0);
        }
        return v;
    }

    public static def sortRail(arr:Rail[Long]):Rail[Long] {
        val copy = new Rail[Long](arr.size, (i:Long) => arr(i));
        for (i in 0..(copy.size - 1))
            for (j in (i + 1)..(copy.size - 1))
                if (copy(j) < copy(i)) { val t = copy(i); copy(i) = copy(j); copy(j) = t; }
        return copy;
    }

    public static def gcd(a:Long, b:Long):Long = b == 0 ? Math.abs(a) : gcd(b, a % b);

    public static def guessCheck(secret:Long, guess:Long):String {
        if (guess < secret) return "higher";
        if (guess > secret) return "lower";
        return "correct";
    }

    public static def minMax(arr:Rail[Long]):Rail[Long] {
        var lo:Long = arr(0); var hi:Long = arr(0);
        for (v in arr) { if (v < lo) lo = v; if (v > hi) hi = v; }
        return [lo, hi];
    }

    public static def charFreq(s:String):HashMap[Char, Long] {
        val freq = new HashMap[Char, Long]();
        for (var i:Int = 0n; i < s.length(); i++) {
            val ch = s.charAt(i);
            freq.put(ch, freq.getOrElse(ch, 0) + 1);
        }
        return freq;
    }

    public static def cToF(c:Double):Double = c * 9.0 / 5.0 + 32.0;
    public static def fToC(f:Double):Double = (f - 32.0) * 5.0 / 9.0;
    public static def evenOrOdd(n:Long):String = (n % 2 == 0) ? "even" : "odd";

    public static def calc(a:Double, b:Double, op:Char):Double {
        switch (op) {
            case '+': return a + b;
            case '-': return a - b;
            case '*': return a * b;
            case '/': return b != 0.0 ? a / b : 0.0;
            default: return 0.0;
        }
    }

    public static def main(args:Rail[String]):void {
        Console.OUT.println(SCORE + " " + isPrime(29) + " " + binToDec("101010") + " " + calc(6, 7, '*'));
    }
}
