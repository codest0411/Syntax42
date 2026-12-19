import ballerina/io;

function answer42() returns int => 6 * 7;

function fibonacci(int count) returns int[] {
    int[] seq = [];
    int a = 0;
    int b = 1;
    foreach int i in 0 ..< count {
        seq.push(a);
        int nxt = a + b;
        a = b;
        b = nxt;
    }
    return seq;
}

function isPrime(int n) returns boolean {
    if n < 2 {
        return false;
    }
    int d = 2;
    while d * d <= n {
        if n % d == 0 {
            return false;
        }
        d += 1;
    }
    return true;
}

function reverseStr(string text) returns string {
    string out = "";
    int i = text.length() - 1;
    while i >= 0 {
        out += text.substring(i, i + 1);
        i -= 1;
    }
    return out;
}

function isPalindrome(string text) returns boolean {
    string low = text.toLowerAscii();
    return low == reverseStr(low);
}

function factorial(int n) returns int {
    int acc = 1;
    foreach int i in 2 ... n {
        acc *= i;
    }
    return acc;
}

function binToDec(string bits) returns int {
    int val = 0;
    foreach string ch in bits {
        val = val * 2 + (ch == "1" ? 1 : 0);
    }
    return val;
}

function sortNums(int[] items) returns int[] => items.sort();

function gcd(int x, int y) returns int {
    int a = x;
    int b = y;
    while b != 0 {
        int t = a % b;
        a = b;
        b = t;
    }
    return a;
}

function guessCheck(int guess, int target) returns string =>
    guess < target ? "higher" : guess > target ? "lower" : "correct";

function minMax(int[] items) returns [int, int] {
    int lo = items[0];
    int hi = items[0];
    foreach int v in items {
        if v < lo { lo = v; }
        if v > hi { hi = v; }
    }
    return [lo, hi];
}

function charFrequency(string text) returns map<int> {
    map<int> counts = {};
    foreach string ch in text {
        counts[ch] = (counts[ch] ?: 0) + 1;
    }
    return counts;
}

function cToF(float c) returns float => (c * 9.0 / 5.0) + 32.0;
function evenOrOdd(int n) returns string => n % 2 == 0 ? "even" : "odd";

function calculate(float a, float b, string op) returns float|error =>
    match op {
        "+" => a + b,
        "-" => a - b,
        "*" => a * b,
        "/" => b != 0.0 ? a / b : error("Division by zero"),
        _ => error("Unknown operator")
    };

public function main() returns error? {
    int[] nums = [42, 7, 19, 3, 25];
    io:println("42=", answer42(), " fib=", fibonacci(8), " prime=", isPrime(17));
    io:println("pal=", isPalindrome("Racecar"), " fact=", factorial(6), " bin=", binToDec("101010"));
    io:println("sorted=", sortNums(nums), " gcd=", gcd(42, 30), " minmax=", minMax(nums));
    io:println("guess=", guessCheck(30, 42), " temp=", cToF(25.0), " ", evenOrOdd(42));
}
