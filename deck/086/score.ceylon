import ceylon.collection { HashMap }

Integer answer() => 6 * 7;

[Integer*] fib(Integer n) {
    variable [Integer*] seq = [];
    variable value a = 0;
    variable value b = 1;
    for (_ in 0:n) {
        seq = seq.withTrailing(a);
        value next = a + b;
        a = b;
        b = next;
    }
    return seq;
}

Boolean isPrime(Integer n) {
    if (n < 2) { return false; }
    variable value d = 2;
    while (d * d <= n) {
        if (n % d == 0) { return false; }
        d++;
    }
    return true;
}

String reverseStr(String s) => String(s.reversed);
Boolean isPalindrome(String s) => s == reverseStr(s);

Integer factorial(Integer n) =>
    n <= 1 then 1 else (1..n).fold(1)((acc, i) => acc * i);

Integer binToDec(String bits) =>
    bits.fold(0)((acc, ch) => acc * 2 + (ch == '1' then 1 else 0));

[Integer*] sortInts({Integer*} nums) => nums.sort(increasing);

Integer gcd(Integer x, Integer y) {
    variable value a = x;
    variable value b = y;
    while (b != 0) {
        value t = a % b;
        a = b;
        b = t;
    }
    return a;
}

String guessCheck(Integer target, Integer g) =>
    g < target then "higher" else (g > target then "lower" else "correct");

[Integer, Integer] minMax([Integer+] arr) =>
    [min(arr), max(arr)];

HashMap<Character, Integer> charFreq(String s) {
    value freq = HashMap<Character, Integer>();
    for (ch in s) {
        freq[ch] = (freq[ch] else 0) + 1;
    }
    return freq;
}

Float cToF(Float c) => c * 9.0 / 5.0 + 32.0;
Float fToC(Float f) => (f - 32.0) * 5.0 / 9.0;
String evenOrOdd(Integer n) => n % 2 == 0 then "even" else "odd";

Float calc(String op, Float a, Float b) {
    switch (op)
    case ("+") { return a + b; }
    case ("-") { return a - b; }
    case ("*") { return a * b; }
    case ("/") { return b != 0.0 then a / b else 0.0; }
    else { return 0.0; }
}

shared void run() {
    value bounds = minMax([9, 2, 7, 4, 1]);
    print("42=``answer()`` fib=``fib(8)`` prime=``isPrime(29)`` pal=``isPalindrome("radar")``");
    print("fact=``factorial(6)`` rev=``reverseStr("hello")`` bin=``binToDec("101010")``");
    print("sort=``sortInts({9, 2, 7, 4, 1})`` gcd=``gcd(84, 30)`` guess=``guessCheck(42, 40)``");
    print("bounds=``bounds`` freq=``charFreq("syntax42")``");
    print("f=``cToF(100.0)`` c=``fToC(212.0)`` parity=``evenOrOdd(42)`` calc=``calc("*", 6.0, 7.0)``");
}
