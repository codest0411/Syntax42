class Syntax42 {
    static function answer():Int return 6 * 7;

    static function fibonacci(n:Int):Array<Int> {
        var seq:Array<Int> = [];
        var a = 0, b = 1;
        for (_ in 0...n) {
            seq.push(a);
            var nxt = a + b; a = b; b = nxt;
        }
        return seq;
    }

    static function isPrime(n:Int):Bool {
        if (n < 2) return false;
        var d = 2;
        while (d * d <= n) { if (n % d == 0) return false; d++; }
        return true;
    }

    static function reverseStr(s:String):String {
        var out = new StringBuf();
        var i = s.length - 1;
        while (i >= 0) out.add(s.charAt(i--));
        return out.toString();
    }

    static function isPalindrome(s:String):Bool return s == reverseStr(s);

    static function factorial(n:Int):Int {
        var acc = 1;
        for (i in 2...n + 1) acc *= i;
        return acc;
    }

    static function binToDec(bits:String):Int {
        var acc = 0;
        for (i in 0...bits.length) acc = acc * 2 + (bits.charAt(i) == "1" ? 1 : 0);
        return acc;
    }

    static function sortNums(xs:Array<Int>):Array<Int> {
        var copy = xs.copy();
        copy.sort((a, b) -> a - b);
        return copy;
    }

    static function gcd(a:Int, b:Int):Int {
        while (b != 0) { var t = a % b; a = b; b = t; }
        return a;
    }

    static function guessCheck(secret:Int, guess:Int):String {
        return guess < secret ? "higher" : (guess > secret ? "lower" : "correct");
    }

    static function minMax(xs:Array<Int>):{min:Int, max:Int} {
        var lo = xs[0], hi = xs[0];
        for (v in xs) { if (v < lo) lo = v; if (v > hi) hi = v; }
        return {min: lo, max: hi};
    }

    static function charFreq(s:String):Map<String, Int> {
        var counts = new Map<String, Int>();
        for (i in 0...s.length) {
            var ch = s.charAt(i);
            counts.set(ch, (counts.exists(ch) ? counts.get(ch) : 0) + 1);
        }
        return counts;
    }

    static function cToF(c:Float):Float return c * 9.0 / 5.0 + 32.0;
    static function fToC(f:Float):Float return (f - 32.0) * 5.0 / 9.0;
    static function evenOrOdd(n:Int):String return n % 2 == 0 ? "even" : "odd";

    static function calc(op:String, a:Float, b:Float):Float {
        return switch (op) {
            case "+": a + b;
            case "-": a - b;
            case "*": a * b;
            case "/": b != 0 ? a / b : Math.NaN;
            default: 0.0;
        };
    }

    static function main() {
        var sorted = sortNums([42, 7, 19, 3, 25]);
        trace('Answer=${answer()} Sorted=$sorted GCD=${gcd(84, 30)} Calc=${calc("*", 6, 7)}');
    }
}
