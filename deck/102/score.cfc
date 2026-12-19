component displayname="Syntax42" {

    public numeric function answer() {
        return 6 * 7;
    }

    public array function fib(required numeric n) {
        var seq = [];
        var a = 0; var b = 1;
        for (var i = 1; i <= arguments.n; i++) {
            arrayAppend(seq, a);
            var next = a + b; a = b; b = next;
        }
        return seq;
    }

    public boolean function isPrime(required numeric n) {
        if (arguments.n < 2) return false;
        for (var d = 2; d * d <= arguments.n; d++) {
            if (arguments.n % d == 0) return false;
        }
        return true;
    }

    public string function reverseStr(required string s) {
        return reverse(arguments.s);
    }

    public boolean function isPalindrome(required string s) {
        return arguments.s == reverse(arguments.s);
    }

    public numeric function factorial(required numeric n) {
        var acc = 1;
        for (var i = 2; i <= arguments.n; i++) acc *= i;
        return acc;
    }

    public numeric function binToDec(required string bits) {
        return inputBaseN(arguments.bits, 2);
    }

    public array function sortNums(required array arr) {
        var copy = duplicate(arguments.arr);
        arraySort(copy, "numeric", "asc");
        return copy;
    }

    public numeric function gcd(required numeric a, required numeric b) {
        var x = arguments.a; var y = arguments.b;
        while (y != 0) { var t = x % y; x = y; y = t; }
        return x;
    }

    public string function guessCheck(required numeric target, required numeric guess) {
        if (arguments.guess < arguments.target) return "higher";
        if (arguments.guess > arguments.target) return "lower";
        return "correct";
    }

    public struct function minMax(required array arr) {
        return { min: arrayMin(arguments.arr), max: arrayMax(arguments.arr) };
    }

    public struct function charFreq(required string s) {
        var freq = {};
        for (var i = 1; i <= len(arguments.s); i++) {
            var ch = mid(arguments.s, i, 1);
            freq[ch] = structKeyExists(freq, ch) ? freq[ch] + 1 : 1;
        }
        return freq;
    }

    public numeric function cToF(required numeric c) { return arguments.c * 9 / 5 + 32; }
    public numeric function fToC(required numeric f) { return (arguments.f - 32) * 5 / 9; }
    public string function evenOrOdd(required numeric n) { return (arguments.n % 2 == 0) ? "even" : "odd"; }

    public numeric function calc(required string op, required numeric a, required numeric b) {
        switch (arguments.op) {
            case "+": return arguments.a + arguments.b;
            case "-": return arguments.a - arguments.b;
            case "*": return arguments.a * arguments.b;
            case "/": return (arguments.b != 0) ? arguments.a / arguments.b : 0;
            default: return 0;
        }
    }
}
