integer multiply(integer a, integer b) {
    return a * b;
}

list fibonacci(integer n) {
    list out = [];
    integer a = 0;
    integer b = 1;
    integer i;
    for (i = 0; i < n; i++) {
        out += [a];
        integer nxt = a + b;
        a = b;
        b = nxt;
    }
    return out;
}

integer isPrime(integer n) {
    if (n < 2) return FALSE;
    integer d = 2;
    while (d * d <= n) {
        if (n % d == 0) return FALSE;
        d++;
    }
    return TRUE;
}

string reverseStr(string s) {
    string out = "";
    integer i = llStringLength(s) - 1;
    while (i >= 0) {
        out += llGetSubString(s, i, i);
        i--;
    }
    return out;
}

integer isPalindrome(string s) {
    string lower = llToLower(s);
    return lower == reverseStr(lower);
}

integer factorial(integer n) {
    integer res = 1;
    integer i;
    for (i = 2; i <= n; i++) res *= i;
    return res;
}

integer binToDec(string bits) {
    integer acc = 0;
    integer len = llStringLength(bits);
    integer i;
    for (i = 0; i < len; i++) {
        acc = acc * 2 + (integer)llGetSubString(bits, i, i);
    }
    return acc;
}

list sortNums(list xs) {
    return llListSort(xs, 1, TRUE);
}

integer gcd(integer a, integer b) {
    while (b != 0) {
        integer t = a % b;
        a = b;
        b = t;
    }
    return a;
}

string guessCheck(integer target, integer guess) {
    if (guess < target) return "higher";
    if (guess > target) return "lower";
    return "correct";
}

list minMax(list xs) {
    list sorted = llListSort(xs, 1, TRUE);
    return [llList2Integer(sorted, 0), llList2Integer(sorted, -1)];
}

list charFreq(string s) {
    list counts = [];
    integer len = llStringLength(s);
    integer i;
    for (i = 0; i < len; i++) {
        string ch = llGetSubString(s, i, i);
        integer idx = llListFindList(counts, [ch]);
        if (idx == -1) counts += [ch, 1];
        else counts = llListReplaceList(counts, [llList2Integer(counts, idx + 1) + 1], idx + 1, idx + 1);
    }
    return counts;
}

float cToF(float c) { return c * 9.0 / 5.0 + 32.0; }
float fToC(float f) { return (f - 32.0) * 5.0 / 9.0; }
string evenOrOdd(integer n) { if (n % 2 == 0) return "even"; return "odd"; }

float calc(float a, string op, float b) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    if (op == "/" && b != 0.0) return a / b;
    return 0.0;
}

default {
    state_entry() {
        llOwnerSay("mul=" + (string)multiply(6, 7));
        llOwnerSay("fib=" + llDumpList2String(fibonacci(7), ","));
        llOwnerSay("prime=" + (string)isPrime(17) + " pal=" + (string)isPalindrome("racecar"));
        llOwnerSay("fact=" + (string)factorial(6) + " rev=" + reverseStr("syntax") + " bin=" + (string)binToDec("101010"));
        llOwnerSay("sort=" + llDumpList2String(sortNums([5, 1, 4, 2, 8]), ",") + " gcd=" + (string)gcd(42, 18));
        llOwnerSay("guess=" + guessCheck(42, 30) + " minmax=" + llDumpList2String(minMax([9, 2, 7, 4]), ","));
        llOwnerSay("freq=" + llDumpList2String(charFreq("banana"), ":") + " temp=" + (string)cToF(100.0));
        llOwnerSay("parity=" + evenOrOdd(42) + " calc=" + (string)calc(6.0, "*", 7.0));
    }
}
