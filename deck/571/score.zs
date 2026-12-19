val score as int = 6 * 7;

function fibonacci(n as int) as int[] {
    var seq = [] as int[];
    for i in 0 .. n {
        seq += i < 2 ? i : seq[i - 1] + seq[i - 2];
    }
    return seq;
}

function isPrime(n as int) as bool {
    if (n < 2) return false;
    var d = 2;
    while (d * d <= n) {
        if (n % d == 0) return false;
        d += 1;
    }
    return true;
}

function reverseStr(s as string) as string {
    var out = "";
    var i = s.length - 1;
    while (i >= 0) {
        out ~= s[i];
        i -= 1;
    }
    return out;
}

function isPalindrome(s as string) as bool {
    return s == reverseStr(s);
}

function factorial(n as int) as long {
    var acc = 1 as long;
    for i in 2 .. (n + 1) { acc *= i; }
    return acc;
}

function binToDec(bits as string) as int {
    var valOut = 0;
    for i in 0 .. bits.length {
        valOut = valOut * 2 + (bits[i] == "1" ? 1 : 0);
    }
    return valOut;
}

function gcd(a as int, b as int) as int {
    var x = a < 0 ? -a : a;
    var y = b < 0 ? -b : b;
    while (y != 0) { var t = x % y; x = y; y = t; }
    return x;
}

function guessCheck(secret as int, guess as int) as string {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
}

function minMax(nums as int[]) as int[] {
    var lo = nums[0]; var hi = nums[0];
    for v in nums {
        if (v < lo) lo = v;
        if (v > hi) hi = v;
    }
    return [lo, hi];
}

function cToF(c as double) as double { return c * 9.0 / 5.0 + 32.0; }
function fToC(f as double) as double { return (f - 32.0) * 5.0 / 9.0; }
function evenOrOdd(n as int) as string { return n % 2 == 0 ? "even" : "odd"; }

function calc(a as double, b as double, op as string) as double {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0.0) return a / b;
    return 0.0;
}

print(score ~ " prime=" ~ isPrime(29) ~ " pal=" ~ isPalindrome("radar") ~ " bin=" ~ binToDec("101010"));
