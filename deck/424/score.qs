function fib(n) {
    var a = 0, b = 1, i, t;
    for (i = 0; i < n; i++) { t = a + b; a = b; b = t; }
    return a;
}

function isPrime(n) {
    if (n < 2) return false;
    for (var d = 2; d * d <= n; d++) if (n % d === 0) return false;
    return true;
}

function reverseStr(s) { return s.split("").reverse().join(""); }
function isPalindrome(s) { return s === reverseStr(s); }
function factorial(n) { var r = 1; for (var i = 2; i <= n; i++) r *= i; return r; }
function binToDec(b) { return parseInt(b, 2); }
function sortNums(arr) { return arr.slice().sort(function(x, y) { return x - y; }); }
function gcd(a, b) { while (b !== 0) { var t = a % b; a = b; b = t; } return a; }

function guessCheck(g, target) {
    if (g < target) return qsTr("higher");
    if (g > target) return qsTr("lower");
    return qsTr("correct");
}

function minMax(arr) {
    var s = sortNums(arr);
    return [s[0], s[s.length - 1]];
}

function charFreq(s) {
    var map = {};
    for (var i = 0; i < s.length; i++) {
        var ch = s.charAt(i);
        map[ch] = (map[ch] || 0) + 1;
    }
    return map;
}

function cToF(c) { return c * 9 / 5 + 32; }
function fToC(f) { return (f - 32) * 5 / 9; }
function evenOrOdd(n) { return n % 2 === 0 ? "even" : "odd"; }

function calc(a, b, op) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b !== 0 ? a / b : NaN;
    }
    return NaN;
}

var nums = [9, 2, 7, 4, 1];
var bounds = minMax(nums);
var freq = charFreq("syntax42");
print("score=" + (6 * 7) + " fib=" + fib(10) + " prime=" + isPrime(29) + " pal=" + isPalindrome("radar"));
print("fact=" + factorial(6) + " rev=" + reverseStr("qtscript") + " bin=" + binToDec("101010"));
print("sorted=" + sortNums(nums).join(",") + " gcd=" + gcd(48, 18) + " guess=" + guessCheck(40, 42));
print("min=" + bounds[0] + " max=" + bounds[1] + " freq4=" + freq["4"] + " c2f=" + cToF(100) + " f2c=" + fToC(212));
print("parity=" + evenOrOdd(42) + " calc=" + calc(21, 2, "*"));
