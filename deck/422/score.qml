import QtQuick 2.15

Rectangle {
    id: root
    width: 420
    height: 220
    color: "#111827"

    property int score: 6 * 7
    property var nums: [9, 2, 7, 4, 1]

    function fib(n) {
        var a = 0, b = 1;
        for (var i = 0; i < n; i++) { var t = a + b; a = b; b = t; }
        return a;
    }

    function isPrime(n) {
        if (n < 2) return false;
        for (var d = 2; d * d <= n; d++) if (n % d === 0) return false;
        return true;
    }

    function reverseStr(s) { return s.split("").reverse().join(""); }
    function isPalindrome(s) { return s === reverseStr(s); }
    function factorial(n) { return n <= 1 ? 1 : n * factorial(n - 1); }
    function binToDec(b) { return parseInt(b, 2); }
    function gcd(a, b) { return b === 0 ? a : gcd(b, a % b); }
    function guessCheck(g, t) { return g < t ? "higher" : (g > t ? "lower" : "correct"); }
    function cToF(c) { return c * 9 / 5 + 32; }
    function evenOrOdd(n) { return n % 2 === 0 ? "even" : "odd"; }

    function calc(a, b, op) {
        switch (op) {
            case "+": return a + b;
            case "-": return a - b;
            case "*": return a * b;
            case "/": return b !== 0 ? a / b : NaN;
        }
        return 0;
    }

    Text {
        anchors.centerIn: parent
        color: "#FBBF24"
        font.pixelSize: 16
        text: "Score=" + root.score + " Fib(10)=" + root.fib(10) + " Prime(29)=" + root.isPrime(29)
            + "\nFact(6)=" + root.factorial(6) + " Bin=" + root.binToDec("101010") + " GCD=" + root.gcd(48, 18)
            + "\nGuess=" + root.guessCheck(40, 42) + " Parity=" + root.evenOrOdd(42) + " Calc=" + root.calc(21, 2, "*")
    }

    Component.onCompleted: {
        var sorted = nums.slice().sort(function(a, b) { return a - b; });
        console.log("sorted=" + sorted.join(",") + " pal=" + isPalindrome("radar") + " c2f=" + cToF(100));
    }
}
