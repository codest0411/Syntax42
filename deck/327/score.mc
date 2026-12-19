using Toybox.System;
using Toybox.Lang;

class Syntax42 {
    static function answer() as Lang.Number { return 6 * 7; }

    static function fib(n as Lang.Number) as Lang.Number {
        var a = 0; var b = 1;
        for (var i = 0; i < n; i++) { var t = a + b; a = b; b = t; }
        return a;
    }

    static function isPrime(n as Lang.Number) as Lang.Boolean {
        if (n < 2) { return false; }
        for (var d = 2; d * d <= n; d++) { if (n % d == 0) { return false; } }
        return true;
    }

    static function reverseStr(s as Lang.String) as Lang.String {
        var chars = s.toCharArray();
        var n = chars.size();
        for (var i = 0; i < n / 2; i++) {
            var tmp = chars[i]; chars[i] = chars[n - 1 - i]; chars[n - 1 - i] = tmp;
        }
        return StringUtil.charArrayToString(chars);
    }

    static function isPalindrome(s as Lang.String) as Lang.Boolean {
        return s.equals(reverseStr(s));
    }

    static function factorial(n as Lang.Number) as Lang.Number {
        var acc = 1;
        for (var i = 2; i <= n; i++) { acc *= i; }
        return acc;
    }

    static function binToDec(bits as Lang.String) as Lang.Number {
        var chars = bits.toCharArray();
        var acc = 0;
        for (var i = 0; i < chars.size(); i++) { acc = acc * 2 + (chars[i] == '1' ? 1 : 0); }
        return acc;
    }

    static function sortNums(arr as Lang.Array<Lang.Number>) as Lang.Array<Lang.Number> {
        var res = arr.slice(null, null);
        for (var i = 0; i < res.size() - 1; i++) {
            for (var j = 0; j < res.size() - 1 - i; j++) {
                if (res[j] > res[j + 1]) { var t = res[j]; res[j] = res[j + 1]; res[j + 1] = t; }
            }
        }
        return res;
    }

    static function gcd(a as Lang.Number, b as Lang.Number) as Lang.Number {
        while (b != 0) { var t = a % b; a = b; b = t; }
        return a < 0 ? -a : a;
    }

    static function guessCheck(secret as Lang.Number, guess as Lang.Number) as Lang.String {
        if (guess < secret) { return "higher"; }
        if (guess > secret) { return "lower"; }
        return "correct";
    }

    static function minMax(arr as Lang.Array<Lang.Number>) as Lang.Array<Lang.Number> {
        var mn = arr[0]; var mx = arr[0];
        for (var i = 1; i < arr.size(); i++) {
            if (arr[i] < mn) { mn = arr[i]; }
            if (arr[i] > mx) { mx = arr[i]; }
        }
        return [mn, mx];
    }

    static function charFreq(s as Lang.String) as Lang.Dictionary<Lang.String, Lang.Number> {
        var counts = {};
        var chars = s.toCharArray();
        for (var i = 0; i < chars.size(); i++) {
            var k = chars[i].toString();
            counts[k] = counts.hasKey(k) ? counts[k] + 1 : 1;
        }
        return counts;
    }

    static function cToF(c as Lang.Float) as Lang.Float { return c * 9.0 / 5.0 + 32.0; }
    static function fToC(f as Lang.Float) as Lang.Float { return (f - 32.0) * 5.0 / 9.0; }
    static function isEven(n as Lang.Number) as Lang.Boolean { return (n % 2) == 0; }

    static function calc(a as Lang.Float, b as Lang.Float, op as Lang.String) as Lang.Float {
        if (op.equals("+")) { return a + b; }
        if (op.equals("-")) { return a - b; }
        if (op.equals("*")) { return a * b; }
        return (op.equals("/") && b != 0.0) ? a / b : 0.0;
    }
}
