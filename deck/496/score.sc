(
~score = 6 * 7;

~fib = { |n|
    var seq = Array.new(n), a = 0, b = 1, nxt;
    n.do {
        seq = seq.add(a);
        nxt = a + b; a = b; b = nxt;
    };
    seq
};

~isPrime = { |n|
    var ok = n >= 2, d = 2;
    while { ok and: { (d * d) <= n } } {
        if ((n % d) == 0) { ok = false };
        d = d + 1;
    };
    ok
};

~reverseStr = { |s| s.reverse };

~isPalindrome = { |s|
    var clean = s.toLower;
    clean == clean.reverse
};

~factorial = { |n|
    var acc = 1;
    (2..n).do { |i| acc = acc * i };
    acc
};

~binToDec = { |bits|
    bits.inject(0, { |acc, ch| (acc * 2) + if (ch == $1) { 1 } { 0 } })
};

~sortNums = { |arr| arr.copy.sort };

~gcd = { |a, b|
    var x = a, y = b, t;
    while { y != 0 } { t = x % y; x = y; y = t };
    x
};

~guessCheck = { |guess, secret|
    case
    { guess < secret } { "higher" }
    { guess > secret } { "lower" }
    { "correct" }
};

~minMax = { |arr| [arr.minItem, arr.maxItem] };

~charFreq = { |s|
    var freq = IdentityDictionary.new;
    s.do { |ch| freq[ch] = (freq[ch] ? 0) + 1 };
    freq
};

~cToF = { |c| c * 9.0 / 5.0 + 32.0 };
~fToC = { |f| (f - 32.0) * 5.0 / 9.0 };
~evenOrOdd = { |n| if ((n % 2) == 0) { "even" } { "odd" } };

~calc = { |a, op, b|
    switch (op,
        $+, { a + b },
        $-, { a - b },
        $*, { a * b },
        $/, { if (b == 0) { nil } { a / b } }
    )
};

~nums = [5, 1, 9, 3, 7, 2];
[~score, ~fib.(8), ~isPrime.(29), ~isPalindrome.("RaceCar"), ~factorial.(6),
 ~reverseStr.("syntax42"), ~binToDec.("101010"), ~sortNums.(~nums), ~gcd.(42, 30),
 ~guessCheck.(35, ~score), ~minMax.(~nums), ~charFreq.("syntax42"),
 [~cToF.(100), ~fToC.(212)], ~evenOrOdd.(42), ~calc.(84, $/, 2)].postln;
)
