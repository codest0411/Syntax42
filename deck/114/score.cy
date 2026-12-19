var answer = function() { return 6 * 7; };

var fib = function(n) {
    var seq = [], a = 0, b = 1;
    for (var i = 0; i < n; i++) {
        seq.push(a);
        var next = a + b; a = b; b = next;
    }
    return seq;
};

var isPrime = function(n) {
    if (n < 2) return false;
    for (var d = 2; d * d <= n; d++) if (n % d === 0) return false;
    return true;
};

var reverseStr = function(s) { return s.split("").reverse().join(""); };
var isPalindrome = function(s) { return s === reverseStr(s); };

var factorial = function(n) {
    var acc = 1;
    for (var i = 2; i <= n; i++) acc *= i;
    return acc;
};

var binToDec = function(bits) { return parseInt(bits, 2); };
var sortNums = function(arr) { return arr.slice().sort(function(a, b) { return a - b; }); };

var gcd = function(a, b) {
    while (b !== 0) { var t = a % b; a = b; b = t; }
    return a;
};

var guessCheck = function(target, g) {
    return g < target ? "higher" : (g > target ? "lower" : "correct");
};

var minMax = function(arr) {
    return [Math.min.apply(null, arr), Math.max.apply(null, arr)];
};

var charFreq = function(s) {
    var freq = {};
    for (var i = 0; i < s.length; i++) freq[s[i]] = (freq[s[i]] || 0) + 1;
    return freq;
};

var cToF = function(c) { return c * 9 / 5 + 32; };
var fToC = function(f) { return (f - 32) * 5 / 9; };
var evenOrOdd = function(n) { return n % 2 === 0 ? "even" : "odd"; };

var calc = function(op, a, b) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return b !== 0 ? a / b : null;
    }
};

var summary = [NSString stringWithFormat:@"ans=%d prime=%d bin=%d calc=%g",
    answer(), isPrime(29), binToDec("101010"), calc("*", 6, 7)];
summary;
