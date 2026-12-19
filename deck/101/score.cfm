<cfscript>
function answer() { return 6 * 7; }

function fib(n) {
    var seq = [];
    var a = 0; var b = 1;
    for (var i = 1; i <= n; i++) {
        arrayAppend(seq, a);
        var next = a + b; a = b; b = next;
    }
    return seq;
}

function isPrime(n) {
    if (n < 2) return false;
    for (var d = 2; d * d <= n; d++) {
        if (n % d == 0) return false;
    }
    return true;
}

function reverseStr(s) { return reverse(s); }
function isPalindrome(s) { return s == reverse(s); }

function factorial(n) {
    var acc = 1;
    for (var i = 2; i <= n; i++) acc *= i;
    return acc;
}

function binToDec(bits) { return inputBaseN(bits, 2); }

function sortNums(arr) {
    var copy = duplicate(arr);
    arraySort(copy, "numeric", "asc");
    return copy;
}

function gcd(a, b) {
    while (b != 0) { var t = a % b; a = b; b = t; }
    return a;
}

function guessCheck(target, g) {
    if (g < target) return "higher";
    if (g > target) return "lower";
    return "correct";
}

function minMax(arr) { return { min: arrayMin(arr), max: arrayMax(arr) }; }

function charFreq(s) {
    var freq = {};
    for (var i = 1; i <= len(s); i++) {
        var ch = mid(s, i, 1);
        freq[ch] = structKeyExists(freq, ch) ? freq[ch] + 1 : 1;
    }
    return freq;
}

function cToF(c) { return c * 9 / 5 + 32; }
function fToC(f) { return (f - 32) * 5 / 9; }
function evenOrOdd(n) { return (n % 2 == 0) ? "even" : "odd"; }

function calc(op, a, b) {
    switch (op) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/": return (b != 0) ? a / b : 0;
        default: return 0;
    }
}

nums = [9, 2, 7, 4, 1];
bounds = minMax(nums);
</cfscript>
<cfoutput>
42=#answer()# | fib=#arrayToList(fib(8))# | prime=#isPrime(29)# | pal=#isPalindrome("radar")#
fact=#factorial(6)# | rev=#reverseStr("hello")# | bin=#binToDec("101010")#
sorted=#arrayToList(sortNums(nums))# | gcd=#gcd(84, 30)# | guess=#guessCheck(42, 42)#
min=#bounds.min# max=#bounds.max# | f=#cToF(100)# c=#fToC(212)# | parity=#evenOrOdd(42)# | calc=#calc("*", 6, 7)#
</cfoutput>
