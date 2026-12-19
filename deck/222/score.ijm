function answer42() { return 6 * 7; }

function fibonacci(n) {
    seq = newArray(n);
    a = 0; b = 1;
    for (i = 0; i < n; i++) { seq[i] = a; nxt = a + b; a = b; b = nxt; }
    return seq;
}

function isPrime(n) {
    if (n < 2) return false;
    for (d = 2; d * d <= n; d++) if (n % d == 0) return false;
    return true;
}

function reverseStr(s) {
    out = "";
    for (i = lengthOf(s) - 1; i >= 0; i--) out += substring(s, i, i + 1);
    return out;
}

function isPalindrome(s) { return s == reverseStr(s); }

function factorial(n) {
    acc = 1;
    for (i = 2; i <= n; i++) acc *= i;
    return acc;
}

function binToDec(bits) {
    acc = 0;
    for (i = 0; i < lengthOf(bits); i++) {
        acc = acc * 2 + (substring(bits, i, i + 1) == "1" ? 1 : 0);
    }
    return acc;
}

function gcd(a, b) {
    while (b != 0) { t = a % b; a = b; b = t; }
    return a;
}

function guessCheck(secret, guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

function cToF(c) { return c * 9.0 / 5.0 + 32.0; }
function fToC(f) { return (f - 32.0) * 5.0 / 9.0; }
function evenOrOdd(n) { if (n % 2 == 0) return "even"; return "odd"; }

function calc(op, a, b) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0) return a / b;
    return NaN;
}

nums = newArray(42, 7, 19, 3, 25);
Array.sort(nums);
Array.getStatistics(nums, minVal, maxVal, meanVal, stdDev);
freq = newArray(256);
word = "syntax42";
for (i = 0; i < lengthOf(word); i++) freq[charCodeAt(word, i)]++;
print("Answer=" + answer42() + " Min=" + minVal + " Max=" + maxVal + " GCD=" + gcd(84, 30) + " Parity=" + evenOrOdd(42));
