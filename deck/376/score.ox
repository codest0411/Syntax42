#include <oxstd.h>

fib(const n) {
    if (n <= 1) return n;
    decl a = 0, b = 1;
    for (decl i = 2; i <= n; ++i) {
        decl t = a + b; a = b; b = t;
    }
    return b;
}

isPrime(const n) {
    if (n < 2) return 0;
    for (decl d = 2; d * d <= n; ++d)
        if (imod(n, d) == 0) return 0;
    return 1;
}

reverseStr(const s) {
    decl out = "";
    for (decl i = sizeof(s) - 1; i >= 0; --i)
        out = sprint(out, s[i]);
    return out;
}

isPalindrome(const s) {
    return s == reverseStr(s);
}

factorial(const n) {
    decl r = 1;
    for (decl i = 2; i <= n; ++i) r *= i;
    return r;
}

binToDec(const b) {
    decl v = 0;
    for (decl i = 0; i < sizeof(b); ++i)
        v = v * 2 + (b[i] == "1");
    return v;
}

gcd(decl a, decl b) {
    while (b != 0) { decl t = imod(a, b); a = b; b = t; }
    return a;
}

guessCheck(const g, const t) {
    if (g < t) return "higher";
    if (g > t) return "lower";
    return "correct";
}

charFreq(const s) {
    decl counts = zeros(1, 256);
    for (decl i = 0; i < sizeof(s); ++i) {
        decl c = int(s[i][0]);
        counts[c] += 1;
    }
    return counts;
}

cToF(const c) { return c * 9.0 / 5.0 + 32.0; }
fToC(const f) { return (f - 32.0) * 5.0 / 9.0; }
evenOrOdd(const n) { return imod(n, 2) == 0 ? "even" : "odd"; }

calc(const a, const b, const op) {
    if (op == "+") return a + b;
    if (op == "-") return a - b;
    if (op == "*") return a * b;
    return b != 0 ? a / b : .NaN;
}

main() {
    decl arr = <9, 2, 7, 4, 1>;
    decl sorted = sortr(arr);
    decl cf = charFreq("syntax42");
    println("score=", 6 * 7, " fib=", fib(10), " prime=", isPrime(29));
    println("pal=", isPalindrome("racecar"), " fact=", factorial(6), " rev=", reverseStr("ox42"));
    println("bin=", binToDec("101010"), " sorted=", sorted, " gcd=", gcd(48, 18));
    println("guess=", guessCheck(40, 42), " min=", min(arr), " max=", max(arr));
    println("freq_4=", cf['4'], " c2f=", cToF(100), " f2c=", fToC(212));
    println("parity=", evenOrOdd(42), " calc=", calc(21, 2, "*"));
}
